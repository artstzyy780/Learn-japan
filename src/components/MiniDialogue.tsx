'use client';

import { Volume2, MessageSquare } from 'lucide-react';

export interface DialogueLine {
  speaker: string;
  jp: string;
  reading?: string;
  id: string;
}

interface MiniDialogueProps {
  lines: DialogueLine[];
  onSpeak: (text: string) => void;
}

export function MiniDialogue({ lines, onSpeak }: MiniDialogueProps) {
  if (!lines || lines.length === 0) return null;

  return (
    <div className="bg-slate-50 rounded-2xl border border-slate-200 p-4 sm:p-5 space-y-3">
      <div className="flex items-center gap-2 text-slate-800 font-extrabold text-sm">
        <MessageSquare className="w-4 h-4 text-emerald-600" />
        <span>Dialog Mini (Contoh Percakapan)</span>
      </div>

      <div className="space-y-2.5">
        {lines.map((line, idx) => {
          const isAlt = idx % 2 === 1;
          return (
            <div
              key={idx}
              className={`rounded-2xl p-3.5 border ${
                isAlt
                  ? 'bg-emerald-50/70 border-emerald-200 ml-0 sm:ml-6'
                  : 'bg-white border-slate-200 mr-0 sm:mr-6'
              }`}
            >
              <div className="flex items-start justify-between gap-2">
                <div className="space-y-0.5">
                  <div className="text-[11px] font-extrabold uppercase tracking-wide text-slate-400">
                    {line.speaker}
                  </div>
                  <div className="font-bold text-slate-900 text-base">{line.jp}</div>
                  {line.reading && (
                    <div className="text-xs text-slate-500">{line.reading}</div>
                  )}
                  <div className="text-xs sm:text-sm text-slate-700 pt-1">{line.id}</div>
                </div>
                <button
                  type="button"
                  onClick={() => onSpeak(line.jp)}
                  className="shrink-0 p-2 rounded-full bg-white border border-slate-200 text-emerald-700 hover:bg-emerald-50 cursor-pointer"
                  title="Dengarkan kalimat"
                >
                  <Volume2 className="w-4 h-4" />
                </button>
              </div>
            </div>
          );
        })}
      </div>
    </div>
  );
}
