# Dependency report

## Embedded components observed

Package names, classes, manifest declarations, and resources in the APK indicate these embedded components:

| Component | Evidence | Current status / caveat |
|---|---|---|
| Android support library v4 | `android.support.v4` classes | Legacy compatibility code |
| Facebook SDK | `com.facebook`, manifest login activity and app-ID resource reference | Social service depends on external platform/API configuration |
| Flurry | `com.flurry`, fullscreen activity | Analytics/ad-era integration; service viability not tested |
| PayPal Mobile | `com.paypal.android.MEP` | Payment integration; do not assume operational |
| Fortumo | `com.fortumo`, `fortumo_res/` | Payment SDK; seven bundled SQL migration scripts |
| Google Play billing | `com.android.vending.billing`, billing service classes | Legacy billing implementation |
| Tapjoy | `com.tapjoy` and DChoc wrapper | Offerwall/ad service; viability not tested |
| Transpera | Video-ad intent and SDK classes | Ad service appears obsolete |
| AllJoyn | `org.alljoyn` classes and DChoc multiplayer bridge | No native libraries in examined APK; kit identifies local multiplayer as removed |
| Bouncy Castle | `org.bouncycastle` classes | Bundled cryptographic library; version/license audit needed |
| Mascot Capsule / Micro3D | `com.mascotcapsule.micro3d` | Runtime role not established |
| Apache HTTP legacy | Optional manifest `uses-library` and shaded classes | Needed by legacy networking paths |

This is presence evidence, not proof each SDK is active in normal gameplay. Source-level licenses and exact versions were not recovered. The MIT license at repository root does not cover these SDKs or Zombie Lane content. Before any redistribution, identify and satisfy each relevant license and remove credentials/service identifiers only through a deliberate, verified change.

## Build and inspection tools

- Python 3.8+ and Java 11+ are required by the existing build kit.
- Apktool 2.12.1 decodes and assembles; its pinned JAR and framework APK are in `tools/`.
- Uber APK Signer 1.3.0 aligns and signs; its pinned JAR is in `tools/`.
- JADX 1.5.7 was downloaded from the official release for this inspection and run from `/tmp`; it is not a project dependency.
- This repository does not currently use Gradle, the Android Gradle Plugin, or Android SDK build-tools for its APK patch workflow.
