# PACMAN-NEON-ARCADE Public Release Design

## Intent

Publish the existing complete game publicly as **ozrite/PACMAN-NEON-ARCADE**.
The repository's first screen should make an arcade game feel fun to try, while
its installation instructions remain accurate for developers on every supported
platform. No GitHub Pages site will be created or enabled.

## Approved choices

- Repository name: **PACMAN-NEON-ARCADE**, chosen by the user.
- Owner/account: **ozrite**, already authenticated with GitHub CLI.
- Presentation: professional neon arcade hero, actual game screenshot, concise
  feature highlights, prominent source-download and macOS-download links,
  platform tabs/sections, keyboard/mobile controls, project structure and
  contribution/security pointers.
- Source download: GitHub's normal Code > Download ZIP, plus a tagged v1.0.0
  source release automatically provided by GitHub.
- Prebuilt download: one locally tested macOS Apple Silicon app ZIP, explicitly
  labelled arm64 and ad-hoc signed/not notarized. Do not imply universal macOS,
  Windows, Linux, Android or iOS binaries exist.
- Other platforms: reproducible documented builds from source with prerequisite
  versions and exact commands. Browser play works locally; do not publish a
  hosted demo or enable GitHub Pages.
- License: MIT for the original source and newly created visuals/audio code,
  copyright 2027 Asad Rashid. Add a notice that this is unofficial and that
  Pac-Man names/trademarks remain Bandai Namco's property. The license must not
  purport to grant rights in third-party intellectual property.
- Credits: **Built by Asad Rashid** remains visible in the README and game.

## Approaches considered

1. **Professional repository landing page (chosen).** Uses GitHub README
   formatting, a local SVG banner, a real game screenshot and a well-organized
   installation guide. It creates an appealing page without GitHub Pages.
2. **Plain technical README.** Less work, but misses the requested polished,
   interesting presentation. Kept as the underlying documentation style in the
   detailed Source/README.md rather than as the public landing page.
3. **External landing site.** Rejected because the user explicitly prohibited
   GitHub Pages and wants the repository itself to be the presentation.

## Deliverables and constraints

- Preserve all complete source and existing generated app locally.
- Exclude `.DS_Store`, compiled `.app` bundles, icon build directories,
  `node_modules`, Electron output, Android build output and Xcode DerivedData
  from the public source tree. Source icon assets remain included.
- Include the macOS wrapper, Electron wrapper, Android Java/Gradle project,
  iOS SwiftUI source, shared HTML/CSS/JavaScript game and help scripts.
- Do not copy credentials, tokens, user-specific paths or private configuration
  into the public repository.
- Do not delete existing local files merely to make the repository cleaner.
- Use the OpenCode browser for screenshots and close tabs when finished.
- Do not open external browsers or GUI terminal applications.
- Test the native macOS build and signature, source links, package metadata and
  public repository state before reporting success.
- Do not publish anything until the source and README have been prepared and
  checked. If the target GitHub repository already exists, inspect it first and
  do not force-push or overwrite existing work.

## What the builder may decide

Exact README prose, SVG dimensions/colors, screenshot crop, release-note prose,
and small accessibility/metadata improvements that do not change the game.
No new game mechanics, dependencies or hosted website are required.
