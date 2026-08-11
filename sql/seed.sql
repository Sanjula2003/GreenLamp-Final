-- ============================================================================
-- GreenLamp.LK LMS — Seed Data
-- ============================================================================
-- Run this ONCE after the migrations, and after your teacher account has
-- signed up normally through the app's signup page (so a matching row
-- already exists in auth.users / public.profiles).
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 1. Starter subject catalog — a starting point, not a limit. Add, edit, or
--    remove subjects anytime from Teacher → Subjects; nothing here is fixed.
-- ----------------------------------------------------------------------------
insert into public.subjects (name, slug, year, description, display_order)
values
  ('Programming Fundamentals', 'y1-programming-fundamentals', 1, 'First-year introduction to programming.', 1),
  ('Mathematics I', 'y1-mathematics-1', 1, 'First-year foundation mathematics.', 2),
  ('Data Structures', 'y2-data-structures', 2, 'Second-year core data structures.', 3),
  ('Database Management Systems', 'y2-dbms', 2, 'Second-year introduction to DBMS.', 4)
on conflict (slug) do nothing;

-- ----------------------------------------------------------------------------
-- 2. Default site settings — edit values to match the real teacher/business
--    details before going live.
-- ----------------------------------------------------------------------------
insert into public.settings (key, value)
values
  ('whatsapp_number', '"+94700000000"'),
  ('bank_details', '{"bank": "Sample Bank", "account_name": "GreenLamp.LK", "account_number": "0000000000", "branch": "Colombo"}'),
  ('value_proposition', '"A structured curriculum built around your academic year, with instructors who answer your questions and track your progress."'),
  ('site_contact_email', '"hello@greenlamp.lk"')
on conflict (key) do nothing;

-- ----------------------------------------------------------------------------
-- 3. Promote the teacher account.
-- ----------------------------------------------------------------------------
-- Every new signup defaults to role = 'student'. To designate the single
-- teacher account, sign up normally through the app with the teacher's real
-- email, then run:
--
--   update public.profiles set role = 'teacher' where email = 'teacher@greenlamp.lk';
--
-- The enforce_single_teacher() trigger (migration 0004) will reject this
-- statement if a teacher account already exists, so it is safe to run only
-- once. This step is intentionally NOT automated here since it depends on
-- an auth.users row that only exists after real signup.
