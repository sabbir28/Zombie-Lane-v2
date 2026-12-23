# Asset catalog

The examined fixed APK contains 1,469 non-directory ZIP entries (45,836,430 uncompressed bytes). Of these, 1,214 entries (33,579,385 bytes) are under `assets/`.

| Group | Count / format | Notes |
|---|---:|---|
| Numbered game bundles | 537 directories | Named `assets/bundle_<id>/`; mostly opaque numeric IDs |
| Bundle PNGs | 669 | Images are stored as numbered PNGs inside bundles |
| Bundle metadata | Typically `0` | Binary files; not decoded into named sprites or animation timelines |
| Other top-level game assets | 8 files | `l0_0` through `l4_0`, `p`, `56`, and `r1`; semantics not inferred from filenames |
| Android resource PNGs | 108 | Under `res/`; includes UI/library graphics |
| Audio | 47 WAV + 2 MP3 | Under `res/raw/`, named `sound_file_*` |
| Android resources | 73 XML entries | Includes layouts and drawable XML |
| Fortumo resource SQL | 7 files | Database scripts packaged with the payment SDK; not identified as game level data |

No loose TTF/OTF fonts or clearly named map/level files were found in the archive. Game classes do include scene and level loaders, but this inspection did not establish the binary bundle format or map contents. Do not rename or convert bundle members based on guesses; preserve them byte-for-byte for experiments.

## Generate a per-entry inventory

The repository's standard-library-only tool emits a CSV containing each ZIP path, category, uncompressed size, and SHA-256:

```sh
python3 tools/apk_extraction/catalog.py /path/to/zombielane-fixed.apk \
  --output recovered/asset-catalog.csv
```

Use your licensed APK copy as input. The analyzed fixed APK is no longer tracked in this repository. The CSV is metadata only; it does not extract or redistribute asset contents. This working copy has the full Apktool extraction at `recovered/fixed-apktool/`, ignored by Git; other contributors must decode their own authorized copy.

## Rights

The APK includes proprietary game art, audio, and other resources. This catalog is descriptive metadata; it does not grant rights to publish or redistribute any asset. The project keeps extracted content local and excludes it from tracked files.
