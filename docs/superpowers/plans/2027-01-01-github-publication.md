# PACMAN-NEON-ARCADE GitHub Publication Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Publish the complete existing game as a polished public GitHub repository with accurate downloads, installation guides and an MIT source license, without GitHub Pages.

**Architecture:** Keep the shared dependency-free HTML game and native wrappers unchanged. Add a GitHub-focused root README, local visual assets, legal notices and repository validation. Publish source on `main`, then attach a separately packaged and verified macOS arm64 ZIP to tag `v1.0.0`.

**Tech Stack:** Markdown, SVG, existing Canvas/Swift/Electron/Android/iOS sources, Python 3 standard-library tests, Git, GitHub CLI.

**Spec:** `docs/superpowers/specs/2027-01-01-github-publication-design.md`

## Global Constraints

- Repository is exactly `https://github.com/ozrite/PACMAN-NEON-ARCADE`; public visibility; default branch `main`.
- No GitHub Pages, hosted demo or external browser.
- Credits remain **Built by Asad Rashid**.
- MIT covers original repository source only; Pac-Man third-party IP is expressly excluded in `NOTICE.md`.
- Only macOS arm64 gets a prebuilt v1.0.0 asset. Other platforms get source-build instructions, not claims of untested binaries.
- No user secrets or personal email in tracked files or Git history. Git author is `Asad Rashid <985842+ozrite@users.noreply.github.com>`.
- Do not delete local app/build outputs; exclude them using `.gitignore`.
- Close every browser tab/server started for documentation and remove child processes at completion.

## Review Focus

- **Wrong binary architecture:** the release must be arm64 and openable after ZIP extraction; Task 3 checks `lipo` and signature.
- **Misleading unsigned-app instructions:** README/release must disclose ad-hoc signing and no notarization; Task 1 checks required language.
- **Broken README links/assets:** every relative link must resolve on a case-sensitive basis; Task 1 tests this.
- **Accidental binaries/private data in source:** Task 3 checks tracked files, ignore rules and secrets before pushing.
- **Overwriting an existing repo or enabling Pages:** Task 4 checks repository absence before creation and verifies no Pages configuration afterward.
- **Android/iOS source requiring host setup:** docs must explain Gradle wrapper generation and Xcode project creation rather than imply one-command installers; Task 2 checks exact source workflows.

---

### Task 1: License, Ignore Rules and Repository Tests

**Files:**
- Create: `.gitignore`, `LICENSE`, `NOTICE.md`, `tests/test_repository.py`
- Modify: none of the game sources

**Interfaces:**
- Consumes: existing `Source/index.html`, mobile HTML copies and `Source/package.json`.
- Produces: `python3 tests/test_repository.py`, used as the final repository check.

- [ ] **Step 1: Write the failing tests.** Use `unittest`, deriving `ROOT = Path(__file__).resolve().parents[1]`. Test canonical MIT permission/warranty text, source-only IP notice, `.gitignore` entries (`PacMan.app/`, `build/`, `Source/build/`, `node_modules/`, `Source/dist/`, Android build/Gradle output, `dist/`, `.DS_Store`), source game counts (31 rows, 28 columns, 240 dots, four power pellets), mobile copies identical to shared game, package version 1.0.0 and README public-name/platform/license/download requirements. README checks fail until Task 2.
- [ ] **Step 2: Run `python3 tests/test_repository.py`.** Expected: FAIL identifying missing publication files, not a Python exception from malformed tests.
- [ ] **Step 3: Add MIT and ignore files.** `LICENSE` uses standard MIT with `Copyright (c) 2027 Asad Rashid`. `NOTICE.md` says this is an unofficial independent project, no affiliation/endorsement, Bandai Namco owns Pac-Man marks, and MIT grants no third-party trademark/IP rights. Do not add dependencies or game changes.
- [ ] **Step 4: Run tests.** Expected: remaining failures only for not-yet-created README/visual files.
- [ ] **Step 5: Commit by path.** `git add -- .gitignore LICENSE NOTICE.md tests/test_repository.py && git commit -m "add source license and repository checks" -- .gitignore LICENSE NOTICE.md tests/test_repository.py`.

### Task 2: Professional Landing Page and Download Instructions

**Files:**
- Create: `docs/assets/neon-banner.svg`, `docs/assets/gameplay.png`, `docs/RELEASE_NOTES_v1.0.0.md`
- Modify: `README.md`; only accuracy edits if needed in `Source/README.md`

**Interfaces:**
- Consumes: existing shared game and platform build commands.
- Produces: stable relative README assets and release download name `PacMan-macOS-arm64.zip`.

- [ ] **Step 1: Capture actual gameplay.** Serve `Source` locally with `python3 -m http.server 8765 --bind 127.0.0.1`; use the OpenCode browser to open and start the game, then capture a clean 2x PNG into `docs/assets/gameplay.png`. Do not expose unrelated browser tabs or personal data. Close the tab and stop the server afterward.
- [ ] **Step 2: Create an original SVG hero.** A wide dark navy/black banner with neon maze lines, programmatic Pac-Man/ghost shapes, `PAC-MAN`, `NEON ARCADE`, and `BY ASAD RASHID`. Keep text readable on GitHub light/dark themes; no remote assets, scripts or raster dependencies.
- [ ] **Step 3: Replace root README.** Use centered banner, tagline `Classic maze-chase action. Unlimited levels. Zero runtime dependencies.`, real screenshot, prominent **Download source ZIP** (`archive/refs/heads/main.zip`) and **macOS download** (`releases/latest/download/PacMan-macOS-arm64.zip`) links, GitHub MIT/release badges, feature cards/table, controls and six platform sections: macOS, Windows, Linux, Android, iPhone/iPad, Browser. Explain Code > Download ZIP and `git clone https://github.com/ozrite/PACMAN-NEON-ARCADE.git`.
- [ ] **Step 4: Make platform instructions exact.** Windows/Linux run `npm run setup`, `npm start`, then the matching `npm run build:*` from `Source`. Android uses `Source/android` in Android Studio with SDK 35/Java 17; explain `gradle wrapper --gradle-version 8.9` if no wrapper. iOS explains creating a SwiftUI Xcode project and adding the two supplied source files; requires macOS/Xcode. Browser opens `Source/index.html`, no build/server needed. macOS is 13+, arm64 ZIP, ad-hoc signed/not notarized; source build is the recommended alternative when Gatekeeper refuses an unnotarized app. Never promise untested binaries.
- [ ] **Step 5: Add release notes and project links.** Include tested macOS versus source-only platforms, source download, checksum, MIT/notice links, contributing/security guidance and concise project tree. Do not link to GitHub Pages. Keep detailed internals in `Source/README.md`.
- [ ] **Step 6: Run `python3 tests/test_repository.py`.** Expected: PASS. Manually inspect SVG/PNG dimensions and README formatting, then commit all Task 2 paths with message `add professional public release presentation`.

### Task 3: Verify and Package Source and macOS Release

**Files:**
- Create locally but ignore: `dist/PacMan-macOS-arm64.zip`, `dist/PacMan-macOS-arm64.zip.sha256`, release staging files
- Modify: only errors discovered by verification

**Interfaces:**
- Consumes: Task 2 download filename and complete source.
- Produces: tested macOS ZIP ready for `gh release create v1.0.0`.

- [ ] **Step 1: Validate scripts and metadata.** Run `bash -n build.sh Source/build.sh help.sh Source/help.sh`, `plutil -lint Source/src/Info.plist Source/ios/PacMan/Info.plist`, and `python3 -m json.tool Source/package.json >/dev/null`. Expected: all PASS.
- [ ] **Step 2: Run source checks and build.** Run `python3 tests/test_repository.py`, `./Source/build.sh`, `codesign --verify --deep --strict PacMan.app` and `lipo -info PacMan.app/Contents/MacOS/PacMan`. Expected: tests/build/signature PASS; executable includes `arm64`. Stop if architecture differs instead of publishing a mislabeled download.
- [ ] **Step 3: Package the app.** Stage the `.app` with a concise `README-FIRST.txt`, `LICENSE` and `NOTICE.md` in `dist/package/`; use `ditto -c -k --sequesterRsrc --keepParent` to create `dist/PacMan-macOS-arm64.zip`. Extract into `dist/verify/`, run signature and architecture checks on the extracted app, and generate SHA-256 checksum in `dist` using the ZIP basename. Do not include the staging folder in Git.
- [ ] **Step 4: Audit tracked content.** `git ls-files` must contain full source but no `.app`, `node_modules`, `.DS_Store`, build output, tokens or personal email. `git grep` for token prefixes, private-key markers and the owner's personal email must return no matches. Review full diff/status.
- [ ] **Step 5: Commit remaining source/release documentation.** Commit with message `prepare version 1.0.0 public release`; `git status --short` must then be clean.

### Task 4: Public Upload, Release and External Verification

**Files:**
- Create on GitHub: public repository `ozrite/PACMAN-NEON-ARCADE`, annotated tag `v1.0.0`, release assets
- Modify locally: only fixes required by verification

**Interfaces:**
- Consumes: clean `main`, Task 3 ZIP/checksum and Task 2 release notes.
- Produces: public repository URL and downloadable release URL.

- [ ] **Step 1: Recheck target absence.** `gh repo view ozrite/PACMAN-NEON-ARCADE` must return repository-not-found. If it now exists, stop and inspect it; never force-push.
- [ ] **Step 2: Create and push.** `gh repo create ozrite/PACMAN-NEON-ARCADE --public --source=. --remote=origin --push --description "A neon Pac-Man arcade game by Asad Rashid. Unlimited levels, offline play, native macOS and cross-platform source."`. Add relevant repository topics. Do not create a homepage or Pages workflow.
- [ ] **Step 3: Publish release.** Create annotated `v1.0.0` tag on `main`, push it, then `gh release create v1.0.0 dist/PacMan-macOS-arm64.zip dist/PacMan-macOS-arm64.zip.sha256 --title "Pac-Man 1.0.0 — Neon Arcade" --notes-file docs/RELEASE_NOTES_v1.0.0.md`. Expected: non-draft public release with both assets.
- [ ] **Step 4: Verify public visibility and downloads.** Query repository/release JSON through `gh`; verify `visibility` is `PUBLIC`, default branch is `main`, Pages is absent and release assets match exact filenames. Fetch public raw README and release asset without authentication; check HTTP success and nonzero download. Compare downloaded ZIP SHA-256 with local checksum.
- [ ] **Step 5: Inspect and clean up.** View the public repository in the OpenCode browser if useful, close any tabs opened, and verify no HTTP servers/browser jobs or release helper processes started for this work remain. Do not stop unrelated user processes. Report repository and release URLs, supported downloads and the source-only status of other platforms.
