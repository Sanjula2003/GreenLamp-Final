# Changelog

All notable changes to GreenLamp.LK are documented here.
This project follows [Keep a Changelog](https://keepachangelog.com/) style.

## [2.0.0] — Pivot from PassUp.LK to GreenLamp.LK

### Changed
- Rebranded from PassUp.LK (GCE O/L & A/L exam prep) to GreenLamp.LK, a
  learning platform for NSBM university students.
- Replaced the O/L/A/L exam-level subject model with an open catalog
  organized by academic year (1st through 4th year) only.
- Replaced the 100% cashback guarantee value proposition with a
  structured-curriculum / mentor-support framing throughout the landing
  page, about page, FAQ, terms, and teacher settings (the editable text
  moved from the `cashback_policy` setting key to `value_proposition`).
- Public course catalog and student course browser now filter by academic
  year instead of exam level.
- Teacher → Subjects rebuilt for the new year field, subjects grouped by
  year instead of level.

## [1.0.0] — Initial Release

### Added
- Public site: landing page, about, courses catalog, course detail/enroll
  page, FAQ, contact, privacy policy, terms of service.
- Authentication: signup with email verification, login, forgot/reset
  password, all via Supabase Auth.
- Student app: dashboard, my courses, protected course player with
  YouTube embeds + PDF notes + progress tracking, profile, settings,
  payment instructions.
- Teacher app: dashboard, subjects, courses (create/edit/publish/delete),
  topic & lesson management within a course, enrollment approval queue,
  student management (search/suspend/reactivate/delete), analytics
  (student counts, popular courses, monthly registrations, revenue).
- Complete Supabase schema: 9 tables, indexes, triggers enforcing the
  single-teacher rule and safe enrollment/role transitions, and Row Level
  Security policies on every table.
- Full documentation set: README, INSTALL, SETUP, SUPABASE_SETUP,
  NETLIFY_DEPLOY, DATABASE, SECURITY.
- Netlify deployment config with security headers and build-time
  credential injection.

### Design
- Yellow / black / white brand theme, mobile-first responsive layout
  (320px–1440px), desktop sidebar + mobile bottom navigation for the app
  areas, accessible focus states, skeleton loading states, toast
  notifications, empty/error states throughout.
