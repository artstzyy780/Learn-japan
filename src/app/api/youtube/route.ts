import { NextRequest, NextResponse } from 'next/server';
import { createClient } from '@supabase/supabase-js';

type VideoLang = 'id' | 'en' | 'ja';

interface CachedVideo {
  youtube_video_id: string;
  title: string;
  channel_title: string;
  thumbnail_url: string;
  language: VideoLang;
  is_curated: boolean;
  order_index: number;
  cached_at?: string;
}

interface YouTubeSearchItem {
  id?: { videoId?: string };
  snippet?: {
    title?: string;
    channelTitle?: string;
    thumbnails?: {
      high?: { url?: string };
      medium?: { url?: string };
      default?: { url?: string };
    };
  };
}

const CACHE_TTL_MS = 30 * 24 * 60 * 60 * 1000; // 30 hari

function getServerSupabase() {
  const url = process.env.NEXT_PUBLIC_SUPABASE_URL;
  const key = process.env.SUPABASE_SERVICE_ROLE_KEY || process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;
  if (!url || !key) return null;
  return createClient(url, key);
}

function decodeHtmlEntities(str: string): string {
  return str
    .replace(/&amp;/g, '&')
    .replace(/&lt;/g, '<')
    .replace(/&gt;/g, '>')
    .replace(/&quot;/g, '"')
    .replace(/&#39;/g, "'");
}

function buildAutoQuery(opts: {
  baseQuery?: string;
  lessonTitle?: string;
  lessonType?: string;
  stageCode?: string;
  lang: VideoLang;
}): string {
  const { baseQuery, lessonTitle = '', lessonType = 'vocab', stageCode = 'N5', lang } = opts;
  const langSuffix =
    lang === 'id' ? 'bahasa indonesia' : lang === 'en' ? 'english explanation' : '日本語 解説';

  if (baseQuery && baseQuery.trim()) {
    if (lang === 'id') return baseQuery.trim();
    return `${baseQuery.replace(/bahasa indonesia/gi, '').trim()} ${langSuffix}`.trim();
  }

  const cleanTitle = lessonTitle
    .replace(/^(Pelajaran|Kanji|Grammar)\s*\d+:\s*/i, '')
    .replace(/…/g, '')
    .trim();

  if (stageCode === '0' || lessonType === 'kana') {
    return `belajar ${cleanTitle || 'hiragana katakana'} bahasa jepang ${lang === 'id' ? '' : langSuffix}`.trim();
  }
  if (lessonType === 'grammar') {
    const topicLabel = lang === 'id' ? 'tata bahasa' : lang === 'en' ? 'grammar' : '文法';
    return `JLPT ${stageCode} ${topicLabel} ${cleanTitle} ${langSuffix}`.trim();
  }
  if (lessonType === 'kanji') {
    return `JLPT ${stageCode} kanji ${cleanTitle} ${langSuffix}`.trim();
  }
  const vocabLabel = lang === 'id' ? 'kosakata' : lang === 'en' ? 'vocabulary' : '単語';
  return `JLPT ${stageCode} ${vocabLabel} ${cleanTitle} ${langSuffix}`.trim();
}

export async function GET(request: NextRequest) {
  const { searchParams } = request.nextUrl;
  const lessonId = searchParams.get('lessonId') || '';
  const langParam = searchParams.get('lang') || 'id';
  const lang: VideoLang = langParam === 'en' || langParam === 'ja' ? langParam : 'id';
  const customQ = searchParams.get('q') || '';
  const lessonTitle = searchParams.get('title') || '';
  const lessonType = searchParams.get('type') || 'vocab';
  const stageCode = searchParams.get('stage') || 'N5';
  const forceRefresh = searchParams.get('refresh') === '1';

  const query = buildAutoQuery({
    baseQuery: customQ,
    lessonTitle,
    lessonType,
    stageCode,
    lang,
  });
  const fallbackSearchUrl = `https://www.youtube.com/results?search_query=${encodeURIComponent(query)}`;

  const supabase = getServerSupabase();

  // 1. Cek cache di Supabase (kecuali forceRefresh)
  if (supabase && lessonId && !forceRefresh) {
    const { data: cached, error } = await supabase
      .from('lesson_videos')
      .select('youtube_video_id, title, channel_title, thumbnail_url, language, is_curated, order_index, cached_at')
      .eq('lesson_id', lessonId)
      .eq('language', lang)
      .order('order_index', { ascending: true });

    if (!error && cached && cached.length > 0) {
      const now = Date.now();
      const stillFresh = cached.some(
        (v) => v.is_curated || (v.cached_at && now - new Date(v.cached_at).getTime() < CACHE_TTL_MS)
      );
      if (stillFresh) {
        return NextResponse.json({
          videos: cached,
          source: 'cache',
          query,
          fallbackSearchUrl,
        });
      }
    }
  }

  // 2. Cek ketersediaan YouTube Data API v3 Key
  const apiKey = process.env.YOUTUBE_API_KEY;
  if (!apiKey) {
    return NextResponse.json({
      videos: [],
      source: 'no_api_key',
      query,
      fallbackSearchUrl,
      message: 'YOUTUBE_API_KEY belum dipasang di .env.local. Kamu tetap bisa mencari video langsung di YouTube lewat tombol di bawah.',
    });
  }

  // 3. Panggil YouTube Data API v3
  try {
    const ytUrl = new URL('https://www.googleapis.com/youtube/v3/search');
    ytUrl.searchParams.set('part', 'snippet');
    ytUrl.searchParams.set('type', 'video');
    ytUrl.searchParams.set('videoEmbeddable', 'true');
    ytUrl.searchParams.set('safeSearch', 'strict');
    ytUrl.searchParams.set('maxResults', '3');
    ytUrl.searchParams.set('relevanceLanguage', lang);
    ytUrl.searchParams.set('q', query);
    ytUrl.searchParams.set('key', apiKey);

    const ytRes = await fetch(ytUrl.toString(), { next: { revalidate: 3600 } });
    if (!ytRes.ok) {
      const errText = await ytRes.text();
      const isQuota = ytRes.status === 403 && /quota/i.test(errText);
      return NextResponse.json({
        videos: [],
        source: isQuota ? 'quota_exceeded' : 'api_error',
        query,
        fallbackSearchUrl,
        message: isQuota
          ? 'Kuota harian YouTube API sedang habis. Gunakan tombol Cari di YouTube untuk sementara.'
          : 'Gagal mengambil video dari YouTube API. Gunakan tombol Cari di YouTube.',
      });
    }

    const ytJson = (await ytRes.json()) as { items?: YouTubeSearchItem[] };
    const videos: CachedVideo[] = (ytJson.items || [])
      .filter((item) => item.id?.videoId)
      .map((item, idx) => ({
        youtube_video_id: item.id!.videoId!,
        title: decodeHtmlEntities(item.snippet?.title || 'Video Penjelasan'),
        channel_title: decodeHtmlEntities(item.snippet?.channelTitle || ''),
        thumbnail_url:
          item.snippet?.thumbnails?.medium?.url ||
          item.snippet?.thumbnails?.high?.url ||
          item.snippet?.thumbnails?.default?.url ||
          '',
        language: lang,
        is_curated: false,
        order_index: idx + 1,
      }));

    // 4. Simpan ke cache Supabase (jika tabel sudah dimigrasi)
    if (supabase && lessonId && videos.length > 0) {
      await supabase
        .from('lesson_videos')
        .upsert(
          videos.map((v) => ({
            lesson_id: lessonId,
            ...v,
            cached_at: new Date().toISOString(),
          })),
          { onConflict: 'lesson_id,language,youtube_video_id' }
        );
    }

    return NextResponse.json({
      videos,
      source: 'youtube_api',
      query,
      fallbackSearchUrl,
    });
  } catch {
    return NextResponse.json({
      videos: [],
      source: 'network_error',
      query,
      fallbackSearchUrl,
      message: 'Tidak dapat terhubung ke YouTube API saat ini.',
    });
  }
}
