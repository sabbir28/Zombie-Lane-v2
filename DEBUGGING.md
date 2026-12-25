# Debugging & Testing Guide — Zombie Lane (v1.0.34)

## 1. Build Configurations
- **Debug**: `gradle assembleDebug --stacktrace` (debuggable, fast iteration)
- **Release**: `gradle assembleRelease --stacktrace` (signed with `app/release.jks`, alias `zombielane`)
- **CI/CD**: `.github/workflows/android.yml` builds `assembleRelease` on every push to `main` and publishes the signed APK to **GitHub Releases**.

## 2. APK Installation & Launch (`adb`)
```powershell
# Install signed release APK
adb install -r app-release.apk

# Launch main activity
adb shell am start -n com.dchoc/com.dchoc.DCiDead

# Capture crash logs (Java + native)
adb logcat -c
adb logcat *:E AndroidRuntime:E DEBUG:E
```

## 3. Crash Reproduction Checklist
1. Clear logcat (`adb logcat -c`).
2. Launch `com.dchoc.DCiDead` and reproduce the issue.
3. Save logcat output (`adb logcat -d > crash.log`).
4. Record device details below.

## 4. Compatibility Test Report Template
| Field | Value |
| :--- | :--- |
| **Android Version** | *(Not yet executed)* |
| **API Level** | |
| **Device Model** | |
| **CPU Architecture** | |
| **Available RAM** | |
| **GPU** | |
| **Build Version** | `1.0.34` (`10340`) |
| **Test Result** | |
| **Crash Details** | |
