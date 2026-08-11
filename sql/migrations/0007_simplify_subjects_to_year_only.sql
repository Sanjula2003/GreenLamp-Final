-- ============================================================================
-- GreenLamp.LK LMS — Migration 0007: Simplify subjects to Year only
-- ============================================================================
-- Drops semester in (1,2) — plan revised to just Year 1-4, no semester and
-- no specialization.
-- Safe to run whether or not you already applied the previous
-- year+semester+specialization version of 0002_tables.sql — every step is
-- defensive (IF EXISTS).
-- ============================================================================

alter table public.subjects drop column if exists semester;
alter table public.subjects drop column if exists specialization;

alter table public.subjects drop constraint if exists subjects_year_check;
alter table public.subjects add constraint subjects_year_check check (year between 1 and 4);
