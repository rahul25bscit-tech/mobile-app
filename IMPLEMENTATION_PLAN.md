# Civpath Implementation Plan

## Goal

Civpath is an offline-first Material 3 Flutter guide that helps citizens learn a citizen service learning path. It organizes accurate topic explanations, requirements, examples, and next steps so users can understand the path, check their knowledge, and consult a concise reference without needing a network connection.

## Screens and navigation

- **Home** — Resume the learning path, show progress, and surface the next recommended topic.
- **Learning path** — Browse ordered topics, completion states, and prerequisites.
- **Topic detail** — Read an explanation, requirements, examples, and actionable next steps.
- **Knowledge check** — Answer short multiple-choice questions and review explanations.
- **Reference** — Search and browse saved concise facts, requirements, and terminology.
- **Progress** — Review completed topics, quiz results, and learning streak or activity summary.
- **Settings** — Select light, dark, or system appearance and manage local learning data.

Bottom navigation items: **Home**, **Learn**, **Reference**, and **Progress**. Topic detail, knowledge checks, and Settings are pushed routes opened from those destinations.

## Data models and local persistence

Use immutable Dart model classes with JSON serialization. Keep content and user progress separate so bundled guide updates do not overwrite learning state.

- `LearningPath`: stable ID, title, summary, ordered topic IDs, and content version.
- `Topic`: stable ID, path ID, title, summary, body sections, requirements, examples, next steps, prerequisite IDs, and sort order.
- `QuizQuestion`: stable ID, topic ID, prompt, answer choices, correct choice ID, and explanation.
- `ReferenceEntry`: stable ID, category, title, concise content, search terms, and related topic IDs.
- `UserProgress`: completed topic IDs, last-opened topic ID, and per-topic best/latest quiz results.
- `QuizAttempt`: stable ID, topic ID, selected answers, score, and completion timestamp.
- `AppPreferences`: theme mode and any user-controlled content display preferences.

Bundle the initial learning content as versioned JSON assets for immediate offline access. Persist preferences, completion state, and quiz attempts locally using a small repository layer backed by `shared_preferences` for simple settings and progress. Keep repositories behind interfaces so a structured local database can replace preferences if content size or query needs grow. Do not require sign-in or a network connection for core flows. Validate bundled JSON at load time and provide a clear empty/error state if content cannot be read.

## Theme

Use Flutter `ThemeData(useMaterial3: true)` with a `ColorScheme` generated from a Civpath seed color. Keep colors semantic and define equivalent light and dark schemes rather than scattering literal colors through widgets.

| Token | Light | Dark | Use |
|---|---|---|---|
| `primary` | Deep civic blue | Light civic blue | Main actions, active navigation, progress |
| `onPrimary` | White | Deep navy | Content on primary surfaces |
| `secondary` | Teal | Soft teal | Supporting actions and learning accents |
| `surface` | Warm near-white | Deep charcoal | Main page and cards |
| `onSurface` | Deep slate | Near-white | Primary text and icons |
| `surfaceContainerHighest` | Pale blue-gray | Elevated slate | Card and grouped content backgrounds |
| `error` | Accessible red | Accessible light red | Validation and error states |

Use Material 3 typography, 4/8-pixel spacing steps, rounded cards and controls, and visible focus/pressed/disabled states. Check text and control contrast in both schemes. Default to system theme; Settings can override it with light or dark.

## Proposed `Source-Code/lib/` structure

```text
lib/
  main.dart                     # App entry and dependency setup
  app/
    civpath_app.dart            # MaterialApp, routes, theme mode
    navigation/
      app_shell.dart            # Bottom navigation scaffold
      app_routes.dart           # Named route definitions
  core/
    errors/                     # User-facing load and persistence failures
    storage/                    # Storage adapters and initialization
    theme/
      app_theme.dart            # Light/dark ThemeData and ColorSchemes
      app_tokens.dart           # Semantic spacing and shared visual tokens
    widgets/                    # Reusable buttons, cards, empty states
  data/
    content/                    # Bundled JSON loading and decoding
    local/                      # Preferences/progress storage implementation
    repositories/               # Repository implementations
  domain/
    models/                     # LearningPath, Topic, Quiz, Reference, Progress
    repositories/               # Repository contracts
  features/
    home/                       # Home screen and view models
    learning_path/              # Topic list and topic detail
    knowledge_check/            # Quiz flow and results
    reference/                  # Searchable quick reference
    progress/                   # Learning progress summary
    settings/                   # Theme and local data controls
assets/
  content/                      # Versioned offline JSON content
```

## Milestones

Each milestone is a reviewable, runnable increment. Capture one real Chrome screenshot after each working milestone and reference it from its checkpoint changelog entry.

| Milestone | Deliverable | Screenshot |
|---|---|---|
| M1 | Flutter app shell, Material 3 light/dark theme, system theme default, and four-item bottom navigation with placeholder destinations | `assets/screenshots/01-app-shell.png` |
| M2 | Bundled learning path and topic list, with domain models and offline JSON loading | `assets/screenshots/02-learning-path.png` |
| M3 | Topic detail with requirements, examples, prerequisites, and next-step guidance | `assets/screenshots/03-topic-detail.png` |
| M4 | Local progress and preferences persistence; Home resume/next-topic summary and Settings theme control | `assets/screenshots/04-home-progress.png` |
| M5 | Knowledge check flow, explanations, and persisted quiz outcomes | `assets/screenshots/05-knowledge-check.png` |
| M6 | Searchable Reference, polished loading/empty/error states, accessibility pass, and integrated end-to-end navigation | `assets/screenshots/06-reference.png` |

## Verification

Run from `Source-Code/` at every milestone and resolve failures before capturing its screenshot:

1. `flutter analyze` — no analyzer errors; address warnings introduced by the milestone.
2. `flutter test` — unit/widget tests pass. Add focused tests for new model decoding, repository behavior, navigation, persistence, and user flows as they arrive.
3. Run `flutter run -d chrome --web-port=8080` and manually confirm the milestone’s visible flow, offline launch, and both light and dark appearance where applicable.
4. Capture the mapped screenshot from the actual running app. If capture fails, record `screenshot not captured`; do not substitute an older image.

## Risks and open questions

- **Content accuracy and jurisdiction:** Service requirements can vary by location and change over time. Confirm the target jurisdiction and authoritative content owner before treating bundled information as current guidance; display source and review-date metadata with content.
- **Content scope:** The initial path topics, audience, and expected depth are not specified. M2 should start with a small, clearly labeled sample until the content set is confirmed.
- **Persistence growth:** Preferences storage is suitable for a small progress record but can become awkward for extensive content or analytics. Move to a local database if filtering, migrations, or volume require it.
- **Offline content updates:** Bundled JSON is dependable offline but only changes with an app release. A future update mechanism would need versioning and safe fallback behavior and is outside this initial plan.
- **Accessibility and localization:** Verify contrast, scalable text, screen-reader labels, and touch targets. Confirm required languages and whether right-to-left layouts are in scope.
- **Quiz design:** Decide whether attempts can be repeated and whether scores affect completion. Initial implementation should keep explanations available and store results locally.
- **Platform coverage:** Android and Web are the stated scaffold targets; confirm whether iOS or desktop support is needed before platform-specific work.
