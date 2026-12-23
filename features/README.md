# Modular Features (`features/`)

This directory lets developers add new features, mods, or fixes to Zombie Lane without directly cluttering `recovered/fixed-apktool/`.

## How it works

When you run `rebuild.py` (or `rebuild.bat`), it:
1. Scans `features/*/` (ignoring folders starting with `_`, such as `_template`).
2. Reads `feature.json` in each folder (if present) and checks `"enabled": true`.
3. Copies `recovered/fixed-apktool/` into `build/staging/` and overlays `smali/`, `res/`, and `assets/` from each enabled feature in alphabetical order.
4. Builds, zipaligns, and signs the final APK into `output/`.

## Creating a new feature

1. Copy `features/_template` to `features/my_feature`.
2. Edit `features/my_feature/feature.json`:
   ```json
   {
     "name": "My Feature",
     "version": "1.0.0",
     "description": "What this feature does",
     "enabled": true
   }
   ```
3. Add your modified or new files under:
   - `features/my_feature/smali/...` (e.g., `smali/com/digitalchocolate/zombielane/...`)
   - `features/my_feature/res/...` (layouts, strings, drawables)
   - `features/my_feature/assets/...` (game data, configs)
4. Run `rebuild.bat` (Windows) or `python3 rebuild.py` (macOS/Linux).
