# Pac-Man — Built by Asad Rashid

A complete, offline, arcade-style Pac-Man game. Written by **HTML, CSS and
JavaScript**, with small native wrappers for macOS, Windows, Linux, Android and
iOS. **Credits: built by Asad Rashid.**

## Gameplay and levels

**There are unlimited levels. There is no final level or ending after a specific
level.** Every maze contains **240 regular dots and 4 power pellets (244 total)**.
Clearing all 244 advances the same maze to the next level. Your score and lives
carry forward.

- Player and normal ghost speeds increase through **Level 7**, then remain capped.
- Frightened ghosts start at **7.6 seconds** of vulnerability. That decreases each
  level and reaches its **3.2-second minimum at Level 11**.
- Regular dots are worth 10 points; power pellets are worth 50.
- Consecutive frightened ghosts score 200, 400, 800 and 1,600 points.
- Two fruit bonuses appear at 70 and 170 dots eaten in a level.
- Every **10,000 points** grants an extra life. Three lives are provided initially.
- High score and sound preference are saved locally on your device, not in a cloud.

## Controls

| Action | Desktop | Mobile |
|---|---|---|
| Choose direction / queue a turn | Arrow keys or **WASD** | Swipe the board or use the arrow buttons |
| Pause / resume | **P**, **Escape**, or the game menu | Center pause button |
| Mute / unmute | **M**, Sound button, or the game menu | Sound button |
| Help | **H**, **F1**, Help button, or the Help menu | Help button |
| Start / restart | **Enter**, **Space**, or the overlay buttons | Start/Play Again buttons |
| New game (native macOS) | **Command-N** | — |
| Quit (native macOS) | **Command-Q** | — |

On macOS, the **Pac-Man**, **Game** and **Help** menus appear in the system menu bar.
The About/Credits item gives explicit credit to Asad Rashid. Windows/Linux have the
Game and Help menus provided by Electron. The Help screen explains controls,
scoring, ghost behavior and the unlimited level progression.

## Command-line help

Run **`./help.sh`** on macOS or Linux to print the controls, level progression,
scoring and build pointers. You can also read **`HELP.txt`** directly (on Windows,
use `type HELP.txt`). This is separate from the in-game Help screen and menus.

## Explore the code

`index.html` is the whole shared game. It deliberately uses one file so that it
works in a browser or in a WebView without a bundler, CDN, network request or
backend. JavaScript functions and major sections are marked with comments.

| Area | What it does |
|---|---|
| HTML | The HUD (`#hud`), game canvas, overlay panels and mobile D-pad (`#touchControls`) |
| CSS | Neon arcade styling, animations, accessible focus states and adaptive sizing |
| `MAZE`, `COLS`, `ROWS`, `TILE` | The 28×31 map. `#` is wall, `.` is a normal dot, `o` is a power pellet, `-` is the ghost door, `P` is the initial Pac-Man position and spaces are empty corridors. |
| `blockedAt`, `wrapEntity` | Collision with walls/door and the side tunnels |
| `updatePacman`, `tryPacTurn` | Small-step movement, queued turns and Pac-Man wall collision |
| `ghostTarget`, `ghostChooseDirection` | Blinky chases, Pinky aims ahead, Inky flanks using Blinky, and Clyde alternates between chasing and retreating. Intersections use classic-style greedy target selection; frightened ghosts choose randomly. |
| `eatenDist` | Breadth-first maze distances to return eaten ghosts to their house |
| `updateHouse`, `sendGhostHome` | Ghost-house entry, release and respawn |
| `updateFright`, `checkCollisions` | Power-pellet mode, ghost combos, deaths and lives |
| `eatAtPac`, `updateFruit`, `checkLevelClear` | Score, fruit timing, extra lives and unlimited level transitions |
| `resetActors`, `initLevel`, `newGame` | Resetting actors, resetting a cleared maze, and starting a new score |
| `buildMazeLayer`, drawing functions | Canvas rendering. Maze geometry is pre-rendered; characters, dots and effects are drawn every frame. |
| `tone`, `arp` and sound functions | Synthesized Web Audio sound effects; no external audio files |
| `localStorage` | Stores `pacman.highscore` and `pacman.muted` locally |
| `fitBoard`, `ResizeObserver` | Resizes the canvas uniformly to the available window |
| `window.PacMan` | Small, public bridge used by native menus: `newGame()`, `togglePause()`, `toggleMute()`, `toggleHelp()`, and `getStatus()` |
| Swipe/pointer handlers | Mobile touch input (minimum swipe distance of 20 CSS pixels) |

A `requestAnimationFrame` loop drives the game. Time is represented in tile units;
delta time is clamped, and movement is split into small steps to avoid passing
through walls at a junction.

## Build: macOS (native Swift app)

Requirements: macOS 13 or newer and Apple's Command Line Tools for Swift.
If needed, run `xcode-select --install`.

From this directory:

```sh
./build.sh
open ../PacMan.app
```

Or from the project directory containing `Source`, run `./build.sh`. The generated
`PacMan.app` is a complete, double-clickable native app in the project folder. It
is ad-hoc signed for local use and does not require Xcode or an Apple ID to launch
on this computer. The wrapper targets the architecture of the Mac doing the build.
For distribution to other users, sign and notarize it with your Apple Developer ID.

How this build works:

- `src/main.swift` is the small AppKit `NSApplication` wrapper. It creates the
  window, standard application menu, Game menu, Help menu and About/Credits panel,
  then loads the game inside a `WKWebView`.
- `src/Info.plist` declares the app metadata, app icon and minimum macOS version.
- `src/make_icon.swift` generates the icon image using AppKit.
- `build.sh` copies the HTML into `PacMan.app/Resources`, compiles the Swift binary,
  creates `AppIcon.icns`, and clears resource-fork/Finder metadata before ad-hoc
  signing and verifying the bundle. It also synchronizes the game into the Android
  and iOS asset directories. Android builds also refresh their own asset before
compiling; for a manual iOS rebuild after editing the shared game, replace the
HTML resource in your Xcode project with the synchronized
`Source/ios/PacMan/index.html`.

Edit **`index.html`** to change gameplay, **`src/main.swift`** to change macOS menus
and window behavior, then rebuild. Do not edit the mobile HTML copies directly:
they are refreshed from the shared source by this build script.

## Build: Windows (native .exe with Electron)

Requirements: a recent Node.js LTS installation. This optional wrapper uses Electron
(not Swift). The actual game's rendering and runtime are Chromium.

Run in `Source` on Windows, using Command Prompt or PowerShell:

```bat
npm run setup
npm start
npm run build:windows
```

`npm run setup` is a convenience script that runs
`npm install --save-dev electron electron-builder`, downloading those compiler/
runtime tools into the local `node_modules` directory. It needs internet only for
installation. The resulting installer is in `Source/dist/`. Run the game afterward
without an internet connection. The build includes the Game and Help menus.

The Windows menu's About dialog describes unlimited levels and credits Asad Rashid.
The Electron wrapper uses an isolated renderer, not Node.js APIs inside the game.

## Build: Linux (AppImage and .deb with Electron)

Requirements: a recent Node.js LTS installation. On Linux, from `Source`:

```sh
npm run setup
npm start
npm run build:linux
```

This creates AppImage and .deb packages in `Source/dist/`. The Electron application
can also run directly with `npm start` before packaging. Build Windows installers on
Windows and Linux packages on Linux; cross-building and signing configurations are
deliberately not simulated here.

`package.json` declares these commands and the Electron Builder distribution
settings. `electron/main.cjs` creates the window and native menu and loads the same
`../index.html` used by every other platform.

## Build: Android (offline WebView app)

Requirements: a recent Android Studio with Android SDK 35 and Java 17.

1. Open **`Source/android`** in Android Studio and let it sync.
2. Run the app on an Android 8.0 (API 26) or newer emulator/device.
3. To build a local test APK using the command line (the first sync can generate
   the Gradle wrapper), use:

   ```sh
   cd Source/android
   ./gradlew assembleDebug
   ```

   If no Gradle wrapper exists yet and you have Gradle installed, create it with
   `gradle wrapper --gradle-version 8.9`, then repeat the command above.

The APK will be `Source/android/app/build/outputs/apk/debug/app-debug.apk`. Use
**Build → Generate Signed App Bundle / APK** in Android Studio to create signed
distribution packages.

The Java `MainActivity` hosts the game in a local WebView. There is **no Internet
permission**: play and high-score storage use bundled HTML and local DOM storage.
`android/app/src/main/assets/index.html` is a synchronized copy of the shared game.
The Android `syncSharedGame` Gradle task refreshes that asset from the shared
`Source/index.html` before every build. The `build.gradle.kts` files select API 26
minimum, target API 35, Java 17 and Android Gradle Plugin 8.7.3.

## Build: iPhone / iPad (native SwiftUI WebView)

Requirements: macOS with a current Xcode version. An iOS 16 or newer target is
recommended. Xcode project generation is kept straightforward:

1. In Xcode choose **File → New → Project → iOS → App**.
2. Name it **Pac-Man by Asad Rashid**, use SwiftUI and Swift, choose iPhone and
   iPad, and create the project.
3. Replace the generated `@main` app file with
   `Source/ios/PacMan/PacManApp.swift`. Keep only **one** `@main` application type.
4. Drag `Source/ios/PacMan/index.html` into your Xcode project. Enable **Copy items
   if needed** and assign the file to your iOS app target. This resource is the
   whole game and must be bundled under the name `index.html`.
5. Choose the desired deployment target, signing team and signing certificate.
6. Select an iPhone/iPad simulator or device and press **Run** (**Command-R**.)

For an actual device, select your team under **Signing & Capabilities**. A free
personal team supports local testing; TestFlight/App Store distribution needs an
Apple Developer Program membership.

The SwiftUI `WebGameView` is a `UIViewRepresentable` wrapper around `WKWebView` and
loads the local HTML without networking. SwiftUI supplies the application shell;
the game supplies touch controls. `Info.plist` in this folder is a reference for
its display name and supported orientations—Xcode's generated build settings and
information file remain the source of truth when you create a new project.
`Info.plist` does not need to be copied unchanged into an existing generated
project.

## Play on any other platform (browser)

The game is also a normal static web page. Open `Source/index.html` directly in a
current Chrome, Safari, Edge or Firefox—no server is necessary. Or host it locally:

```sh
cd Source
python3 -m http.server 8080 --bind 127.0.0.1
```

Visit **http://127.0.0.1:8080** and stop the local server with **Control-C** when
finished. The same `index.html` can be deployed to any static HTTPS host for the
web or ChromeOS. It has no server-side runtime, analytics or third-party assets.

## Changing the source

- **Gameplay, graphics, help text and touch input:** edit `index.html`.
- **macOS window/menu/credits:** edit `src/main.swift`.
- **Windows/Linux menu and window:** edit `electron/main.cjs`.
- **Android host:** edit `android/app/src/main/java/com/asad/pacman/MainActivity.java`.
- **iOS host:** edit `ios/PacMan/PacManApp.swift`.

Rebuild each target after editing. The `Source/build` folder contains macOS build
artifacts. The `node_modules` and `dist` folders appear only if you use the
optional Electron packaging tools. Neither is required to build the native macOS
app or host the game in a browser.

This is an unofficial Pac-Man-style project. Pac-Man and associated game elements
belong to their respective owner (Bandai Namco).
