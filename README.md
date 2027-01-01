<div align="center">

<img src="docs/assets/neon-banner.svg" alt="Pac-Man Neon Arcade — by Asad Rashid" width="100%">

# PACMAN-NEON-ARCADE

**Classic maze-chase action. Unlimited levels. Zero runtime dependencies.**

Eat every dot, outsmart four distinct ghosts, chain power-pellet combos and chase a new high score—on desktop, mobile or in your browser.

<a href="LICENSE"><img alt="License: MIT" src="https://img.shields.io/badge/MIT-license-22d3ee?labelColor=0b1026"></a>
<a href="https://github.com/ozrite/PACMAN-NEON-ARCADE/releases/tag/v1.0.0"><img alt="Release v1.0.0" src="https://img.shields.io/badge/release-v1.0.0-a855f7?labelColor=0b1026"></a>
<img alt="Offline play" src="https://img.shields.io/badge/play-offline-34d399?labelColor=0b1026">

### [⬇ Download source ZIP](https://github.com/ozrite/PACMAN-NEON-ARCADE/archive/refs/heads/main.zip) · [🍎 Download for macOS](https://github.com/ozrite/PACMAN-NEON-ARCADE/releases/latest/download/PacMan-macOS-arm64.zip)

**Source works on macOS · Windows · Linux · Android · iOS · modern browsers**<br>
Prebuilt download: **macOS 13+ on Apple silicon (arm64)**. Other platforms build from the included source.

</div>

## Play the game

<img src="docs/assets/gameplay.png" alt="Actual Pac-Man Neon Arcade gameplay with neon maze, four ghosts, score and lives" width="560" align="right">

### Why you’ll want one more run

- **Unlimited levels.** Clear 240 dots and 4 power pellets; your score and lives carry forward. There is no final level.
- **Real arcade pressure.** Speed rises through Level 7. Frightened time falls to its minimum at Level 11.
- **Four hunting styles.** Blinky chases, Pinky aims ahead, Inky flanks and Clyde switches between pursuit and retreat.
- **Combos and bonuses.** Score up to 1,600 points per frightened ghost, catch two fruit bonuses and earn an extra life every 10,000 points.
- **Offline by design.** No account, ads, analytics, CDN or backend. High score and sound preference stay on your device.
- **Keyboard and touch.** WASD/arrows on desktop; swipe or the on-screen D-pad on mobile.
- **Complete source included.** One dependency-free HTML/CSS/JavaScript game plus native wrappers, build scripts and in-game Help.

<br clear="right">

## Download or clone

### Option A — no Git required

1. Click **Code → Download ZIP** on GitHub, or use **[Download source ZIP](https://github.com/ozrite/PACMAN-NEON-ARCADE/archive/refs/heads/main.zip)**.
2. Extract the ZIP.
3. Follow your platform below. For instant play, open **`Source/index.html`** in a modern browser.

### Option B — Git

```sh
git clone https://github.com/ozrite/PACMAN-NEON-ARCADE.git
cd PACMAN-NEON-ARCADE
```

> **Release status:** the macOS arm64 app is built and tested. Windows, Linux, Android and iOS include complete source and build instructions, but this repository does **not** claim to publish prebuilt or separately tested binaries for those platforms.

## Install and run

### macOS

**Download:** **[PacMan-macOS-arm64.zip](https://github.com/ozrite/PACMAN-NEON-ARCADE/releases/latest/download/PacMan-macOS-arm64.zip)**<br>
Requires **macOS 13+** and an **Apple silicon Mac (arm64)**.

1. Download and extract the release ZIP.
2. Open **PacMan.app**.
3. The app is **ad-hoc signed** and **not notarized**. If Gatekeeper refuses to open an unnotarized downloaded app, the recommended alternative is to build it yourself from source:

```sh
cd PACMAN-NEON-ARCADE-main  # or your cloned repository
./build.sh
open PacMan.app
```

Apple’s Command Line Tools for Swift are required for a source build; run `xcode-select --install` if needed. The source wrapper builds for the architecture of your Mac.

### Windows

Requires a recent **Node.js LTS**. Build on Windows in Command Prompt or PowerShell:

```bat
cd Source
npm run setup
npm start
```

Close the game window after testing, then create an installer:

```bat
npm run build:windows
```

The generated installer is in **`Source/dist/`**. `npm run setup` downloads Electron build tools; the game itself then runs offline. No prebuilt Windows installer is published.

### Linux

Requires a recent **Node.js LTS**. From the repository:

```sh
cd Source
npm run setup
npm start
```

Close the game window after testing, then build both package formats:

```sh
npm run build:linux
```

Find the **AppImage** and **.deb** in **`Source/dist/`**. Run the AppImage directly after marking it executable, or install the generated `.deb` with your distribution’s package manager. No prebuilt Linux packages are published.

### Android

Requires **Android Studio**, **Android SDK 35** and **Java 17**. Runs on **Android 8.0 / API 26+**.

1. Open **`Source/android`** in Android Studio and let the project sync.
2. Select an emulator or connected device and press **Run**.
3. For a debug APK from the command line:

   ```sh
   cd Source/android
   ./gradlew assembleDebug
   ```

   If no wrapper exists and Gradle is installed, run `gradle wrapper --gradle-version 8.9` first, then repeat `./gradlew assembleDebug`.

The APK is **`app/build/outputs/apk/debug/app-debug.apk`**. Use **Build → Generate Signed App Bundle / APK** for a signed distribution build. No prebuilt APK is published.

### iPhone / iPad

Requires **macOS with current Xcode**. An **iOS 16+** target is recommended. This is source-only; no prebuilt IPA is published.

1. In Xcode, choose **File → New → Project → iOS → App**. Use **SwiftUI** and **Swift**.
2. Replace the generated `@main` app file with **`Source/ios/PacMan/PacManApp.swift`**. Keep only one `@main` type.
3. Add **`Source/ios/PacMan/index.html`** to the project with **Copy items if needed** enabled and your app target selected.
4. Choose the deployment target and your team under **Signing & Capabilities**.
5. Select an iPhone/iPad simulator or device and press **Command-R**.

A free personal team supports local device testing. TestFlight/App Store distribution requires Apple Developer Program membership.

### Browser

No installation, build or server is needed:

1. Download and extract the source, or clone the repository.
2. Open **`Source/index.html`** in current Chrome, Safari, Edge or Firefox.
3. Press **Start Game**. Everything runs locally and offline.

## Controls and scoring

| Action | Desktop | Touch |
|---|---|---|
| Move / queue a turn | Arrow keys or **WASD** | Swipe the board or use the D-pad |
| Pause / resume | **P** or **Escape** | Pause button |
| Mute / unmute | **M** | Sound button |
| Help | **H** or **F1** | Help button |
| Start / play again | **Enter** or **Space** | Overlay button |
| New game / quit, native macOS | **Command-N** / **Command-Q** | — |

| Pickup / event | Points |
|---|---:|
| Regular dot | 10 |
| Power pellet | 50 |
| Consecutive frightened ghosts | 200 → 400 → 800 → 1,600 |
| Extra life | Every 10,000 points |

## Project layout

```text
├── Source/                 Shared game and all native wrappers
│   ├── index.html          Complete HTML/CSS/JavaScript game
│   ├── src/                Native macOS AppKit wrapper
│   ├── electron/           Windows/Linux Electron wrapper
│   ├── android/            Android WebView project
│   └── ios/                iOS SwiftUI wrapper and game resource
├── docs/assets/            Local README banner and actual gameplay
├── tests/                  Standard-library repository checks
├── build.sh / help.sh      macOS build and command-line help
├── LICENSE / NOTICE.md     MIT source license and third-party IP notice
└── Source/README.md        Detailed internals and build reference
```

Run the repository checks with:

```sh
python3 tests/test_repository.py
```

## Contribute and report issues

Use GitHub Issues for reproducible bugs, platform build problems and feature ideas. Include your OS, device/architecture, exact command and error output. Keep pull requests focused and preserve the shared-game copies with `Source/build.sh`.

Do not publish access tokens, private keys, personal email addresses or signing credentials in issues or pull requests. Report a security concern privately through GitHub rather than attaching secrets or sensitive account data to a public issue.

## Credits and license

**Built by Asad Rashid.**

Original repository source is available under the **[MIT license](LICENSE)**. Read **[NOTICE.md](NOTICE.md)**: this is an unofficial, independent project; the license does not grant rights to Bandai Namco’s Pac-Man trademarks, characters or other third-party intellectual property.

For implementation details and the full build reference, see **[Source/README.md](Source/README.md)**.
