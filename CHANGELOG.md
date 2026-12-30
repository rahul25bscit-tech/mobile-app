# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [88deb12] - 2026-12-30 20:32:21 IST

- **Progression**: `177cd8c` --> `f6f6015` --> `88deb12`
- **Old Commit Hash**: `177cd8c` (changelog commit: `f6f6015`)
- **New Commit Hash**: `88deb12`
- **Timestamp (IST)**: `2026-12-30 20:32:21 IST`
- **Commit Message**: `commit`

### Progression Summary
Displayed all bundled citizen service learning tracks in a responsive, filterable Paths screen.
Added difficulty, duration, module-count, and locally saved completion indicators to each track card.
Added category-filter and mobile/wide grid tests, with track actions saving a resume point.

### Keylogger Report
The newest local log includes Git activity but no Civpath or Source-Code references.
The logged activity was compared with this Paths screen and test change.
Keylogger logs and executable files remain outside the feature commit.

---

## [177cd8c] - 2026-12-30 20:15:44 IST

- **Progression**: `625761c` --> `479c926` --> `177cd8c`
- **Old Commit Hash**: `625761c` (changelog commit: `479c926`)
- **New Commit Hash**: `177cd8c`
- **Timestamp (IST)**: `2026-12-30 20:15:44 IST`
- **Commit Message**: `feat(dashboard): add dashboard views and routing`

### Progression Summary
Built a Learn dashboard with welcome, overall completion, resume, recommendation, and popular topic sections.
Connected dashboard state to the bundled offline guide and locally persisted topic and activity progress.
Added first-run, saved-progress, empty-content, and topic-resume widget coverage.

### Keylogger Report
The newest local log includes Git activity but no Civpath or Source-Code references.
The logged activity was compared with this dashboard and routing change.
Keylogger logs and executable files remain outside the feature commit.

---

## [625761c] - 2026-12-30 19:47:37 IST

- **Progression**: `b7814c7` --> `4483849` --> `625761c`
- **Old Commit Hash**: `b7814c7` (changelog commit: `4483849`)
- **New Commit Hash**: `625761c`
- **Timestamp (IST)**: `2026-12-30 19:47:37 IST`
- **Commit Message**: `commit`

### Progression Summary
Added adaptive Learn, Paths, Quiz, and Reference navigation with a bottom bar and wide-layout rail.
Added a top-bar theme toggle plus animated tab and route transitions.
Added navigation interaction tests, web viewport metadata, and the 02 home navigation screenshot.

### Keylogger Report
The newest local log includes Git activity but no Civpath or Source-Code references.
The logged activity was compared with this navigation and screenshot change.
Keylogger logs and executable files remain outside the feature commit.

---

## [b7814c7] - 2026-12-30 18:34:29 IST

- **Progression**: `3530c2c` --> `3c5c82e` --> `b7814c7`
- **Old Commit Hash**: `3530c2c` (changelog commit: `3c5c82e`)
- **New Commit Hash**: `b7814c7`
- **Timestamp (IST)**: `2026-12-30 18:34:29 IST`
- **Commit Message**: `feat(persistence): add Civpath persistence layer and tests`

### Progression Summary
Added durable local storage for progress, checklist, bookmarks, quiz scores, activity, and theme preference.
Expanded immutable progress and quiz models with legacy-data handling, streak calculation, and reset behavior.
Added mocked storage edge-case tests and a Civpath widget smoke test.

### Keylogger Report
The newest local log includes Git activity but no Civpath or Source-Code references.
The logged activity was compared with this persistence and test change.
Keylogger logs and executable files remain outside the feature commit.

---

## [9487012] - 2026-12-29 14:57:31 IST

- **Progression**: `d08a295` --> `900b734` --> `9487012`
- **Old Commit Hash**: `d08a295`
- **New Commit Hash**: `9487012`
- **Timestamp (IST)**: `2026-12-29 14:57:31 IST`
- **Commit Message**: `feat: scaffold Civpath app structure`

### Progression Summary
Replaced the Flutter counter starter with the Civpath app shell and four-item navigation.
Added theme tokens, domain models, repository contracts, storage adapter, controllers, screens, and shared widgets.
Verified the skeleton with `flutter analyze`; the analyzer reported no issues.

### Keylogger Report
The newest keylogger log file is present but its keystroke contents were not inspected.
The primary commit contains only Source-Code/lib files; keylogger files were not staged.
The keylogger executable and log files remain untracked in the working tree.

---

## [3530c2c] - 2026-12-30 18:11:56 IST

- **Progression**: `f3dea83` --> `15217f0` --> `3530c2c`
- **Old Commit Hash**: `f3dea83`
- **New Commit Hash**: `3530c2c`
- **Timestamp (IST)**: `2026-12-30 18:11:56 IST`
- **Commit Message**: `feat(content): add citizen service catalog and models`

### Progression Summary
Added immutable JSON models for learning paths, modules, requirements, examples, next steps, quizzes, and reference cards.
Seeded a versioned offline catalog with four jurisdiction-neutral learning tracks, eight modules, quizzes, and references.
Added model serialization, collection immutability, and bundled-catalog tests; `flutter analyze` reports no issues.

### Keylogger Report
Keylogger runtime files are present locally; log contents were not inspected.
The primary commit contains only Civpath content, models, repository/controller wiring, and tests.
No keylogger executable or log files were included in this commit.

---

## [f3dea83] - 2026-12-29 15:46:45 IST

- **Progression**: `9487012` --> `5bf6a06` --> `f3dea83`
- **Old Commit Hash**: `9487012`
- **New Commit Hash**: `f3dea83`
- **Timestamp (IST)**: `2026-12-29 15:46:45 IST`
- **Commit Message**: `feat(theme): add persisted light and dark themes`

### Progression Summary
Added civic-inspired Material 3 light and dark color schemes, typography hierarchy, spacing tokens, and component styles.
Connected the Settings theme selector to SharedPreferencesAsync so the choice persists across launches.
`flutter analyze` reports no issues. screenshot not captured.

### Keylogger Report
The latest keylogger log is present locally; its keystroke contents were not inspected.
The theme commit excludes the keylogger executable and log files.
All keylogger runtime files remain untracked in the working tree.

---

## [d08a295] - 2026-12-29 14:35:08 IST

- **Progression**: `2927ef4` --> `140d217` --> `d08a295`
- **Old Commit Hash**: `2927ef4`
- **New Commit Hash**: `d08a295`
- **Timestamp (IST)**: `2026-12-29 14:35:08 IST`
- **Commit Message**: `chore: add generated Flutter web and test files`

### Progression Summary
Generated the Civpath Flutter starter project for Android and Web under Source-Code/.
Added the starter app, widget test, platform configuration, and dependency manifests.
Verified `flutter analyze` reports no issues and `flutter test` passes.

### Keylogger Report
The newest keylogger log file is present but its keystroke contents were not inspected.
The scaffold commit contains only generated Source-Code files; keylogger files were not staged.
The keylogger executable and log files remain untracked in the working tree.

---

## [2927ef4] - 2026-12-29 14:17:31 IST

- **Progression**: `3c6d219` --> `2927ef4`
- **Old Commit Hash**: `3c6d219`
- **New Commit Hash**: `2927ef4`
- **Timestamp (IST)**: `2026-12-29 14:17:31 IST`
- **Commit Message**: `docs: add Civpath implementation plan`

### Progression Summary
Added the Civpath goal, screens, and bottom navigation to the implementation plan.
Outlined the offline data models, persistence approach, Material 3 theme, and proposed lib/ structure.
Mapped six runnable milestones to screenshot targets and listed verification steps and project risks.

### Keylogger Report
The newest keylogger log file is present but its keystroke contents were not inspected.
The primary commit contains only IMPLEMENTATION_PLAN.md; no keylogger files were staged or committed.
The keylogger executable and log files remain untracked in the working tree.

---

## [3c6d219] - 2026-12-29 12:23:52 IST

- **Progression**: `None (Initial Commit)` --> `3c6d219`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `3c6d219`
- **Timestamp (IST)**: `2026-12-29 12:23:52 IST`
- **Commit Message**: `chore(template): add baseline template files and root opencode config`

### Progression Summary
Copied template folders (Source-Code, apk, assets, setup) and root docs into the repository root.
Added root opencode.json to wire the nested commit skill, setup/AGENTS.md, and /commit command.
Left the original Common-Template folder untracked and excluded from this baseline commit.

### Keylogger Report
setup/keylogger/Windows/logs/ contains only .gitkeep; no keylogger log recorded for this session.
klog_main.cpp is source only and MSVC (cl.exe) is not installed on this machine.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
