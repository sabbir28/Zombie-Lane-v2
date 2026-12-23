import csv
import hashlib
import tempfile
import unittest
import zipfile
from io import StringIO
from pathlib import Path

from tools.apk_extraction.catalog import classify, write_catalog


class CatalogTests(unittest.TestCase):
    def test_classifies_game_bundles_and_unrecognized_entries(self):
        self.assertEqual(classify("assets/bundle_7/1.png"), "game-bundle")
        self.assertEqual(classify("assets/r1"), "asset")
        self.assertEqual(classify("classes.dex"), "dalvik-bytecode")
        self.assertEqual(classify("unknown/payload"), "other")

    def test_catalog_lists_files_with_content_hashes_and_skips_directories(self):
        payload = b"sprite bytes"
        with tempfile.TemporaryDirectory() as temp_dir:
            apk = Path(temp_dir) / "fixture.apk"
            with zipfile.ZipFile(apk, "w") as archive:
                archive.writestr("assets/bundle_7/", b"")
                archive.writestr("assets/bundle_7/1.png", payload)
                archive.writestr("classes.dex", b"dex")

            output = StringIO()
            count = write_catalog(apk, output)
            rows = list(csv.DictReader(output.getvalue().splitlines()))

        self.assertEqual(count, 2)
        self.assertEqual([row["path"] for row in rows], [
            "assets/bundle_7/1.png",
            "classes.dex",
        ])
        self.assertEqual(rows[0]["category"], "game-bundle")
        self.assertEqual(rows[0]["size_bytes"], str(len(payload)))
        self.assertEqual(rows[0]["sha256"], hashlib.sha256(payload).hexdigest())


if __name__ == "__main__":
    unittest.main()
