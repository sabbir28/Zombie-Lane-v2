# Offline Store & Legacy Payment Deprecation Guide

This document provides a comprehensive mapping of the ZombieLine codebase, explaining where legacy payment flows were located, how they were disabled, and where to look when making future updates or additions.

---

## Architecture Map: Where Things Live

| Feature / Subsystem | Primary File(s) | Role & Description |
| :--- | :--- | :--- |
| **Store & Market UI** | [WindowMarket.java](file:///E:/ZombieLine/app/src/main/java/com/dchoc/windows/WindowMarket.java) | Manages store tabs (Energy, Buildings, Farming, Weapons, Decorations, Coins, Cash) and populates local currency packages via `populateFreeProducts()`. |
| **Store Items & Buttons** | [HUDSlot.java](file:///E:/ZombieLine/app/src/main/java/com/dchoc/hud/HUDSlot.java) | Renders inventory/store slots, displays `[FREE]` title prefixes and `FREE!` button labels, and handles free claiming logic in `doAction()`. |
| **Out-of-Currency Popup** | [WindowOutOfCashCoins.java](file:///E:/ZombieLine/app/src/main/java/com/dchoc/windows/WindowOutOfCashCoins.java) | Pops up when players run out of cash/coins; clicking "Buy" now opens the Free Store tabs directly. |
| **Player Economy & Rewards** | [PlayerProfile.java](file:///E:/ZombieLine/app/src/main/java/com/dchoc/idead/player/PlayerProfile.java) | Provides methods to grant Cash (`addInAppPurchaseCash`), Coins (`addInAppPurchaseCoins`), Energy (`addEnergy`), Food (`addFood`), and inventory items. |
| **Google AIDL Billing** | [BillingService.java](file:///E:/ZombieLine/app/src/main/java/com/dchoc/BillingService.java), [IabHelper.java](file:///E:/ZombieLine/app/src/main/java/com/dchoc/Utils/IabHelper.java) | Legacy 2011 In-App Billing v1/v2/v3 services. Safely disabled to prevent `ServiceConnection` leaks and crashes on Android 14 (targetSdk 34). |
| **Third-Party SDKs** | [TapjoyWrapper.java](file:///E:/ZombieLine/app/src/main/java/com/dchoc/TapjoyWrapper.java), [FortumoPaymentManager.java](file:///E:/ZombieLine/app/src/main/java/com/dchoc/FortumoPaymentManager.java) | Deprecated ad and SMS payment wrappers guarded against NPEs and runtime crashes. |
| **Payment Message Handler** | [DCiDead.java](file:///E:/ZombieLine/app/src/main/java/com/dchoc/DCiDead.java) | Intercepts payment requests in `PaymentHandler` to prevent dead SDK execution. |

---

## How to Locate & Update Features

### 1. Modifying Store Items or Currency Packages
- **To change price labels or button text**: Look in [`HUDSlot.java`](file:///E:/ZombieLine/app/src/main/java/com/dchoc/hud/HUDSlot.java) under `getTextForButton()` and `applyTitleText()`.
- **To change what rewards are given when tapping store products**: Look in [`WindowMarket.java`](file:///E:/ZombieLine/app/src/main/java/com/dchoc/windows/WindowMarket.java) under `startPurchase()`.

### 2. Adding New Free Rewards
- Call [`PlayerProfile`](class://com.dchoc.idead.player.PlayerProfile) methods:
  - Cash: `PlayerProfile.addInAppPurchaseCash(amount)`
  - Coins: `PlayerProfile.addInAppPurchaseCoins(amount)`
  - Energy/Power: `PlayerProfile.addEnergy(amount, true)`
  - Food: `PlayerProfile.addFood(amount)`

### 3. Safety Best Practices for UI Windows
- Always null-check window lookups during initialization:
  ```java
  WindowMarket windowMarket = (WindowMarket) WindowManager.getWindow(22);
  if (windowMarket != null) {
      // Safe to interact with window
  }
  ```
