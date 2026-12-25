# Zombie Lane (Modern Android Revival)

Reviving and modernizing **Zombie Lane**—originally a 2010/2011 Digital Chocolate J2ME-on-Android (OpenGL ES 1.1) game—so it builds cleanly on modern Gradle (`compileSdk 34` / `targetSdk 34`) and runs on modern Android devices.

---

## What Has Been Fixed & Modernized

### 1. Asset, Storage & PNG Modernization
- **`AndroidAssetLoader`** (`com.dchoc.toolkit`): Replaced legacy classpath `getResourceAsStream(...)` calls in `Toolkit` and `OGLTexture` with Android `AssetManager.open(...)` so all 537 `assets/bundle_*/*.png` sprite sheets, `r1`, `res.bin`, and `l0_0`–`l4_0` load reliably.
- **`AndroidStorage`** (`com.dchoc.toolkit`): Replaced J2ME `javax.microedition.rms.RecordStore` with Android internal file storage (`openFileInput` / `openFileOutput`).
- **`PngEncoder`** (`com.dchoc.spriteobject`): Extracted from `DavinciUtilities` and replaced the 2010 manual PNG chunk/CRC32/Adler32 builder with `android.graphics.Bitmap.compress(PNG)`.

### 2. JADX Decompiler Infinite-Loop & Crash Fixes
Fixed 9 decompilation bugs that caused white screens, loading freezes, and `OutOfMemoryError`:
- `Tuner.init()` — `RID_CSV_BINARY_LEVELS` / `COMBOMETER` re-opened inside `while (true)`
- `ItemManager.loadData()` — 15 nested `Toolkit.getResourceByteArray(...)` loops
- `SpawningManager.init()` — 2 nested `getResourceByteArray(...)` loops
- `MissionManager.loadData()` — 6 nested `getResourceByteArray(...)` loops
- `MissionManager.updateNewMissions()` — missing `break;` inside `while (true)` (froze on Frame #1)
- `DavinciUtilities.modRefCounters()` — missing `break;` when index `< 0`
- `SceneLoader.load()` — empty `catch (EOFException)` inside `while (true)`
- `ImageFont.<init>()` — missing `break;` and outer counter decrement
- `FlowProcessor.activateNextState()` — `ArrayIndexOutOfBoundsException: index=-1` in mangled `do-while`

### 3. Modern Android Compatibility & Cleanup
- Fixed `DCiDead` static `Handler` initializers to bind to `Looper.getMainLooper()`.
- Added Android 12+ `PendingIntent.FLAG_IMMUTABLE` and null-safe `Context` handling in `LocalNotificationManager` and `FileWrapper`.
- Added no-op `AMagicBox` and null guards in `TapjoyWrapper`, `WindowOutOfCashCoins`, `AndroidAudioManager`, and `Game.doDraw`.
- Skipped the missing iOS `intro_iphone.mov` video at `load(99)` so the game enters gameplay directly.
- Removed the injected third-party `dlmod.com` modder popup (`Utils2`).
- Split oversized classes (`PngEncoder`, `GameNotificationHelper`, `GameSaveHelper`) and cleaned up decompiled variable names in `touch`, `spawning`, and `player` packages.
- Added an experimental **libGDX** foundation (`com.dchoc.gdx` + `GdxOGLBackend`) for future OpenGL ES 2.0/3.0 migration.

---

## Developer Roadmap: What Should Come Next

1. **True Offline-First Mode & Dead SDK Removal**
   - Strip or stub out dead 2011 backend servlets (`CreateNewSession`, `UpdateAccountInformation`, `VisitNeighbor`) and legacy SDKs (Flurry, Tapjoy, AllJoyn, Fortumo, PayPal, Facebook SDK 3.23.1) so there are zero background network retries or native `.so` warnings.
2. **Finish the OpenGL ES 2.0/3.0 (libGDX) Renderer Migration**
   - Modern Android GPUs are gradually phasing out OpenGL ES 1.1 (`GL11`). Completing the `GdxOGLBackend` bridge and replacing `DCRenderer` / `MIDP2RenderingPlatform` with libGDX `SpriteBatch` will future-proof rendering and improve frame pacing.
3. **Modern Screen Aspect Ratios & Safe Areas**
   - Update `Camera` bounds, `HUD` anchoring, and `TouchManager` coordinate scaling for modern 19.5:9 / 20:9 displays and display cutouts (replacing 2011 800×480 / 960×540 assumptions).
4. **Continue Modularizing 1,000+ Line Classes**
   - Break down the remaining monolithic classes (`DCiDead.java`, `MenuObject.java`, `MIDP2RenderingPlatform.java`, `IsometricScene.java`, `Toolkit.java`) into smaller, testable components.
5. **Gradle & Dependency Modernization**
   - Raise `minSdk` to 21+, remove `useLibrary 'org.apache.http.legacy'`, replace `java.util.Vector`/`Hashtable` with modern collections, and add automated unit tests for `SceneLoader`, `MissionManager`, and `Tuner`.
