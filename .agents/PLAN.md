# LingoFlash — Phased Implementation Plan

---

## Phase 1: Foundation & Design System
**Goal:** Establish project structure, theming, and navigation shell.

- Set up Flutter project with folder structure (`features/`, `core/`, `shared/`)
- Implement "Lumina Learning" design system: colors (`#3b82f6` primary), Plus Jakarta Sans typography, 8px corner radius tokens
- Build bottom navigation shell with 4 tabs: Study, Library, Progress, Profile
- Set up local storage (Hive or Isar) and data models: `Deck`, `Card`, `UserProgress`

**Deliverable:** App launches with themed shell, navigable tabs, empty states.

---

## Phase 2: Core Study Engine (SRS)
**Goal:** The main learning loop works end-to-end.

- Implement SM-2 spaced repetition algorithm
- Build "Study Session" screen: flashcard flip animation, Easy/Good/Hard buttons
- Session completion summary (cards reviewed, correct rate)
- Persist SRS state (next review date, interval, ease factor) to local storage

**Deliverable:** User can study a hardcoded deck with SRS scheduling that persists across restarts.

---

## Phase 3: Content Library
**Goal:** Users can browse, select, and create decks.

- Library screen: pre-curated decks (Travel, Business, Culinary) with category color accents
- Deck detail screen: mastery percentage, card count, "Start Study" CTA
- Search/filter across decks
- "Create Your Own" deck flow: add/edit/delete cards

**Deliverable:** Full deck management with curated seed data.

---

## Phase 4: Gamification & Progress
**Goal:** Habit-forming mechanics to drive retention.

- Daily streak counter with persistence and reset logic
- Daily goal tracking (e.g., 20 cards/day) with progress ring
- "Vocabulary Velocity" chart (words mastered per week/month) — use `fl_chart`
- Badge system: define unlock conditions (7-day streak, 100 words mastered, etc.)
- Level progression tied to total mastered cards

**Deliverable:** Profile/Progress screens fully populated; streaks and badges functional.

---

## Phase 5: Cloud Sync & Notifications
**Goal:** Cross-device continuity and re-engagement.

- Firebase Auth (email/Google sign-in)
- Firestore sync: upload/download progress, decks, SRS state
- Conflict resolution strategy (last-write-wins or server-authoritative)
- Local push notifications via `flutter_local_notifications`: daily streak reminder at user-configured time

**Deliverable:** User data survives device switches; daily reminders fire reliably.

---

## Phase 6: Polish & PWA
**Goal:** Production-ready quality and web/PWA support.

- Responsive layout adjustments for web/tablet
- PWA manifest + service worker for offline web support
- Onboarding flow (language selection, daily goal setting)
- Performance audit: reduce rebuild scope, lazy-load deck lists
- App icon, splash screen, store assets

**Deliverable:** Shippable build for mobile + PWA deployment.

---

## Dependency Summary

| Phase | Key Packages |
|-------|-------------|
| 1 | `go_router`, `google_fonts`, `hive_flutter` |
| 2 | Custom SRS logic, `hive` persistence |
| 3 | `hive`, search filtering |
| 4 | `fl_chart` |
| 5 | `firebase_auth`, `cloud_firestore`, `flutter_local_notifications` |
| 6 | PWA config, `flutter_native_splash` |
| 7 | `riverpod` |