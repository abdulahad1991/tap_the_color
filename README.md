# Tap the Color

A fast-paced Stroop effect reaction game. A color word appears on screen in a different ink color — you must tap the button matching the INK COLOR, not the word text. Gets faster with every correct answer.

---

## How to Run

```bash
cd tap_the_color
flutter pub get
flutter run
```

Requires Flutter 3.x and a connected device or emulator.

---

## Before Publishing — Swap AdMob IDs

1. **AndroidManifest.xml** — replace `[YOUR_ADMOB_APP_ID]`:
   ```xml
   android:value="ca-app-pub-XXXXXXXXXXXXXXXX~XXXXXXXXXX"
   ```

2. **lib/services/ad_service.dart** — replace the three test unit IDs:
   ```dart
   static const String _bannerAdUnitId      = 'ca-app-pub-XXXX/XXXX';
   static const String _interstitialAdUnitId = 'ca-app-pub-XXXX/XXXX';
   static const String _rewardedAdUnitId     = 'ca-app-pub-XXXX/XXXX';
   ```

3. **lib/screens/settings_screen.dart** — replace `YOUR_APP_STORE_ID`.

---

## Play Store Listing

**Title:** Tap the Color

**Short Description (80 chars):**
Stroop effect color challenge — tap the INK color, not the word! How fast?

**Full Description:**
Your brain wants to read the word. Your eyes see the color. Which wins?

Tap the Color is based on the famous Stroop Effect — a classic psychological test that challenges your ability to process conflicting information. It sounds simple. It's surprisingly hard.

How to play:
1. A color word appears on screen (e.g. the word "BLUE")
2. The word is written in a DIFFERENT ink color (e.g. red ink)
3. Tap the button for the INK COLOR — not what the word says
4. Get it right and the next round starts faster
5. Wrong tap = game over!

Features:
• 8 colors: Red, Blue, Green, Yellow, Purple, Orange, Pink, Cyan
• Speed increases with every correct answer
• Timer counts down — react before time runs out
• High score saved between sessions
• Visual feedback animations
• Material 3 design with full dark mode
• 100% offline

How high can you score before your brain short-circuits?

---

## App Icon Description (for designer)

The word "RED" written in bold blue letters, with a coloured circle or dot in the background representing the correct tap. Use a split-colour or gradient treatment to visually convey the conflict/confusion concept. Background: vibrant red (#E53935). The icon should be bold and immediately grab attention. Rounded square format (512×512px).
