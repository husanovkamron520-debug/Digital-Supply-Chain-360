-- Automatic AI grading for student operational decisions.
-- AI scores are stored as the current decision score so individual and team
-- scorecards update immediately. Teachers can still override the score later.
alter table public.competition_decisions
  add column if not exists ai_grade jsonb,
  add column if not exists ai_graded_at timestamptz,
  add column if not exists ai_grading_started_at timestamptz,
  add column if not exists ai_model text;

create index if not exists competition_decisions_ai_pending_idx
  on public.competition_decisions(competition_id, created_at desc)
  where ai_graded_at is null;
