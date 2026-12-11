# PDF Toolbox Android app (APK) - project wrapper

This folder contains a ready-to-wrap Android project for `D:\CODEs\Best Codes\PDF\pdf-toolbox.html`.

## What's inside
- `www/index.html` - your PDF Toolbox (copied from the attached HTML)
- `www/manifest.webmanifest`, `www/sw.js`, icons - PWA/app metadata
- `package.json`, `capacitor.config.json` - Capacitor Android wrapper config

## Important (this PC)
This PC does **not** have Android build tools installed (no Java/Gradle/Android SDK/Node/npm detected by the agent). 
So the APK cannot be compiled on this PC right now. You need a PC with:
- Node.js + npm
- Android Studio (Android SDK + platform tools)
- JDK 17 (Android Studio bundled JBR is fine)

## Build APK (on a PC with Android Studio)
1. Open terminal in this folder:
   `D:\CODEs\Best Codes\PDF\PDF-Toolbox-App`
2. Install deps:
   `npm install`
3. Add Android platform (first time):
   `npx cap add android`
4. Sync web files:
   `npx cap sync android`
5. Build debug APK:
   - Open Android Studio: `npx cap open android`
   - Then **Build > Build Bundle(s) / APK(s) > Build APK(s)**
   OR command line inside `android/`:
   `gradlew.bat assembleDebug`

APK output (debug):
`android\app\build\outputs\apk\debug\app-debug.apk`

## Install on your Android phone
- Copy `app-debug.apk` to phone and install (enable "Install unknown apps" for your file manager/browser).
- Or with USB debugging + adb:
  `adb install -r app-debug.apk`

## Notes about this PDF tool
- The app works offline for the built-in JS libraries (pdf.js/pdf-lib/jszip/xlsx are already embedded in the HTML).
- These external CDN features need internet unless you bundle them locally:
  - Word to PDF (`mammoth`, `html2canvas`, `jspdf`)
  - PowerPoint to PDF (`pptxgenjs` CDN script tag)
- File open/save uses normal browser file pickers inside the WebView.

## Quick no-build alternative
You can also copy `www/index.html` to phone and use Chrome > Add to Home screen.
