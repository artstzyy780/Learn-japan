-- Migrasi: Mode Buku Pelajaran (lesson_guides) & Video Penjelasan YouTube (lesson_videos)
-- Jalankan file ini 1x di Supabase Dashboard > SQL Editor.

begin;

-- 1. Tabel Buku Pelajaran per Lesson
create table if not exists lesson_guides (
  id uuid primary key,
  lesson_id uuid not null unique references lessons(id) on delete cascade,
  summary text not null default '',
  content_md text not null default '',
  tips text,
  mini_dialogue jsonb not null default '[]'::jsonb,
  youtube_query text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- 2. Tabel Cache & Kurasi Video YouTube per Lesson
create table if not exists lesson_videos (
  id uuid primary key default gen_random_uuid(),
  lesson_id uuid not null references lessons(id) on delete cascade,
  youtube_video_id text not null,
  title text not null,
  channel_title text not null default '',
  thumbnail_url text not null default '',
  language text not null default 'id' check (language in ('id', 'en', 'ja')),
  is_curated boolean not null default false,
  order_index int not null default 1,
  cached_at timestamptz not null default now(),
  unique (lesson_id, language, youtube_video_id)
);

create index if not exists idx_lesson_videos_lookup
  on lesson_videos (lesson_id, language, order_index);

-- 3. RLS Policies (mode personal / public read + cache write)
alter table lesson_guides enable row level security;
alter table lesson_videos enable row level security;

drop policy if exists "Allow public read lesson_guides" on lesson_guides;
create policy "Allow public read lesson_guides"
  on lesson_guides for select
  using (true);

drop policy if exists "Allow public read lesson_videos" on lesson_videos;
create policy "Allow public read lesson_videos"
  on lesson_videos for select
  using (true);

drop policy if exists "Allow cache insert lesson_videos" on lesson_videos;
create policy "Allow cache insert lesson_videos"
  on lesson_videos for insert
  with check (is_curated = false);

drop policy if exists "Allow cache update lesson_videos" on lesson_videos;
create policy "Allow cache update lesson_videos"
  on lesson_videos for update
  using (is_curated = false)
  with check (is_curated = false);

commit;
