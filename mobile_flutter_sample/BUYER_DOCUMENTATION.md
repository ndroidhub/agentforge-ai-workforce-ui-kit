# AgentForge OS — Autonomous AI Agent & Workflow Orchestrator Studio
**Author:** NdroidHub Studio (`@ndroidhub`)  
**Support Email:** `ndroidhub@tuta.io`  
**Package Identifier:** `com.ndroidhub.agentforge_os`  
**GitHub:** `https://github.com/ndroidhub/agentforge-ai-workforce-ui-kit`  
**Gumroad:** `https://ndroidhub.gumroad.com/l/agentforge-ai-workforce-ui-kit`

---

## 1. Environment Setup & Installation
### Flutter 3.x UI Kit
1. Ensure **Flutter SDK 3.2+** and **Dart 3.2+** are installed (`flutter doctor`).
2. Navigate to the project root and fetch dependencies:
   ```bash
   flutter pub get
   dart analyze
   flutter test
   flutter run
   ```

### React + Tailwind CSS Kit
1. Ensure **Node.js 18+** is installed.
2. Start the preview server for 1440×900 widescreen routes (`/preview/D001`–`/preview/D050`):
   ```bash
   cd react_tailwind_kit
   npm install
   npm run dev
   ```

---

## 2. Configuration & Basic Usage
- **Entrypoint:** `lib/main.dart` wraps `MaterialApp(home: _WebShowcaseHome(...))` with a nested `Navigator`, interactive Mobile (`412×850`) ↔ Widescreen Desktop (`1440×900`) viewport switcher, Light/Dark mode toggle, and Batch/Screen dropdowns.
- **Mobile Screens:** `lib/screens/batch_01/` (`001–050`, 390×844).
- **Desktop Screens:** `lib/desktop_screens/batch_01/` (`D001–D050`, 1440×900) and `react_tailwind_kit/src/screens/batch_01/`.
- **Offline Guide:** Open `documentation/index.html` in any browser for offline documentation.

---

## 3. Changing App Identifiers
### Android (`applicationId`)
Open `android/app/build.gradle.kts` (or `build.gradle`) and replace `com.ndroidhub.agentforge_os` with your reverse-domain identifier:
```kotlin
defaultConfig {
    applicationId = "com.yourcompany.agentforge"
}
```

### iOS (`PRODUCT_BUNDLE_IDENTIFIER`)
1. Open `ios/Runner.xcodeproj` in Xcode.
2. Select **Runner -> Targets -> Runner -> Signing & Capabilities**.
3. Update **Bundle Identifier** (`PRODUCT_BUNDLE_IDENTIFIER`) from `com.ndroidhub.agentforgeOs` to `com.yourcompany.agentforge`.

---

## 4. Customizing Launcher Branding & Icons
1. **App Display Name:**
   - Android: Update `android:label` in `android/app/src/main/AndroidManifest.xml`.
   - iOS: Update `CFBundleDisplayName` in `ios/Runner/Info.plist`.
2. **Launcher Icons:** Replace `assets/icon/app_icon.png` (1024×1024px) or update Android `mipmap-*` and iOS `AppIcon.appiconset`.

---

## 5. Theme & Color Customization
All design tokens live in `lib/theme/agentforge_theme.dart`, `react_tailwind_kit/tailwind.config.js`, and `figma_design_kit/design_tokens.json`:
- **Dark Mode:** Canvas `#05050A`, Surface `#0E101D`, Elevated `#16192E`, Primary `#4F7DF3`, Accent `#E13B5A`, Success `#10B981`, Warning `#F59E0B`, Ink `#F4F5F8`, Muted `#9CA3AF`, Border `#232742`.
- **Light Mode:** Canvas `#F7F8FC`, Surface `#FFFFFF`, Elevated `#EEF1F8`, Primary `#255FBA`, Accent `#C1311D`, Success `#059669`, Warning `#D97706`, Ink `#0B0D17`, Muted `#52586B`, Border `#DCE1EE`.

---

## 6. Signing & Building a Release Build
### Android Release AAB / APK (JKS Keytool)
```bash
keytool -genkey -v -keystore ~/agentforge-release.jks -keyalg RSA -keysize 2048 -validity 10000 -alias agentforge
flutter build appbundle --release
```

### iOS Release IPA
```bash
flutter build ipa --release
```

---

## Support
For commercial licensing or integration support, contact **NdroidHub Studio** at **ndroidhub@tuta.io**.
