#!/usr/bin/env python3
"""Write a metadata-only CSV catalog for entries in an APK ZIP archive."""

import argparse
import csv
import hashlib
import sys
import zipfile
from pathlib import Path
from typing import Dict, Iterable, TextIO


FIELDNAMES = ("path", "category", "size_bytes", "sha256")


def classify(path: str) -> str:
    if path.startswith("assets/bundle_"):
        return "game-bundle"
    if path.startswith("assets/"):
        return "asset"
    if path.startswith("res/") or path.startswith("fortumo_res/"):
        return "android-resource"
    if path.endswith(".dex"):
        return "dalvik-bytecode"
    if path == "AndroidManifest.xml":
        return "manifest"
    if path == "resources.arsc":
        return "resource-table"
    if path.startswith("META-INF/"):
        return "signature-metadata"
    return "other"


def inventory(apk_path: Path) -> Iterable[Dict[str, object]]:
    with zipfile.ZipFile(apk_path) as archive:
        for info in archive.infolist():
            if info.is_dir():
                continue
            digest = hashlib.sha256()
            with archive.open(info) as entry:
                for chunk in iter(lambda: entry.read(1024 * 1024), b""):
                    digest.update(chunk)
            yield {
                "path": info.filename,
                "category": classify(info.filename),
                "size_bytes": info.file_size,
                "sha256": digest.hexdigest(),
            }


def write_catalog(apk_path: Path, output: TextIO) -> int:
    writer = csv.DictWriter(output, fieldnames=FIELDNAMES, lineterminator="\n")
    writer.writeheader()
    count = 0
    for row in inventory(apk_path):
        writer.writerow(row)
        count += 1
    return count


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("apk", type=Path, help="APK file to inventory")
    parser.add_argument(
        "--output",
        type=Path,
        help="CSV output path (defaults to standard output)",
    )
    args = parser.parse_args()

    if args.output is None:
        write_catalog(args.apk, sys.stdout)
    else:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        with args.output.open("w", newline="", encoding="utf-8") as output:
            count = write_catalog(args.apk, output)
        print("Wrote %d APK entries to %s" % (count, args.output))


if __name__ == "__main__":
    main()
