"""Release-source integrity checks; requires only Python 3's standard library."""

import json
import re
import struct
import unittest
from pathlib import Path
from urllib.parse import unquote

ROOT = Path(__file__).resolve().parents[1]
REPOSITORY = "https://github.com/ozrite/PACMAN-NEON-ARCADE"


class RepositoryTests(unittest.TestCase):
    def read_file(self, relative):
        path = ROOT / relative
        self.assertTrue(path.is_file(), f"Required publication file missing: {relative}")
        return path.read_text(encoding="utf-8")

    def test_mit_license_and_third_party_notice(self):
        license_text = self.read_file("LICENSE")
        self.assertIn("MIT License", license_text)
        self.assertIn("Copyright (c) 2027 Asad Rashid", license_text)
        self.assertIn("Permission is hereby granted, free of charge", license_text)
        self.assertIn('THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND', license_text)
        notice = self.read_file("NOTICE.md")
        for required in ("unofficial", "Bandai Namco", "trademark", "MIT", "visual assets"):
            with self.subTest(required=required):
                self.assertIn(required, notice)

    def test_generated_artifacts_and_local_secrets_are_ignored(self):
        entries = {
            line.strip()
            for line in self.read_file(".gitignore").splitlines()
            if line.strip() and not line.startswith("#")
        }
        required = {
            ".DS_Store", "PacMan.app/", "build/", "Source/build/",
            "node_modules/", "Source/dist/", "dist/", ".gradle/",
            "local.properties", ".env",
        }
        self.assertEqual(required - entries, set())

    def test_readme_identifies_project_and_offers_real_download_paths(self):
        readme = self.read_file("README.md")
        for required in (
            "PACMAN-NEON-ARCADE",
            "Asad Rashid",
            f"{REPOSITORY}/archive/refs/heads/main.zip",
            f"{REPOSITORY}/releases/latest/download/PacMan-macOS-arm64.zip",
            f"git clone {REPOSITORY}.git",
            "ad-hoc signed",
            "not notarized",
        ):
            with self.subTest(required=required):
                self.assertIn(required, readme)

    def test_readme_covers_every_supported_platform(self):
        readme = self.read_file("README.md")
        headings = set(re.findall(r"^### (macOS|Windows|Linux|Android|iPhone / iPad|Browser)\b", readme, re.MULTILINE))
        self.assertEqual(headings, {"macOS", "Windows", "Linux", "Android", "iPhone / iPad", "Browser"})

    def test_local_readme_links_and_images_resolve(self):
        readme = self.read_file("README.md")
        links = re.findall(r"!?\[[^\]]*\]\(([^)]+)\)", readme)
        links += re.findall(r"(?:src|href)=[\"']([^\"']+)[\"']", readme)
        local_links = []
        for link in links:
            if link.startswith(("https://", "http://", "#", "mailto:")):
                continue
            relative = unquote(link.split("#", 1)[0]).strip("<>")
            if relative:
                local_links.append(relative)
                self.assertTrue((ROOT / relative).exists(), f"Broken local README link: {relative}")
        self.assertIn("LICENSE", local_links)
        self.assertIn("Source/README.md", local_links)

    def test_repository_visual_assets_exist(self):
        svg = self.read_file("docs/assets/neon-banner.svg")
        self.assertIn("PAC-MAN", svg)
        self.assertIn("Asad Rashid", svg)
        self.assertNotIn("<script", svg.lower())
        self.assertIsNone(re.search(r"(?:src|href)=[\"']https?://", svg))
        screenshot = ROOT / "docs/assets/gameplay.png"
        self.assertTrue(screenshot.is_file(), "Missing actual gameplay screenshot")
        with screenshot.open("rb") as image:
            header = image.read(24)
        self.assertEqual(header[:8], b"\x89PNG\r\n\x1a\n")
        width, height = struct.unpack(">II", header[16:24])
        self.assertGreaterEqual(width, 600)
        self.assertGreaterEqual(height, 300)

    def test_maze_is_complete_and_has_expected_pickups(self):
        source = self.read_file("Source/index.html")
        match = re.search(r"const MAZE = \[(.*?)\];", source, re.DOTALL)
        self.assertIsNotNone(match, "Shared game has no maze definition")
        rows = re.findall(r"'([^'\n]*)'", match.group(1))
        self.assertEqual(len(rows), 31)
        self.assertEqual({len(row) for row in rows}, {28})
        self.assertEqual(sum(row.count(".") for row in rows), 240)
        self.assertEqual(sum(row.count("o") for row in rows), 4)
        self.assertIn("window.PacMan", source)

    def test_mobile_builds_use_exact_shared_game(self):
        shared = self.read_file("Source/index.html")
        for relative in (
            "Source/android/app/src/main/assets/index.html",
            "Source/ios/PacMan/index.html",
        ):
            with self.subTest(relative=relative):
                self.assertEqual(self.read_file(relative), shared)

    def test_macos_build_has_explicit_minimum_target(self):
        build_script = self.read_file("Source/build.sh")
        self.assertIn('-target "$(uname -m)-apple-macosx13.0"', build_script)

    def test_controls_only_show_hover_and_focus_styles_in_those_states(self):
        source = self.read_file("Source/index.html")
        self.assertIn("#muteBtn:hover, #helpBtn:hover", source)
        self.assertIn("#muteBtn:focus-visible, #helpBtn:focus-visible", source)

    def test_electron_package_has_documented_build_commands(self):
        package = json.loads(self.read_file("Source/package.json"))
        self.assertEqual(package["version"], "1.0.0")
        self.assertEqual(package["main"], "electron/main.cjs")
        self.assertTrue((ROOT / "Source" / package["main"]).is_file())
        self.assertEqual(package["scripts"]["setup"], "npm ci")
        for dependency in ("electron", "electron-builder"):
            with self.subTest(dependency=dependency):
                self.assertRegex(package["devDependencies"][dependency], r"^\d+\.\d+\.\d+$")
        lock = json.loads(self.read_file("Source/package-lock.json"))
        self.assertEqual(lock["packages"][""]["devDependencies"], package["devDependencies"])
        for script in ("setup", "start", "build:windows", "build:linux"):
            with self.subTest(script=script):
                self.assertIn(script, package["scripts"])


if __name__ == "__main__":
    unittest.main(verbosity=2)
