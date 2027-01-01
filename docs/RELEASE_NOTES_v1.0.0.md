# Pac-Man 1.0.0 — Neon Arcade

**Built by Asad Rashid.** A complete neon maze-chase game with unlimited levels, four ghost behaviors, power-pellet combos, fruit bonuses, extra lives, synthesized sound, persistent high scores, keyboard controls and mobile touch controls.

## Downloads

- **macOS 13+ / Apple silicon (arm64):** `PacMan-macOS-arm64.zip` — extract and open `PacMan.app`.
- **SHA-256:** `PacMan-macOS-arm64.zip.sha256`.
- **Complete source:** [Source code ZIP](https://github.com/ozrite/PACMAN-NEON-ARCADE/archive/refs/tags/v1.0.0.zip) or clone `https://github.com/ozrite/PACMAN-NEON-ARCADE.git`.

The macOS app is **ad-hoc signed** and **not notarized**. If Gatekeeper refuses the downloaded app, build from source with `./build.sh` using Apple’s Command Line Tools for Swift. For public redistribution by other developers, Apple Developer ID signing and notarization are recommended.

## Platform status

| Platform | v1.0.0 status |
|---|---|
| macOS arm64 | Built, signature-verified and tested; downloadable ZIP attached |
| Windows | Complete Electron source and installer build commands; no prebuilt installer published |
| Linux | Complete Electron source and AppImage/.deb build commands; no prebuilt packages published |
| Android | Complete Android Studio project; no prebuilt APK published |
| iPhone / iPad | Complete SwiftUI wrapper and shared game resource; Xcode project/signing setup required; no IPA published |
| Browser | Open `Source/index.html`; no build, server or installation required |

See [Source/README.md](https://github.com/ozrite/PACMAN-NEON-ARCADE/blob/v1.0.0/Source/README.md) for exact build instructions and implementation details.

## Verification

The release process checks repository source, shared-game synchronization, macOS build scripts, ad-hoc signature, arm64 executable architecture and the extracted release ZIP. Run the included checks with:

```sh
python3 tests/test_repository.py
```

## License and third-party notice

Original repository source is under the [MIT license](https://github.com/ozrite/PACMAN-NEON-ARCADE/blob/v1.0.0/LICENSE). This is an unofficial independent project. [NOTICE.md](https://github.com/ozrite/PACMAN-NEON-ARCADE/blob/v1.0.0/NOTICE.md) explains that no rights are granted to Bandai Namco’s Pac-Man trademarks, characters or other third-party intellectual property.

## Contribute or report a problem

Open a focused GitHub issue with your OS/device, architecture, steps and exact errors. Do not attach tokens, signing keys, private credentials or personal email addresses. Use GitHub’s private security reporting for sensitive issues.
