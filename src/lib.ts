import { createClient } from '@supabase/supabase-js';

const url = import.meta.env.VITE_SUPABASE_URL as string | undefined;
const key = import.meta.env.VITE_SUPABASE_PUBLISHABLE_KEY as string | undefined;
export const configReady = Boolean(url && key && !url.includes('YOUR_PROJECT'));
export const supabase = configReady ? createClient(url!, key!) : null;

export type Skill = 'Listening' | 'Reading' | 'Speaking';
export type PracticeRecord = {
  id: string; user_id: string; skill: Skill; practiced_on: string;
  band: number; correct_count: number | null; total_count: number | null; notes: string;
  created_at: string;
};
export type WritingRecord = {
  id: string; user_id: string; task: 'Task 1' | 'Task 2'; title: string;
  question_type: string; practiced_on: string; band: number; feedback: string; created_at: string;
};
export const task1Types = ['Bar chart','Line graph','Pie chart','Table','Diagram','Map','Mixed'];
export const task2Types = ['Agree or Disagree','Positive or Negative','Advantages outweigh Disadvantages','Discuss Both Views','Problem / Cause & Solution','Two-part Questions'];
export function overallBand(scores: (number | null)[]) {
  if (scores.some((v) => v === null)) return null;
  const avg = scores.reduce<number>((a, b) => a + (b ?? 0), 0) / 4;
  return Math.round(avg * 2) / 2;
}
