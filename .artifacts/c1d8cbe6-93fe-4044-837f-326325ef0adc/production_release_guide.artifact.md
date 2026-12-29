# Production Release & Developer Toggle Guide

This document outlines how to prepare ZombieLine for a public release, including how to toggle off developer sandbox features and verify stability.

---

## 1. Disabling the Developer Sandbox for Production Builds

If you want to hide the **"Developer Sandbox"** cheat menu from regular players in a production/release APK, you can wrap the button addition in [WindowSettings.java](file:///E:/ZombieLine/app/src/main/java/com/dchoc/windows/WindowSettings.java) inside a debug flag:

```java
// In WindowSettings.java constructor:
if (com.dchoc.idead.tuner.Tuner.DEBUG_MODE) {
    HUDButton buttonSandbox = new HUDButton(999, 0, 0, ResourceIDs.ANM_BUTTON_GREEN_LONG_IDLE);
    buttonSandbox.setText("Developer Sandbox");
    buttonSandbox.setPosition(...);
    this.mObjects.addObject(buttonSandbox);
}
```

---

## 2. Production Checklist

- **Offline Store**: Free Cash, Coins, Energy, and items remain enabled so players can fully enjoy the game without dead billing gateways.
- **Performance Caps**: Zombie spawn limit (max 100 active zombies) prevents lag and ANRs during large zombie hordes.
- **Time Guards**: Timer safeguards in `Timing.java` and `Time.java` protect against 40,000+ hour offline elapse bugs.
- **Backwards Compatibility**: Survivor profile setup gracefully prompts new players while leaving existing veteran players completely uninterrupted.
