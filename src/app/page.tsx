'use client';

import { useEffect, useState, useCallback, useMemo } from 'react';
import Link from 'next/link';
import { createClient } from '@/lib/supabase/client';
import {
  Flame, Zap, Trophy, BookOpen, Calendar, Layers,
  Volume2, CheckCircle2, Lock, Play, Sparkles, X,
  ChevronDown, ChevronUp, Info
} from 'lucide-react';

const PERSONAL_USER_ID = '00000000-0000-0000-0000-000000000001';

type StageCode = '0' | 'N5' | 'N4' | 'N3' | 'N2';
type CategoryFilter = 'all' | 'vocab' | 'kanji' | 'grammar';

interface UserProfile {
  id: string;
  display_name: string;
  current_stage: StageCode;
  study_intensity: 'relaxed' | 'regular' | 'intensive';
  daily_xp_target: number;
  total_xp: number;
  current_level: number;
  current_streak: number;
}

interface Lesson {
  id: string;
  unit_id: string;
  order_index: number;
  title: string;
  lesson_type: string;
  xp_reward: number;
  estimated_minutes: number;
}

interface Unit {
  id: string;
  stage_code: StageCode;
  order_index: number;
  title: string;
  subtitle: string;
  description: string;
  theme_color?: string | null;
  lessons: Lesson[];
}

interface StudyItem {
  id: string;
  item_type?: string;
  term: string;
  reading: string;
  meaning: string;
  grammar_notes?: string | null;
  example_sentence?: string | null;
  example_reading?: string | null;
  example_translation?: string | null;
  quiz_prompt?: string;
  correct_answer: string;
  distractors: string[];
}

interface SrsCard {
  id: string;
  status: string;
  interval_days: number;
  study_items: StudyItem;
}

const STAGES: { code: StageCode; label: string }[] = [
  { code: '0', label: 'Tahap 0: Nol Mutlak (Kana)' },
  { code: 'N5', label: 'Tahap 1: JLPT N5' },
  { code: 'N4', label: 'Tahap 2: JLPT N4' },
  { code: 'N3', label: 'Tahap 3: JLPT N3' },
  { code: 'N2', label: 'Tahap 4: Target JLPT N2' },
];

const CATEGORY_META: Record<string, { label: string; badge: string }> = {
  kana: { label: 'Kana', badge: 'bg-white/20 text-white' },
  vocab: { label: 'Kosakata', badge: 'bg-white/20 text-white' },
  kanji: { label: 'Kanji', badge: 'bg-white/20 text-white' },
  grammar: { label: 'Tata Bahasa', badge: 'bg-white/20 text-white' },
};

function getUnitCategory(unit: Unit): string {
  return unit.lessons[0]?.lesson_type || 'vocab';
}

function getTermSizeClass(term: string, large = false): string {
  const len = term.length;
  if (len <= 2) return large ? 'text-6xl' : 'text-5xl';
  if (len <= 6) return large ? 'text-4xl' : 'text-4xl';
  if (len <= 12) return large ? 'text-3xl' : 'text-2xl';
  return 'text-2xl';
}

export default function DashboardPage() {
  const supabase = useMemo(() => createClient(), []);

  const [loading, setLoading] = useState(true);
  const [profile, setProfile] = useState<UserProfile | null>(null);
  const [dailyXp, setDailyXp] = useState(0);
  const [activeStage, setActiveStage] = useState<StageCode>('0');
  const [activeTab, setActiveTab] = useState<'path' | 'schedule' | 'srs'>('path');
  const [categoryFilter, setCategoryFilter] = useState<CategoryFilter>('all');
  const [expandedUnits, setExpandedUnits] = useState<Record<string, boolean>>({});

  const [units, setUnits] = useState<Unit[]>([]);
  const [progressMap, setProgressMap] = useState<Record<string, 'locked' | 'active' | 'completed'>>({});
  const [srsCards, setSrsCards] = useState<SrsCard[]>([]);

  // State Kuis
  const [activeLesson, setActiveLesson] = useState<Lesson | null>(null);
  const [quizItems, setQuizItems] = useState<StudyItem[]>([]);
  const [quizIndex, setQuizIndex] = useState(0);
  const [options, setOptions] = useState<string[]>([]);
  const [selectedOption, setSelectedOption] = useState<string | null>(null);
  const [correctCount, setCorrectCount] = useState(0);
  const [submittingQuiz, setSubmittingQuiz] = useState(false);

  // State SRS
  const [srsIndex, setSrsIndex] = useState(0);
  const [flipped, setFlipped] = useState(false);

  const speakJapanese = (text: string) => {
    if (typeof window === 'undefined' || !('speechSynthesis' in window) || !text) return;
    window.speechSynthesis.cancel();
    const cleanText = text.replace(/[〜～]/g, '');
    const utter = new SpeechSynthesisUtterance(cleanText);
    utter.lang = 'ja-JP';
    utter.rate = 0.9;
    window.speechSynthesis.speak(utter);
  };

  const loadData = useCallback(async () => {
    // 1. Ambil atau buat profil pribadi otomatis
    let { data: userProfile } = await supabase
      .from('users')
      .select('*')
      .eq('id', PERSONAL_USER_ID)
      .maybeSingle();

    if (!userProfile) {
      const { data: created } = await supabase
        .from('users')
        .insert({ id: PERSONAL_USER_ID, username: 'personal', display_name: 'Kristofer' })
        .select()
        .single();
      userProfile = created;
    }

    if (userProfile) {
      setProfile(userProfile);
      setActiveStage((prev) => (loading ? userProfile.current_stage : prev));
    }

    // 2. Ambil XP hari ini
    const today = new Date().toLocaleDateString('en-CA', { timeZone: 'Asia/Jakarta' });
    const { data: streakRow } = await supabase
      .from('daily_streaks')
      .select('xp_earned')
      .eq('user_id', PERSONAL_USER_ID)
      .eq('activity_date', today)
      .maybeSingle();
    setDailyXp(streakRow?.xp_earned || 0);

    // 3. Ambil seluruh Units & Lessons
    const { data: unitsData } = await supabase
      .from('units')
      .select('*, lessons(*)')
      .order('order_index', { ascending: true });

    if (unitsData) {
      const sortedUnits = unitsData.map((u: Unit) => ({
        ...u,
        lessons: (u.lessons || []).sort((a, b) => a.order_index - b.order_index),
      }));
      setUnits(sortedUnits);
    }

    // 4. Ambil progres lesson
    const { data: progData } = await supabase
      .from('user_lesson_progress')
      .select('lesson_id, status')
      .eq('user_id', PERSONAL_USER_ID);

    const pMap: Record<string, 'locked' | 'active' | 'completed'> = {};
    (progData || []).forEach((p) => {
      pMap[p.lesson_id] = p.status;
    });
    setProgressMap(pMap);

    // 5. Ambil kartu SRS yang jatuh tempo
    const { data: dueCards } = await supabase
      .from('user_srs_cards')
      .select('id, status, interval_days, study_items(*)')
      .eq('user_id', PERSONAL_USER_ID)
      .lte('next_review_at', new Date().toISOString())
      .limit(20);

    setSrsCards((dueCards as unknown as SrsCard[]) || []);
    setLoading(false);
  }, [supabase, loading]);

  useEffect(() => {
    let active = true;
    Promise.resolve().then(() => {
      if (active) void loadData();
    });
    return () => {
      active = false;
    };
  }, [loadData]);

  const stageUnits = useMemo(
    () => units.filter((u) => u.stage_code === activeStage),
    [units, activeStage]
  );

  // Hitung status efektif per lesson secara paralel per kategori (kana / vocab / kanji / grammar)
  const effectiveStatusMap = useMemo(() => {
    const map: Record<string, 'locked' | 'active' | 'completed'> = { ...progressMap };
    const byCat: Record<string, Lesson[]> = {};
    for (const u of stageUnits) {
      const cat = getUnitCategory(u);
      if (!byCat[cat]) byCat[cat] = [];
      byCat[cat].push(...u.lessons);
    }
    for (const list of Object.values(byCat)) {
      list.forEach((lesson, i) => {
        if (map[lesson.id] === 'completed' || map[lesson.id] === 'active') return;
        if (i === 0 || map[list[i - 1].id] === 'completed') {
          map[lesson.id] = 'active';
        } else {
          map[lesson.id] = 'locked';
        }
      });
    }
    return map;
  }, [stageUnits, progressMap]);

  const categoryCounts = useMemo(() => {
    const counts = { all: stageUnits.length, vocab: 0, kanji: 0, grammar: 0 };
    for (const u of stageUnits) {
      const cat = getUnitCategory(u);
      if (cat === 'vocab' || cat === 'kanji' || cat === 'grammar') counts[cat]++;
    }
    return counts;
  }, [stageUnits]);

  const filteredUnits = useMemo(() => {
    if (activeStage === '0' || categoryFilter === 'all') return stageUnits;
    return stageUnits.filter((u) => getUnitCategory(u) === categoryFilter);
  }, [stageUnits, activeStage, categoryFilter]);

  // Unit default yang terbuka: unit pertama yang masih punya lesson belum selesai
  const defaultOpenUnitId = useMemo(() => {
    if (filteredUnits.length === 0) return null;
    const firstActive =
      filteredUnits.find((u) =>
        u.lessons.some((l) => effectiveStatusMap[l.id] !== 'completed')
      ) || filteredUnits[0];
    return firstActive.id;
  }, [filteredUnits, effectiveStatusMap]);

  function toggleUnit(unitId: string) {
    setExpandedUnits((prev) => {
      const current = prev[unitId] ?? unitId === defaultOpenUnitId;
      return { ...prev, [unitId]: !current };
    });
  }

  function setAllExpanded(open: boolean) {
    const next: Record<string, boolean> = {};
    filteredUnits.forEach((u) => {
      next[u.id] = open;
    });
    setExpandedUnits(next);
  }

  async function startLesson(lesson: Lesson) {
    const { data: items } = await supabase
      .from('study_items')
      .select('*')
      .eq('lesson_id', lesson.id)
      .order('order_index', { ascending: true });

    if (!items || items.length === 0) {
      alert('Lesson ini belum memiliki soal di tabel study_items.');
      return;
    }

    setActiveLesson(lesson);
    setQuizItems(items);
    setQuizIndex(0);
    setCorrectCount(0);
    setSelectedOption(null);
    prepareOptions(items[0]);
    speakJapanese(items[0].term);
  }

  function prepareOptions(item: StudyItem) {
    const pool = [item.correct_answer, ...(item.distractors || [])];
    setOptions(pool.sort(() => Math.random() - 0.5));
  }

  function handleSelectAnswer(opt: string) {
    if (selectedOption) return;
    setSelectedOption(opt);
    const current = quizItems[quizIndex];
    if (opt === current.correct_answer) {
      setCorrectCount((c) => c + 1);
    }
    speakJapanese(current.term);
  }

  async function handleNextQuestion() {
    if (quizIndex + 1 < quizItems.length) {
      const nextIdx = quizIndex + 1;
      setQuizIndex(nextIdx);
      setSelectedOption(null);
      prepareOptions(quizItems[nextIdx]);
      speakJapanese(quizItems[nextIdx].term);
    } else if (activeLesson) {
      setSubmittingQuiz(true);
      const accuracy = Math.round((correctCount / quizItems.length) * 100);
      await supabase.rpc('complete_lesson', {
        p_lesson_id: activeLesson.id,
        p_accuracy: accuracy,
      });
      setSubmittingQuiz(false);
      setActiveLesson(null);
      await loadData();
    }
  }

  async function handleRateSrs(rating: number) {
    const card = srsCards[srsIndex];
    if (!card) return;
    await supabase.rpc('review_srs_card', {
      p_card_id: card.id,
      p_rating: rating,
    });
    setFlipped(false);
    if (srsIndex + 1 < srsCards.length) {
      setSrsIndex(srsIndex + 1);
    } else {
      setSrsIndex(0);
      await loadData();
    }
  }

  async function updateIntensity(intensity: 'relaxed' | 'regular' | 'intensive', targetXp: number) {
    if (!profile) return;
    await supabase
      .from('users')
      .update({ study_intensity: intensity, daily_xp_target: targetXp })
      .eq('id', PERSONAL_USER_ID);
    setProfile({ ...profile, study_intensity: intensity, daily_xp_target: targetXp });
  }

  if (loading || !profile) {
    return (
      <div className="min-h-screen bg-slate-50 flex items-center justify-center text-slate-600 font-semibold">
        Memuat ruang belajar pribadimu...
      </div>
    );
  }

  const dailyPct = Math.min(100, Math.round((dailyXp / profile.daily_xp_target) * 100));
  const currentQuizItem = activeLesson ? quizItems[quizIndex] : null;
  const isAnswerCorrect = currentQuizItem && selectedOption === currentQuizItem.correct_answer;
  const currentSrsItem = srsCards[srsIndex]?.study_items;

  return (
    <div className="min-h-screen bg-slate-50 text-slate-800 pb-20">
      {/* TOP BAR GAMIFIKASI */}
      <header className="sticky top-0 z-30 bg-white border-b border-slate-200 px-4 py-3">
        <div className="max-w-4xl mx-auto flex flex-wrap items-center justify-between gap-3">
          <div className="flex items-center gap-2">
            <div className="w-9 h-9 rounded-xl bg-emerald-500 text-white flex items-center justify-center font-bold">
              日
            </div>
            <select
              value={activeStage}
              onChange={(e) => {
                setActiveStage(e.target.value as StageCode);
                setCategoryFilter('all');
                setExpandedUnits({});
              }}
              className="font-bold text-sm bg-slate-100 border border-slate-200 rounded-xl px-3 py-1.5 text-slate-700 cursor-pointer"
            >
              {STAGES.map((s) => (
                <option key={s.code} value={s.code}>{s.label}</option>
              ))}
            </select>
          </div>

          <div className="flex items-center gap-4 text-sm font-bold">
            <div className="flex items-center gap-1 text-orange-500" title="Streak Harian">
              <Flame className="w-5 h-5 fill-orange-500" />
              <span>{profile.current_streak} Hari</span>
            </div>

            <div className="flex items-center gap-2">
              <Zap className="w-5 h-5 text-amber-500 fill-amber-500" />
              <div className="w-28 bg-slate-200 h-2.5 rounded-full overflow-hidden">
                <div className="bg-amber-400 h-full transition-all" style={{ width: `${dailyPct}%` }} />
              </div>
              <span className="text-xs text-slate-600">{dailyXp}/{profile.daily_xp_target} XP</span>
            </div>

            <div className="flex items-center gap-1 text-indigo-600">
              <Trophy className="w-4 h-4" />
              <span>Lv.{profile.current_level}</span>
            </div>
          </div>
        </div>
      </header>

      {/* NAVIGASI TAB */}
      <nav className="max-w-4xl mx-auto px-4 pt-4 flex flex-wrap gap-2">
        <button
          onClick={() => setActiveTab('path')}
          className={`flex items-center gap-2 px-4 py-2 rounded-xl text-sm font-bold cursor-pointer ${
            activeTab === 'path' ? 'bg-emerald-500 text-white' : 'bg-white border border-slate-200 text-slate-600'
          }`}
        >
          <BookOpen className="w-4 h-4" /> Peta Belajar
        </button>
        <button
          onClick={() => setActiveTab('schedule')}
          className={`flex items-center gap-2 px-4 py-2 rounded-xl text-sm font-bold cursor-pointer ${
            activeTab === 'schedule' ? 'bg-emerald-500 text-white' : 'bg-white border border-slate-200 text-slate-600'
          }`}
        >
          <Calendar className="w-4 h-4" /> Jadwal Harian
        </button>
        <button
          onClick={() => setActiveTab('srs')}
          className={`flex items-center gap-2 px-4 py-2 rounded-xl text-sm font-bold cursor-pointer ${
            activeTab === 'srs' ? 'bg-emerald-500 text-white' : 'bg-white border border-slate-200 text-slate-600'
          }`}
        >
          <Layers className="w-4 h-4" /> Review SRS ({srsCards.length})
        </button>
      </nav>

      {/* KONTEN UTAMA */}
      <main className="max-w-4xl mx-auto px-4 mt-6">
        {activeTab === 'path' && (
          <div className="space-y-5">
            {/* FILTER KATEGORI + KONTROL COLLAPSE */}
            {stageUnits.length > 0 && (
              <div className="flex flex-wrap items-center justify-between gap-2 bg-white p-3 rounded-2xl border border-slate-200">
                {activeStage !== '0' ? (
                  <div className="flex flex-wrap gap-1.5">
                    {(
                      [
                        { key: 'all', label: `Semua (${categoryCounts.all})` },
                        { key: 'vocab', label: `Kosakata (${categoryCounts.vocab})` },
                        { key: 'kanji', label: `Kanji (${categoryCounts.kanji})` },
                        { key: 'grammar', label: `Tata Bahasa (${categoryCounts.grammar})` },
                      ] as { key: CategoryFilter; label: string }[]
                    ).map((cat) => (
                      <button
                        key={cat.key}
                        onClick={() => {
                          setCategoryFilter(cat.key);
                          setExpandedUnits({});
                        }}
                        className={`px-3 py-1.5 rounded-xl text-xs font-bold transition cursor-pointer ${
                          categoryFilter === cat.key
                            ? 'bg-slate-800 text-white'
                            : 'bg-slate-100 text-slate-600 hover:bg-slate-200'
                        }`}
                      >
                        {cat.label}
                      </button>
                    ))}
                  </div>
                ) : (
                  <div className="text-xs font-bold text-slate-500 px-1">
                    {stageUnits.length} Unit Aksara Kana
                  </div>
                )}

                <div className="flex items-center gap-1.5">
                  <button
                    onClick={() => setAllExpanded(true)}
                    className="px-2.5 py-1 rounded-lg text-xs font-semibold text-slate-600 hover:bg-slate-100 cursor-pointer"
                  >
                    Buka Semua
                  </button>
                  <span className="text-slate-300">|</span>
                  <button
                    onClick={() => setAllExpanded(false)}
                    className="px-2.5 py-1 rounded-lg text-xs font-semibold text-slate-600 hover:bg-slate-100 cursor-pointer"
                  >
                    Tutup Semua
                  </button>
                </div>
              </div>
            )}

            {filteredUnits.length === 0 ? (
              <div className="bg-white rounded-2xl border border-dashed border-slate-300 p-8 text-center">
                <p className="font-bold text-slate-700 mb-1">Belum ada Unit di {activeStage}</p>
                <p className="text-sm text-slate-500">
                  Tambahkan data ke tabel <code>units</code> dan <code>lessons</code> di Supabase untuk mengisi tahap ini.
                </p>
              </div>
            ) : (
              filteredUnits.map((unit) => {
                const isOpen = expandedUnits[unit.id] ?? unit.id === defaultOpenUnitId;
                const cat = getUnitCategory(unit);
                const catMeta = CATEGORY_META[cat] || CATEGORY_META.vocab;
                const doneCount = unit.lessons.filter(
                  (l) => effectiveStatusMap[l.id] === 'completed'
                ).length;
                const totalCount = unit.lessons.length;
                const headerBg = unit.theme_color || '#10B981';

                return (
                  <div
                    key={unit.id}
                    className="bg-white rounded-3xl border border-slate-200 overflow-hidden shadow-xs"
                  >
                    <button
                      type="button"
                      onClick={() => toggleUnit(unit.id)}
                      style={{ backgroundColor: headerBg }}
                      className="w-full text-left text-white p-5 flex items-center justify-between gap-4 cursor-pointer hover:brightness-95 transition"
                    >
                      <div className="min-w-0">
                        <div className="flex flex-wrap items-center gap-2 mb-1">
                          <span className={`text-[11px] font-extrabold uppercase px-2 py-0.5 rounded-full ${catMeta.badge}`}>
                            {catMeta.label}
                          </span>
                          <span className="text-xs font-bold uppercase opacity-90 truncate">
                            {unit.subtitle}
                          </span>
                        </div>
                        <h2 className="text-lg sm:text-xl font-extrabold">{unit.title}</h2>
                        <p className="text-xs sm:text-sm opacity-90 mt-0.5">{unit.description}</p>
                      </div>

                      <div className="flex items-center gap-3 shrink-0">
                        <span className="text-xs font-extrabold bg-black/20 px-2.5 py-1 rounded-full whitespace-nowrap">
                          {doneCount}/{totalCount}
                        </span>
                        {isOpen ? (
                          <ChevronUp className="w-5 h-5 opacity-90" />
                        ) : (
                          <ChevronDown className="w-5 h-5 opacity-90" />
                        )}
                      </div>
                    </button>

                    {isOpen && (
                      <div className="p-5 flex flex-col items-center gap-3.5">
                        {unit.lessons.map((lesson) => {
                          const status = effectiveStatusMap[lesson.id] || 'locked';
                          const isLocked = status === 'locked';
                          const isDone = status === 'completed';

                          return (
                            <div
                              key={lesson.id}
                              className={`w-full max-w-md flex items-center justify-between p-4 rounded-2xl border-2 transition ${
                                isDone
                                  ? 'bg-emerald-50 border-emerald-400 text-emerald-900'
                                  : isLocked
                                  ? 'bg-slate-100 border-slate-200 text-slate-400'
                                  : 'bg-white border-emerald-500 shadow-sm hover:shadow-md'
                              }`}
                            >
                              {isLocked ? (
                                <div className="flex items-center gap-3 text-left min-w-0 flex-1 cursor-not-allowed">
                                  <div className="w-10 h-10 shrink-0 rounded-full flex items-center justify-center font-bold bg-slate-200 text-slate-400">
                                    <Lock className="w-4 h-4" />
                                  </div>
                                  <div className="min-w-0">
                                    <div className="font-bold text-sm truncate">{lesson.title}</div>
                                    <div className="text-xs opacity-75">
                                      +{lesson.xp_reward} XP • {lesson.estimated_minutes} menit
                                    </div>
                                  </div>
                                </div>
                              ) : (
                                <>
                                  <Link
                                    href={`/lesson/${lesson.id}`}
                                    className="flex items-center gap-3 text-left min-w-0 flex-1"
                                  >
                                    <div
                                      className={`w-10 h-10 shrink-0 rounded-full flex items-center justify-center font-bold ${
                                        isDone
                                          ? 'bg-emerald-500 text-white'
                                          : 'bg-emerald-100 text-emerald-700'
                                      }`}
                                    >
                                      {isDone ? (
                                        <CheckCircle2 className="w-5 h-5" />
                                      ) : (
                                        <BookOpen className="w-4 h-4" />
                                      )}
                                    </div>
                                    <div className="min-w-0">
                                      <div className="font-bold text-sm truncate">{lesson.title}</div>
                                      <div className="text-xs opacity-75">
                                        +{lesson.xp_reward} XP • {lesson.estimated_minutes} menit
                                      </div>
                                    </div>
                                  </Link>
                                  <div className="shrink-0 ml-2 flex items-center gap-1.5">
                                    <Link
                                      href={`/lesson/${lesson.id}`}
                                      className="text-xs font-extrabold px-3 py-1.5 rounded-full bg-emerald-500 hover:bg-emerald-600 text-white transition"
                                    >
                                      {isDone ? 'Materi' : 'Belajar'}
                                    </Link>
                                    <button
                                      type="button"
                                      onClick={() => startLesson(lesson)}
                                      className="text-xs font-bold px-2.5 py-1.5 rounded-full bg-slate-100 hover:bg-slate-200 text-slate-700 cursor-pointer transition"
                                      title="Langsung mulai kuis"
                                    >
                                      <Play className="w-3.5 h-3.5" />
                                    </button>
                                  </div>
                                </>
                              )}
                            </div>
                          );
                        })}
                      </div>
                    )}
                  </div>
                );
              })
            )}
          </div>
        )}

        {activeTab === 'schedule' && (
          <div className="bg-white rounded-3xl border border-slate-200 p-6 space-y-6">
            <div>
              <h2 className="text-lg font-extrabold">Target Harian & Intensitas 0 → N2</h2>
              <p className="text-sm text-slate-500">Pilih target XP harian untuk menjaga streak tetap menyala.</p>
            </div>
            <div className="grid sm:grid-cols-3 gap-3">
              {[
                { key: 'relaxed', title: 'Santai', xp: 30, desc: '20 mnt/hari • ~24 bulan ke N2' },
                { key: 'regular', title: 'Reguler', xp: 50, desc: '35 mnt/hari • ~15 bulan ke N2' },
                { key: 'intensive', title: 'Intensif', xp: 80, desc: '60 mnt/hari • ~10 bulan ke N2' },
              ].map((item) => (
                <button
                  key={item.key}
                  onClick={() => updateIntensity(item.key as 'relaxed' | 'regular' | 'intensive', item.xp)}
                  className={`p-4 rounded-2xl border-2 text-left cursor-pointer ${
                    profile.study_intensity === item.key ? 'border-emerald-500 bg-emerald-50' : 'border-slate-200'
                  }`}
                >
                  <div className="font-extrabold">{item.title} ({item.xp} XP)</div>
                  <div className="text-xs text-slate-500 mt-1">{item.desc}</div>
                </button>
              ))}
            </div>
          </div>
        )}

        {activeTab === 'srs' && (
          <div className="bg-white rounded-3xl border border-slate-200 p-6">
            {srsCards.length === 0 || !currentSrsItem ? (
              <div className="text-center py-10">
                <Sparkles className="w-10 h-10 text-emerald-500 mx-auto mb-2" />
                <p className="font-bold">Semua kartu SRS hari ini sudah selesai direview!</p>
                <p className="text-sm text-slate-500">Selesaikan lesson baru di Peta Belajar untuk menambah kartu otomatis.</p>
              </div>
            ) : (
              <div className="max-w-lg mx-auto text-center space-y-4">
                <div className="text-xs font-bold text-slate-400">
                  Kartu {srsIndex + 1} dari {srsCards.length}
                </div>
                <div
                  onClick={() => setFlipped(!flipped)}
                  className="min-h-60 rounded-3xl border-2 border-slate-200 p-6 flex flex-col items-center justify-center cursor-pointer hover:border-emerald-400 transition"
                >
                  <div className={`${getTermSizeClass(currentSrsItem.term)} font-extrabold mb-3 break-words`}>
                    {currentSrsItem.term}
                  </div>
                  <button
                    type="button"
                    onClick={(e) => {
                      e.stopPropagation();
                      speakJapanese(currentSrsItem.term);
                    }}
                    className="inline-flex items-center gap-1 text-xs bg-slate-100 px-3 py-1 rounded-full text-slate-600 mb-3 cursor-pointer hover:bg-slate-200"
                  >
                    <Volume2 className="w-3.5 h-3.5" /> Dengarkan
                  </button>
                  {flipped ? (
                    <div className="pt-4 mt-1 border-t border-slate-100 w-full space-y-2.5 text-left">
                      <div className="text-center">
                        <div className="text-emerald-600 font-bold text-sm">{currentSrsItem.reading}</div>
                        <div className="text-slate-800 font-extrabold text-lg mt-0.5">{currentSrsItem.meaning}</div>
                      </div>
                      {currentSrsItem.grammar_notes && (
                        <div className="text-xs bg-slate-50 border border-slate-200 rounded-xl p-2.5 text-slate-600">
                          {currentSrsItem.grammar_notes}
                        </div>
                      )}
                      {currentSrsItem.example_sentence && (
                        <div className="text-xs bg-emerald-50/60 border border-emerald-100 rounded-xl p-3 space-y-1">
                          <div className="flex items-start justify-between gap-2">
                            <span className="font-bold text-slate-800 text-sm">
                              {currentSrsItem.example_sentence}
                            </span>
                            <button
                              type="button"
                              onClick={(e) => {
                                e.stopPropagation();
                                speakJapanese(currentSrsItem.example_sentence || '');
                              }}
                              className="shrink-0 p-1 rounded-full bg-white text-emerald-700 hover:bg-emerald-100 cursor-pointer"
                              title="Putar contoh"
                            >
                              <Volume2 className="w-3.5 h-3.5" />
                            </button>
                          </div>
                          {currentSrsItem.example_reading && (
                            <div className="text-slate-500">{currentSrsItem.example_reading}</div>
                          )}
                          {currentSrsItem.example_translation && (
                            <div className="text-slate-700 font-medium">{currentSrsItem.example_translation}</div>
                          )}
                        </div>
                      )}
                    </div>
                  ) : (
                    <div className="text-xs text-slate-400">Klik kartu untuk melihat arti & detail</div>
                  )}
                </div>

                {flipped && (
                  <div className="grid grid-cols-4 gap-2">
                    {[
                      { r: 1, label: 'Lagi', cls: 'bg-rose-100 text-rose-700 hover:bg-rose-200' },
                      { r: 2, label: 'Sulit', cls: 'bg-amber-100 text-amber-700 hover:bg-amber-200' },
                      { r: 3, label: 'Bagus', cls: 'bg-emerald-100 text-emerald-700 hover:bg-emerald-200' },
                      { r: 4, label: 'Mudah', cls: 'bg-sky-100 text-sky-700 hover:bg-sky-200' },
                    ].map((btn) => (
                      <button
                        key={btn.r}
                        onClick={() => handleRateSrs(btn.r)}
                        className={`py-2.5 rounded-xl font-bold text-xs cursor-pointer transition ${btn.cls}`}
                      >
                        {btn.label}
                      </button>
                    ))}
                  </div>
                )}
              </div>
            )}
          </div>
        )}
      </main>

      {/* MODAL KUIS INTERAKTIF */}
      {activeLesson && currentQuizItem && (
        <div className="fixed inset-0 z-50 bg-slate-900/60 flex items-center justify-center p-4">
          <div className="bg-white w-full max-w-lg max-h-[90vh] overflow-y-auto rounded-3xl p-6 space-y-5">
            <div className="space-y-2">
              <div className="flex items-center justify-between">
                <span className="text-xs font-bold text-slate-500">
                  Soal {quizIndex + 1} / {quizItems.length}
                </span>
                <button
                  onClick={() => setActiveLesson(null)}
                  className="text-slate-400 hover:text-slate-600 cursor-pointer"
                >
                  <X className="w-5 h-5" />
                </button>
              </div>
              <div className="w-full bg-slate-100 h-2 rounded-full overflow-hidden">
                <div
                  className="bg-emerald-500 h-full transition-all"
                  style={{ width: `${Math.round(((quizIndex + (selectedOption ? 1 : 0)) / quizItems.length) * 100)}%` }}
                />
              </div>
            </div>

            <div className="text-center space-y-2.5">
              <p className="text-sm font-semibold text-slate-500">
                {currentQuizItem.quiz_prompt || 'Pilih jawaban yang tepat:'}
              </p>
              <div className={`${getTermSizeClass(currentQuizItem.term, true)} font-extrabold text-slate-800 py-1 break-words`}>
                {currentQuizItem.term}
              </div>
              <button
                onClick={() => speakJapanese(currentQuizItem.term)}
                className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-full bg-emerald-50 text-emerald-700 text-xs font-bold cursor-pointer hover:bg-emerald-100"
              >
                <Volume2 className="w-4 h-4" /> Putar Suara
              </button>
            </div>

            <div className="grid grid-cols-1 sm:grid-cols-2 gap-2.5">
              {options.map((opt) => {
                const isCorrect = opt === currentQuizItem.correct_answer;
                const isSelected = opt === selectedOption;
                let style = 'border-slate-200 hover:border-emerald-400 text-slate-700';
                if (selectedOption) {
                  if (isCorrect) style = 'border-emerald-500 bg-emerald-50 text-emerald-800';
                  else if (isSelected) style = 'border-rose-500 bg-rose-50 text-rose-800';
                  else style = 'border-slate-100 text-slate-400';
                }

                return (
                  <button
                    key={opt}
                    onClick={() => handleSelectAnswer(opt)}
                    className={`p-3.5 rounded-2xl border-2 font-bold text-sm sm:text-base transition cursor-pointer ${style}`}
                  >
                    {opt}
                  </button>
                );
              })}
            </div>

            {selectedOption && (
              <div className="space-y-4">
                {/* PANEL DETAIL MATERI */}
                <div
                  className={`rounded-2xl border p-4 space-y-2.5 text-sm ${
                    isAnswerCorrect
                      ? 'bg-emerald-50/70 border-emerald-200'
                      : 'bg-rose-50/70 border-rose-200'
                  }`}
                >
                  <div className="flex items-center justify-between gap-2">
                    <span
                      className={`font-extrabold ${
                        isAnswerCorrect ? 'text-emerald-700' : 'text-rose-700'
                      }`}
                    >
                      {isAnswerCorrect ? 'Benar!' : `Jawaban benar: ${currentQuizItem.correct_answer}`}
                    </span>
                    {currentQuizItem.reading && currentQuizItem.reading !== currentQuizItem.term && (
                      <span className="text-xs font-bold bg-white/80 text-slate-700 px-2.5 py-0.5 rounded-full border border-slate-200">
                        {currentQuizItem.reading}
                      </span>
                    )}
                  </div>

                  {currentQuizItem.grammar_notes && (
                    <div className="flex items-start gap-2 text-xs text-slate-700 bg-white/80 rounded-xl p-2.5 border border-slate-200/70">
                      <Info className="w-4 h-4 text-slate-400 shrink-0 mt-0.5" />
                      <span>{currentQuizItem.grammar_notes}</span>
                    </div>
                  )}

                  {currentQuizItem.example_sentence && (
                    <div className="bg-white/90 rounded-xl p-3 border border-slate-200/70 space-y-1">
                      <div className="flex items-start justify-between gap-2">
                        <span className="font-bold text-slate-800 text-sm">
                          {currentQuizItem.example_sentence}
                        </span>
                        <button
                          type="button"
                          onClick={() => speakJapanese(currentQuizItem.example_sentence || '')}
                          className="shrink-0 p-1.5 rounded-full bg-emerald-50 text-emerald-700 hover:bg-emerald-100 cursor-pointer"
                          title="Putar contoh kalimat"
                        >
                          <Volume2 className="w-3.5 h-3.5" />
                        </button>
                      </div>
                      {currentQuizItem.example_reading && (
                        <div className="text-xs text-slate-500">{currentQuizItem.example_reading}</div>
                      )}
                      {currentQuizItem.example_translation && (
                        <div className="text-xs text-slate-700 font-medium">
                          {currentQuizItem.example_translation}
                        </div>
                      )}
                    </div>
                  )}
                </div>

                <button
                  onClick={handleNextQuestion}
                  disabled={submittingQuiz}
                  className="w-full py-3.5 rounded-2xl bg-emerald-500 hover:bg-emerald-600 text-white font-extrabold cursor-pointer transition"
                >
                  {submittingQuiz
                    ? 'Menyimpan XP & Streak...'
                    : quizIndex + 1 < quizItems.length
                    ? 'Lanjut'
                    : `Selesai (+${activeLesson.xp_reward} XP)`}
                </button>
              </div>
            )}
          </div>
        </div>
      )}
    </div>
  );
}
