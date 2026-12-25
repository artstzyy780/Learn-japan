'use client';

import { useEffect, useState, useMemo, useCallback, Suspense } from 'react';
import { useParams, useRouter, useSearchParams } from 'next/navigation';
import Link from 'next/link';
import ReactMarkdown from 'react-markdown';
import remarkGfm from 'remark-gfm';
import { createClient } from '@/lib/supabase/client';
import { YouTubeSection } from '@/components/YouTubeSection';
import { MiniDialogue, DialogueLine } from '@/components/MiniDialogue';
import {
  ArrowLeft, BookOpen, Video, ListChecks, Play,
  Volume2, Lightbulb, Info, CheckCircle2, Sparkles, RotateCcw
} from 'lucide-react';

interface LessonData {
  id: string;
  unit_id: string;
  order_index: number;
  title: string;
  lesson_type: string;
  xp_reward: number;
  estimated_minutes: number;
  units?: {
    id: string;
    stage_code: string;
    title: string;
    subtitle: string;
    theme_color?: string | null;
  };
}

interface LessonGuide {
  id: string;
  lesson_id: string;
  summary: string;
  content_md: string;
  tips?: string | null;
  mini_dialogue?: DialogueLine[] | null;
  youtube_query?: string | null;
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
  order_index: number;
}

function getTermSizeClass(term: string): string {
  const len = term.length;
  if (len <= 2) return 'text-6xl';
  if (len <= 6) return 'text-4xl';
  if (len <= 12) return 'text-3xl';
  return 'text-2xl';
}

function LessonTextbookContent() {
  const params = useParams<{ id: string }>();
  const router = useRouter();
  const searchParams = useSearchParams();
  const supabase = useMemo(() => createClient(), []);
  const lessonId = params?.id || '';

  const [loading, setLoading] = useState(true);
  const [lesson, setLesson] = useState<LessonData | null>(null);
  const [guide, setGuide] = useState<LessonGuide | null>(null);
  const [items, setItems] = useState<StudyItem[]>([]);
  const [activeTab, setActiveTab] = useState<'materi' | 'daftar' | 'video'>('materi');

  // Mode Kuis
  const [mode, setMode] = useState<'study' | 'quiz' | 'done'>('study');
  const [quizIndex, setQuizIndex] = useState(0);
  const [options, setOptions] = useState<string[]>([]);
  const [selectedOption, setSelectedOption] = useState<string | null>(null);
  const [correctCount, setCorrectCount] = useState(0);
  const [submittingQuiz, setSubmittingQuiz] = useState(false);

  const speakJapanese = useCallback((text: string) => {
    if (typeof window === 'undefined' || !('speechSynthesis' in window) || !text) return;
    window.speechSynthesis.cancel();
    const utter = new SpeechSynthesisUtterance(text.replace(/[〜～]/g, ''));
    utter.lang = 'ja-JP';
    utter.rate = 0.9;
    window.speechSynthesis.speak(utter);
  }, []);

  const prepareOptions = useCallback((item: StudyItem) => {
    const pool = [item.correct_answer, ...(item.distractors || [])];
    setOptions(pool.sort(() => Math.random() - 0.5));
  }, []);

  const startQuiz = useCallback(
    (sourceItems: StudyItem[]) => {
      if (!sourceItems.length) return;
      setMode('quiz');
      setQuizIndex(0);
      setCorrectCount(0);
      setSelectedOption(null);
      prepareOptions(sourceItems[0]);
      speakJapanese(sourceItems[0].term);
    },
    [prepareOptions, speakJapanese]
  );

  useEffect(() => {
    if (!lessonId) return;
    let active = true;

    async function load() {
      setLoading(true);
      const [lessonRes, itemsRes, guideRes] = await Promise.all([
        supabase
          .from('lessons')
          .select('*, units(id, stage_code, title, subtitle, theme_color)')
          .eq('id', lessonId)
          .maybeSingle(),
        supabase
          .from('study_items')
          .select('*')
          .eq('lesson_id', lessonId)
          .order('order_index', { ascending: true }),
        supabase
          .from('lesson_guides')
          .select('*')
          .eq('lesson_id', lessonId)
          .maybeSingle(),
      ]);

      if (!active) return;

      setLesson((lessonRes.data as unknown as LessonData) || null);
      const loadedItems = (itemsRes.data as StudyItem[]) || [];
      setItems(loadedItems);
      // Abaikan error jika tabel lesson_guides belum dimigrasi
      setGuide(guideRes.error ? null : (guideRes.data as LessonGuide | null));
      setLoading(false);

      if (searchParams.get('mode') === 'quiz' && loadedItems.length > 0) {
        startQuiz(loadedItems);
      }
    }

    void load();
    return () => {
      active = false;
    };
  }, [lessonId, supabase, searchParams, startQuiz]);

  function handleSelectAnswer(opt: string) {
    if (selectedOption || !items[quizIndex]) return;
    setSelectedOption(opt);
    if (opt === items[quizIndex].correct_answer) {
      setCorrectCount((c) => c + 1);
    }
    speakJapanese(items[quizIndex].term);
  }

  async function handleNextQuestion() {
    if (quizIndex + 1 < items.length) {
      const nextIdx = quizIndex + 1;
      setQuizIndex(nextIdx);
      setSelectedOption(null);
      prepareOptions(items[nextIdx]);
      speakJapanese(items[nextIdx].term);
    } else if (lesson) {
      setSubmittingQuiz(true);
      const accuracy = Math.round((correctCount / items.length) * 100);
      await supabase.rpc('complete_lesson', {
        p_lesson_id: lesson.id,
        p_accuracy: accuracy,
      });
      setSubmittingQuiz(false);
      setMode('done');
    }
  }

  if (loading) {
    return (
      <div className="min-h-screen bg-slate-50 flex items-center justify-center text-slate-600 font-semibold">
        Membuka halaman buku pelajaran...
      </div>
    );
  }

  if (!lesson) {
    return (
      <div className="min-h-screen bg-slate-50 flex flex-col items-center justify-center gap-4 p-6 text-center">
        <p className="font-bold text-slate-700">Lesson tidak ditemukan.</p>
        <Link
          href="/"
          className="px-4 py-2 rounded-xl bg-emerald-500 text-white text-sm font-bold"
        >
          Kembali ke Peta Belajar
        </Link>
      </div>
    );
  }

  const stageCode = lesson.units?.stage_code || 'N5';
  const themeColor = lesson.units?.theme_color || '#10B981';
  const currentQuizItem = items[quizIndex];
  const isAnswerCorrect = currentQuizItem && selectedOption === currentQuizItem.correct_answer;
  const accuracyPct = items.length ? Math.round((correctCount / items.length) * 100) : 100;

  return (
    <div className="min-h-screen bg-slate-50 text-slate-800 pb-24">
      {/* TOP BAR */}
      <header className="sticky top-0 z-30 bg-white border-b border-slate-200 px-4 py-3">
        <div className="max-w-4xl mx-auto flex items-center justify-between gap-3">
          <Link
            href="/"
            className="inline-flex items-center gap-1.5 text-sm font-bold text-slate-600 hover:text-slate-900"
          >
            <ArrowLeft className="w-4 h-4" /> Peta Belajar
          </Link>

          <div className="flex items-center gap-2">
            {mode === 'study' && items.length > 0 && (
              <button
                type="button"
                onClick={() => startQuiz(items)}
                className="inline-flex items-center gap-1.5 px-4 py-2 rounded-xl bg-emerald-500 hover:bg-emerald-600 text-white text-xs sm:text-sm font-extrabold cursor-pointer transition"
              >
                <Play className="w-4 h-4" /> Mulai Kuis (+{lesson.xp_reward} XP)
              </button>
            )}
            {mode === 'quiz' && (
              <button
                type="button"
                onClick={() => setMode('study')}
                className="px-3 py-1.5 rounded-xl bg-slate-100 hover:bg-slate-200 text-slate-700 text-xs font-bold cursor-pointer"
              >
                Kembali ke Materi
              </button>
            )}
          </div>
        </div>
      </header>

      <main className="max-w-4xl mx-auto px-4 mt-6 space-y-6">
        {/* HERO BANNER LESSON */}
        <div
          style={{ backgroundColor: themeColor }}
          className="rounded-3xl p-6 text-white shadow-xs"
        >
          <div className="flex flex-wrap items-center gap-2 text-xs font-bold uppercase opacity-90 mb-1.5">
            <span className="bg-white/20 px-2.5 py-0.5 rounded-full">
              {stageCode === '0' ? 'Tahap 0 · Kana' : `JLPT ${stageCode} · ${lesson.lesson_type}`}
            </span>
            {lesson.units?.title && <span>{lesson.units.title}</span>}
          </div>
          <h1 className="text-2xl sm:text-3xl font-extrabold">{lesson.title}</h1>
          {guide?.summary ? (
            <p className="text-sm sm:text-base opacity-95 mt-2 max-w-2xl">{guide.summary}</p>
          ) : (
            <p className="text-sm opacity-90 mt-1.5">
              Pelajari {items.length} materi di bawah ini beserta contoh kalimat dan video penjelasannya sebelum mengerjakan kuis.
            </p>
          )}
        </div>

        {/* MODE 1: BUKU PELAJARAN & VIDEO */}
        {mode === 'study' && (
          <>
            {/* NAVIGASI TAB */}
            <div className="flex flex-wrap gap-2">
              <button
                type="button"
                onClick={() => setActiveTab('materi')}
                className={`flex items-center gap-2 px-4 py-2 rounded-xl text-sm font-bold cursor-pointer transition ${
                  activeTab === 'materi'
                    ? 'bg-slate-900 text-white'
                    : 'bg-white border border-slate-200 text-slate-600 hover:bg-slate-100'
                }`}
              >
                <BookOpen className="w-4 h-4" /> Materi Buku
              </button>
              <button
                type="button"
                onClick={() => setActiveTab('daftar')}
                className={`flex items-center gap-2 px-4 py-2 rounded-xl text-sm font-bold cursor-pointer transition ${
                  activeTab === 'daftar'
                    ? 'bg-slate-900 text-white'
                    : 'bg-white border border-slate-200 text-slate-600 hover:bg-slate-100'
                }`}
              >
                <ListChecks className="w-4 h-4" /> Daftar Item ({items.length})
              </button>
              <button
                type="button"
                onClick={() => setActiveTab('video')}
                className={`flex items-center gap-2 px-4 py-2 rounded-xl text-sm font-bold cursor-pointer transition ${
                  activeTab === 'video'
                    ? 'bg-red-600 text-white'
                    : 'bg-white border border-slate-200 text-slate-600 hover:bg-slate-100'
                }`}
              >
                <Video className="w-4 h-4" /> Video Penjelasan
              </button>
            </div>

            {activeTab === 'materi' && (
              <div className="space-y-6">
                {/* KONTEN BUKU PELAJARAN (MARKDOWN) */}
                {guide?.content_md ? (
                  <article className="bg-white rounded-3xl border border-slate-200 p-6 sm:p-8 space-y-4 leading-relaxed">
                    <ReactMarkdown
                      remarkPlugins={[remarkGfm]}
                      components={{
                        h2: ({ children }) => (
                          <h2 className="text-xl font-extrabold text-slate-900 pt-3 pb-1 border-b border-slate-100">
                            {children}
                          </h2>
                        ),
                        h3: ({ children }) => (
                          <h3 className="text-base font-extrabold text-slate-800 pt-2">
                            {children}
                          </h3>
                        ),
                        p: ({ children }) => (
                          <p className="text-sm sm:text-base text-slate-700">{children}</p>
                        ),
                        ul: ({ children }) => (
                          <ul className="list-disc pl-5 space-y-1.5 text-sm sm:text-base text-slate-700">
                            {children}
                          </ul>
                        ),
                        ol: ({ children }) => (
                          <ol className="list-decimal pl-5 space-y-1.5 text-sm sm:text-base text-slate-700">
                            {children}
                          </ol>
                        ),
                        blockquote: ({ children }) => (
                          <blockquote className="border-l-4 border-emerald-400 bg-emerald-50/60 px-4 py-2.5 rounded-r-xl text-sm text-slate-700">
                            {children}
                          </blockquote>
                        ),
                        table: ({ children }) => (
                          <div className="overflow-x-auto my-3">
                            <table className="w-full text-sm border-collapse border border-slate-200 rounded-xl overflow-hidden">
                              {children}
                            </table>
                          </div>
                        ),
                        th: ({ children }) => (
                          <th className="bg-slate-100 text-left px-3 py-2 font-bold text-slate-700 border border-slate-200">
                            {children}
                          </th>
                        ),
                        td: ({ children }) => (
                          <td className="px-3 py-2 text-slate-700 border border-slate-200">
                            {children}
                          </td>
                        ),
                        code: ({ children }) => (
                          <code className="bg-slate-100 text-emerald-700 font-bold px-1.5 py-0.5 rounded text-xs sm:text-sm">
                            {children}
                          </code>
                        ),
                      }}
                    >
                      {guide.content_md}
                    </ReactMarkdown>
                  </article>
                ) : (
                  <div className="bg-white rounded-3xl border border-slate-200 p-6 space-y-4">
                    <div className="flex items-center justify-between">
                      <h2 className="text-lg font-extrabold text-slate-900">
                        Ringkasan Materi Pelajaran
                      </h2>
                      <span className="text-xs font-bold text-slate-400">
                        {items.length} item belajar
                      </span>
                    </div>
                    <p className="text-sm text-slate-600">
                      Baca dan dengarkan setiap item di bawah ini terlebih dahulu sebelum memulai kuis. Kamu juga bisa membuka tab <strong>Video Penjelasan</strong> untuk menonton pembahasan di YouTube.
                    </p>
                    <div className="grid sm:grid-cols-2 gap-3">
                      {items.map((item) => (
                        <div
                          key={item.id}
                          className="rounded-2xl border border-slate-200 p-4 space-y-2 hover:border-emerald-300 transition"
                        >
                          <div className="flex items-start justify-between gap-2">
                            <div>
                              <div className="text-2xl font-extrabold text-slate-900">{item.term}</div>
                              {item.reading && item.reading !== item.term && (
                                <div className="text-xs font-bold text-emerald-600">{item.reading}</div>
                              )}
                            </div>
                            <button
                              type="button"
                              onClick={() => speakJapanese(item.term)}
                              className="p-2 rounded-full bg-emerald-50 text-emerald-700 hover:bg-emerald-100 cursor-pointer"
                              title="Putar suara"
                            >
                              <Volume2 className="w-4 h-4" />
                            </button>
                          </div>
                          <div className="text-sm font-bold text-slate-800">{item.meaning}</div>
                          {item.grammar_notes && (
                            <div className="text-xs text-slate-500 bg-slate-50 rounded-lg px-2.5 py-1.5">
                              {item.grammar_notes}
                            </div>
                          )}
                          {item.example_sentence && (
                            <div className="pt-2 border-t border-slate-100 text-xs space-y-0.5">
                              <div className="flex items-center justify-between gap-2">
                                <span className="font-bold text-slate-800">{item.example_sentence}</span>
                                <button
                                  type="button"
                                  onClick={() => speakJapanese(item.example_sentence || '')}
                                  className="text-emerald-600 hover:text-emerald-700 cursor-pointer shrink-0"
                                >
                                  <Volume2 className="w-3.5 h-3.5" />
                                </button>
                              </div>
                              {item.example_translation && (
                                <div className="text-slate-600">{item.example_translation}</div>
                              )}
                            </div>
                          )}
                        </div>
                      ))}
                    </div>
                  </div>
                )}

                {/* DIALOG MINI */}
                {guide?.mini_dialogue && guide.mini_dialogue.length > 0 && (
                  <MiniDialogue lines={guide.mini_dialogue} onSpeak={speakJapanese} />
                )}

                {/* TIPS & KESALAHAN UMUM */}
                {guide?.tips && (
                  <div className="bg-amber-50 border border-amber-200 rounded-2xl p-5 flex items-start gap-3">
                    <Lightbulb className="w-5 h-5 text-amber-600 shrink-0 mt-0.5" />
                    <div className="space-y-1">
                      <div className="font-extrabold text-sm text-amber-900">
                        Tips Penting &amp; Kesalahan Umum
                      </div>
                      <p className="text-sm text-amber-900/90 leading-relaxed">{guide.tips}</p>
                    </div>
                  </div>
                )}

                {/* CTA BAWAH */}
                <div className="bg-white rounded-3xl border border-slate-200 p-5 flex flex-wrap items-center justify-between gap-4">
                  <div>
                    <div className="font-extrabold text-slate-800">Sudah paham materinya?</div>
                    <div className="text-xs text-slate-500">
                      Uji pemahamanmu lewat {items.length} soal latihan dan kumpulkan +{lesson.xp_reward} XP.
                    </div>
                  </div>
                  <div className="flex flex-wrap gap-2">
                    <button
                      type="button"
                      onClick={() => setActiveTab('video')}
                      className="inline-flex items-center gap-1.5 px-4 py-2.5 rounded-xl bg-red-50 text-red-700 hover:bg-red-100 text-xs font-extrabold cursor-pointer"
                    >
                      <Video className="w-4 h-4" /> Tonton Video Dulu
                    </button>
                    <button
                      type="button"
                      onClick={() => startQuiz(items)}
                      className="inline-flex items-center gap-1.5 px-5 py-2.5 rounded-xl bg-emerald-500 hover:bg-emerald-600 text-white text-sm font-extrabold cursor-pointer"
                    >
                      <Play className="w-4 h-4" /> Lanjut ke Kuis
                    </button>
                  </div>
                </div>
              </div>
            )}

            {activeTab === 'daftar' && (
              <div className="bg-white rounded-3xl border border-slate-200 p-6 space-y-3">
                <h2 className="font-extrabold text-lg text-slate-900">
                  Daftar Lengkap ({items.length} Item)
                </h2>
                <div className="divide-y divide-slate-100">
                  {items.map((item, idx) => (
                    <div key={item.id} className="py-3.5 flex items-start justify-between gap-4">
                      <div className="space-y-1 min-w-0">
                        <div className="flex flex-wrap items-baseline gap-2">
                          <span className="text-xs font-bold text-slate-400">{idx + 1}.</span>
                          <span className="text-xl font-extrabold text-slate-900">{item.term}</span>
                          {item.reading && item.reading !== item.term && (
                            <span className="text-xs font-bold text-emerald-600">{item.reading}</span>
                          )}
                        </div>
                        <div className="text-sm font-semibold text-slate-800">{item.meaning}</div>
                        {item.grammar_notes && (
                          <div className="text-xs text-slate-500">{item.grammar_notes}</div>
                        )}
                        {item.example_sentence && (
                          <div className="text-xs text-slate-600 pt-1">
                            <span className="font-bold text-slate-800">{item.example_sentence}</span>
                            {item.example_translation ? ` — ${item.example_translation}` : ''}
                          </div>
                        )}
                      </div>
                      <button
                        type="button"
                        onClick={() => speakJapanese(item.term)}
                        className="shrink-0 p-2 rounded-full bg-slate-100 hover:bg-emerald-100 text-slate-600 hover:text-emerald-700 cursor-pointer"
                        title="Putar suara"
                      >
                        <Volume2 className="w-4 h-4" />
                      </button>
                    </div>
                  ))}
                </div>
              </div>
            )}

            {activeTab === 'video' && (
              <div className="bg-white rounded-3xl border border-slate-200 p-6">
                <YouTubeSection
                  lessonId={lesson.id}
                  lessonTitle={lesson.title}
                  lessonType={lesson.lesson_type}
                  stageCode={stageCode}
                  youtubeQuery={guide?.youtube_query}
                />
              </div>
            )}
          </>
        )}

        {/* MODE 2: KUIS INTERAKTIF */}
        {mode === 'quiz' && currentQuizItem && (
          <div className="bg-white rounded-3xl border border-slate-200 p-6 max-w-xl mx-auto space-y-5 shadow-xs">
            <div className="space-y-2">
              <div className="flex items-center justify-between text-xs font-bold text-slate-500">
                <span>Soal {quizIndex + 1} / {items.length}</span>
                <span>Benar: {correctCount}</span>
              </div>
              <div className="w-full bg-slate-100 h-2 rounded-full overflow-hidden">
                <div
                  className="bg-emerald-500 h-full transition-all"
                  style={{
                    width: `${Math.round(((quizIndex + (selectedOption ? 1 : 0)) / items.length) * 100)}%`,
                  }}
                />
              </div>
            </div>

            <div className="text-center space-y-2.5">
              <p className="text-sm font-semibold text-slate-500">
                {currentQuizItem.quiz_prompt || 'Pilih jawaban yang tepat:'}
              </p>
              <div className={`${getTermSizeClass(currentQuizItem.term)} font-extrabold text-slate-800 py-1 break-words`}>
                {currentQuizItem.term}
              </div>
              <button
                type="button"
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
                    type="button"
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
                <div
                  className={`rounded-2xl border p-4 space-y-2.5 text-sm ${
                    isAnswerCorrect
                      ? 'bg-emerald-50/70 border-emerald-200'
                      : 'bg-rose-50/70 border-rose-200'
                  }`}
                >
                  <div className="flex items-center justify-between gap-2">
                    <span className={`font-extrabold ${isAnswerCorrect ? 'text-emerald-700' : 'text-rose-700'}`}>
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
                  type="button"
                  onClick={handleNextQuestion}
                  disabled={submittingQuiz}
                  className="w-full py-3.5 rounded-2xl bg-emerald-500 hover:bg-emerald-600 text-white font-extrabold cursor-pointer transition"
                >
                  {submittingQuiz
                    ? 'Menyimpan XP & Streak...'
                    : quizIndex + 1 < items.length
                    ? 'Lanjut'
                    : `Selesai (+${lesson.xp_reward} XP)`}
                </button>
              </div>
            )}
          </div>
        )}

        {/* MODE 3: SELESAI KUIS */}
        {mode === 'done' && (
          <div className="bg-white rounded-3xl border border-slate-200 p-8 max-w-lg mx-auto text-center space-y-5">
            <div className="w-16 h-16 rounded-full bg-emerald-100 text-emerald-600 flex items-center justify-center mx-auto">
              <CheckCircle2 className="w-9 h-9" />
            </div>
            <div className="space-y-1">
              <h2 className="text-2xl font-extrabold text-slate-900">Lesson Selesai!</h2>
              <p className="text-sm text-slate-500">
                Akurasi {accuracyPct}% ({correctCount}/{items.length} benar) · +{lesson.xp_reward} XP tersimpan &amp; kartu SRS ditambahkan.
              </p>
            </div>
            <div className="flex flex-wrap justify-center gap-3 pt-2">
              <button
                type="button"
                onClick={() => startQuiz(items)}
                className="inline-flex items-center gap-1.5 px-4 py-2.5 rounded-xl bg-slate-100 hover:bg-slate-200 text-slate-700 text-sm font-bold cursor-pointer"
              >
                <RotateCcw className="w-4 h-4" /> Ulangi Kuis
              </button>
              <button
                type="button"
                onClick={() => router.push('/')}
                className="inline-flex items-center gap-1.5 px-5 py-2.5 rounded-xl bg-emerald-500 hover:bg-emerald-600 text-white text-sm font-extrabold cursor-pointer"
              >
                <Sparkles className="w-4 h-4" /> Kembali ke Peta Belajar
              </button>
            </div>
          </div>
        )}
      </main>
    </div>
  );
}

export default function LessonTextbookPage() {
  return (
    <Suspense
      fallback={
        <div className="min-h-screen bg-slate-50 flex items-center justify-center text-slate-600 font-semibold">
          Membuka halaman buku pelajaran...
        </div>
      }
    >
      <LessonTextbookContent />
    </Suspense>
  );
}
