'use client';

import { useEffect, useState, useCallback } from 'react';
import { Video, ExternalLink, RefreshCw, AlertCircle, PlayCircle } from 'lucide-react';

type VideoLang = 'id' | 'en' | 'ja';

interface VideoItem {
  youtube_video_id: string;
  title: string;
  channel_title: string;
  thumbnail_url: string;
  language: VideoLang;
  is_curated?: boolean;
}

interface YouTubeResponse {
  videos: VideoItem[];
  source: string;
  query: string;
  fallbackSearchUrl: string;
  message?: string;
}

interface YouTubeSectionProps {
  lessonId: string;
  lessonTitle: string;
  lessonType: string;
  stageCode: string;
  youtubeQuery?: string | null;
}

export function YouTubeSection({
  lessonId,
  lessonTitle,
  lessonType,
  stageCode,
  youtubeQuery,
}: YouTubeSectionProps) {
  const [lang, setLang] = useState<VideoLang>('id');
  const [loading, setLoading] = useState(true);
  const [data, setData] = useState<YouTubeResponse | null>(null);
  const [selectedId, setSelectedId] = useState<string | null>(null);

  const fetchVideos = useCallback(
    async (targetLang: VideoLang, refresh = false) => {
      setLoading(true);
      try {
        const params = new URLSearchParams({
          lessonId,
          lang: targetLang,
          title: lessonTitle,
          type: lessonType,
          stage: stageCode,
        });
        if (youtubeQuery) params.set('q', youtubeQuery);
        if (refresh) params.set('refresh', '1');

        const res = await fetch(`/api/youtube?${params.toString()}`);
        const json = (await res.json()) as YouTubeResponse;
        setData(json);
        setSelectedId(json.videos?.[0]?.youtube_video_id || null);
      } catch {
        setData(null);
        setSelectedId(null);
      } finally {
        setLoading(false);
      }
    },
    [lessonId, lessonTitle, lessonType, stageCode, youtubeQuery]
  );

  useEffect(() => {
    let active = true;
    Promise.resolve().then(() => {
      if (active) void fetchVideos(lang, false);
    });
    return () => {
      active = false;
    };
  }, [fetchVideos, lang]);

  const activeVideo = data?.videos.find((v) => v.youtube_video_id === selectedId) || data?.videos[0];

  return (
    <div className="space-y-4">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <div className="flex items-center gap-2">
          <Video className="w-5 h-5 text-red-600" />
          <h3 className="font-extrabold text-slate-800">Video Penjelasan YouTube</h3>
        </div>

        <div className="flex items-center gap-1.5">
          {(
            [
              { key: 'id', label: 'Indonesia' },
              { key: 'en', label: 'English' },
              { key: 'ja', label: '日本語' },
            ] as { key: VideoLang; label: string }[]
          ).map((item) => (
            <button
              key={item.key}
              type="button"
              onClick={() => setLang(item.key)}
              className={`px-3 py-1 rounded-xl text-xs font-bold cursor-pointer transition ${
                lang === item.key
                  ? 'bg-red-600 text-white'
                  : 'bg-slate-100 text-slate-600 hover:bg-slate-200'
              }`}
            >
              {item.label}
            </button>
          ))}
          <button
            type="button"
            onClick={() => void fetchVideos(lang, true)}
            disabled={loading}
            title="Cari ulang video"
            className="p-1.5 rounded-xl bg-slate-100 text-slate-600 hover:bg-slate-200 cursor-pointer disabled:opacity-50"
          >
            <RefreshCw className={`w-3.5 h-3.5 ${loading ? 'animate-spin' : ''}`} />
          </button>
        </div>
      </div>

      {loading ? (
        <div className="aspect-video w-full rounded-2xl bg-slate-100 animate-pulse flex items-center justify-center text-sm font-semibold text-slate-500">
          Mencari video penjelasan terbaik...
        </div>
      ) : activeVideo ? (
        <div className="space-y-4">
          <div className="aspect-video w-full rounded-2xl overflow-hidden bg-black shadow-sm">
            <iframe
              className="w-full h-full"
              src={`https://www.youtube-nocookie.com/embed/${activeVideo.youtube_video_id}`}
              title={activeVideo.title}
              allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture"
              allowFullScreen
            />
          </div>

          <div className="flex flex-wrap items-center justify-between gap-2 px-1">
            <div>
              <div className="font-bold text-slate-800 text-sm">{activeVideo.title}</div>
              <div className="text-xs text-slate-500">{activeVideo.channel_title}</div>
            </div>
            {data?.fallbackSearchUrl && (
              <a
                href={data.fallbackSearchUrl}
                target="_blank"
                rel="noopener noreferrer"
                className="inline-flex items-center gap-1.5 text-xs font-bold text-red-600 hover:underline"
              >
                Lihat lainnya di YouTube <ExternalLink className="w-3.5 h-3.5" />
              </a>
            )}
          </div>

          {data && data.videos.length > 1 && (
            <div className="grid sm:grid-cols-3 gap-2.5">
              {data.videos.map((v) => {
                const isSelected = v.youtube_video_id === activeVideo.youtube_video_id;
                return (
                  <button
                    key={v.youtube_video_id}
                    type="button"
                    onClick={() => setSelectedId(v.youtube_video_id)}
                    className={`text-left p-2.5 rounded-2xl border-2 transition cursor-pointer flex flex-col gap-1.5 ${
                      isSelected
                        ? 'border-red-500 bg-red-50/50'
                        : 'border-slate-200 bg-white hover:border-slate-300'
                    }`}
                  >
                    <div className="flex items-start gap-2">
                      <PlayCircle
                        className={`w-4 h-4 shrink-0 mt-0.5 ${
                          isSelected ? 'text-red-600' : 'text-slate-400'
                        }`}
                      />
                      <span className="text-xs font-bold text-slate-800 line-clamp-2">{v.title}</span>
                    </div>
                    <span className="text-[11px] text-slate-500 truncate pl-6">{v.channel_title}</span>
                  </button>
                );
              })}
            </div>
          )}
        </div>
      ) : (
        <div className="rounded-2xl border border-amber-200 bg-amber-50/70 p-5 space-y-3">
          <div className="flex items-start gap-2.5">
            <AlertCircle className="w-5 h-5 text-amber-600 shrink-0 mt-0.5" />
            <div className="space-y-1 text-sm">
              <div className="font-bold text-amber-900">
                {data?.source === 'no_api_key'
                  ? 'YouTube API Key belum dipasang'
                  : 'Video embed belum tersedia'}
              </div>
              <p className="text-xs text-amber-800 leading-relaxed">
                {data?.message ||
                  'Tambahkan YOUTUBE_API_KEY di file .env.local agar video penjelasan otomatis diputar di sini.'}
              </p>
            </div>
          </div>

          <div className="flex flex-wrap items-center gap-2 pt-1">
            <a
              href={
                data?.fallbackSearchUrl ||
                `https://www.youtube.com/results?search_query=${encodeURIComponent(
                  `JLPT ${stageCode} ${lessonTitle} bahasa indonesia`
                )}`
              }
              target="_blank"
              rel="noopener noreferrer"
              className="inline-flex items-center gap-2 px-4 py-2 rounded-xl bg-red-600 hover:bg-red-700 text-white text-xs font-extrabold transition"
            >
              <Video className="w-4 h-4" />
              Cari &quot;{data?.query || lessonTitle}&quot; di YouTube
              <ExternalLink className="w-3.5 h-3.5" />
            </a>
          </div>
        </div>
      )}
    </div>
  );
}
