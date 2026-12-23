#!/usr/bin/env python3
"""
Rebuild and sign the recovered Zombie Lane Apktool project into a working APK,
with optional modular feature overlays from `features/`.

Usage:
    python rebuild.py [--clean] [--no-sign] [--no-features] [--out NAME]
"""

from __future__ import annotations

import argparse
import json
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
APKTOOL_JAR = ROOT / "tools" / "apktool_2.12.1.jar"
SIGNER_JAR = ROOT / "tools" / "uber-apk-signer-1.3.0.jar"
FRAMEWORK_DIR = ROOT / "tools" / "framework"
SOURCE_PROJECT = ROOT / "recovered" / "fixed-apktool"
FEATURES_DIR = ROOT / "features"
STAGING_DIR = ROOT / "build" / "staging"
OUTPUT_DIR = ROOT / "output"
KEYSTORE_PATH = ROOT / "my-signing-key.jks"


def check_prerequisites() -> None:
    """Verify Java and required build tools exist."""
    if shutil.which("java") is None:
        sys.exit("Error: 'java' not found in PATH. Install Java 11+ and retry.")
    for required in (APKTOOL_JAR, SIGNER_JAR, SOURCE_PROJECT / "AndroidManifest.xml"):
        if not required.exists():
            sys.exit(f"Error: Missing required path: {required}")


def discover_enabled_features() -> list[Path]:
    """Return sorted list of enabled feature directories in `features/`."""
    if not FEATURES_DIR.exists():
        return []
    enabled: list[Path] = []
    for entry in sorted(FEATURES_DIR.iterdir()):
        if not entry.is_dir() or entry.name.startswith("_"):
            continue
        manifest = entry / "feature.json"
        if manifest.exists():
            try:
                data = json.loads(manifest.read_text(encoding="utf-8"))
                if not data.get("enabled", True):
                    continue
            except json.JSONDecodeError as exc:
                sys.exit(f"Error: Invalid JSON in {manifest}: {exc}")
        enabled.append(entry)
    return enabled


def apply_feature_overlays(target_dir: Path, features: list[Path]) -> None:
    """Overlay smali, res, and assets from enabled features onto target_dir."""
    for feature in features:
        print(f"  + Applying feature: {feature.name}")
        for sub in ("smali", "res", "assets"):
            src = feature / sub
            if src.exists():
                shutil.copytree(src, target_dir / sub, dirs_exist_ok=True)


def run_cmd(cmd: list[str], label: str) -> None:
    """Run a subprocess command and exit on failure."""
    print(f"==> {label}")
    result = subprocess.run(cmd, cwd=ROOT)
    if result.returncode != 0:
        sys.exit(f"Error: {label} failed with exit code {result.returncode}")


def main() -> None:
    parser = argparse.ArgumentParser(description="Rebuild Zombie Lane APK from recovered/fixed-apktool")
    parser.add_argument("--clean", action="store_true", help="Clean build/ and output/ before building")
    parser.add_argument("--no-sign", action="store_true", help="Skip zipalign and APK signing")
    parser.add_argument("--no-features", action="store_true", help="Ignore overlays in features/")
    parser.add_argument("--out", default="zombielane-rebuilt", help="Base name for output APK (default: zombielane-rebuilt)")
    args = parser.parse_args()

    check_prerequisites()

    if args.clean:
        for path in (ROOT / "build", OUTPUT_DIR, SOURCE_PROJECT / "build"):
            if path.exists():
                shutil.rmtree(path)

    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)

    features = [] if args.no_features else discover_enabled_features()
    if features:
        print(f"Preparing staging directory with {len(features)} feature(s)...")
        if STAGING_DIR.exists():
            shutil.rmtree(STAGING_DIR)
        shutil.copytree(SOURCE_PROJECT, STAGING_DIR)
        apply_feature_overlays(STAGING_DIR, features)
        build_target = STAGING_DIR
    else:
        build_target = SOURCE_PROJECT

    unsigned_apk = OUTPUT_DIR / f"{args.out}-unsigned.apk"
    run_cmd(
        [
            "java",
            "-jar",
            str(APKTOOL_JAR),
            "b",
            "-p",
            str(FRAMEWORK_DIR),
            str(build_target),
            "-o",
            str(unsigned_apk),
        ],
        "Building APK with Apktool",
    )

    if args.no_sign:
        print(f"\nDone (unsigned): {unsigned_apk}")
        return

    sign_cmd = [
        "java",
        "-jar",
        str(SIGNER_JAR),
        "-a",
        str(unsigned_apk),
        "-o",
        str(OUTPUT_DIR),
    ]
    if KEYSTORE_PATH.exists():
        print(f"Using keystore: {KEYSTORE_PATH.name}")
        sign_cmd.extend(["--ks", str(KEYSTORE_PATH)])

    run_cmd(sign_cmd, "Aligning and signing APK")
    print(f"\nDone! Signed APK is in: {OUTPUT_DIR}")


if __name__ == "__main__":
    main()
