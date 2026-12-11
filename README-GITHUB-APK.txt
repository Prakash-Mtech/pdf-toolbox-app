Build APK using GitHub (no Android Studio / Node needed on your PC)

1. Sign in to GitHub: https://github.com (use prakash.2022.mtech@gmail.com)
2. Create a new repository (e.g. pdf-toolbox-app). Can be Private.
3. Upload ALL files from this folder into the repo:
   D:\CODEs\Best Codes\PDF\PDF-Toolbox-App
   (include the .github folder)
4. On GitHub, open the repo > Actions tab.
5. Click "Build Android APK" workflow > "Run workflow" (or push to main).
6. Wait for the green check.
7. Open the workflow run > Artifacts > download "pdf-toolbox-debug-apk".
8. Extract the zip and install `app-debug.apk` on your Android phone.
   (Enable "Install unknown apps" if prompted.)

Notes:
- This builds a debug APK (for personal use/testing).
- If Actions is disabled on first upload, enable it in repo Settings/Actions.
- Do NOT share your password. If you need me to automate git push, provide a GitHub Personal Access Token (PAT) instead of your password.