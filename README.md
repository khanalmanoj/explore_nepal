# Explore Nepal (Flutter)

A tourist companion app for Nepal helping travelers discover destinations, choose the right hiking/trekking trail, inspect interactive Google Maps routes & elevation profiles, and stay safe at altitude.

## Features
- **Hiking Trails Explorer & Smart Trail Matcher**: Filter by difficulty, region, or search, plus an interactive **"Which Trail Should I Choose?"** wizard matching trip length, fitness level, comfortable max altitude, travel month, and vibe.
- **Nepal Destinations Guide**: Explore Kathmandu Valley, Pokhara, Chitwan National Park, Lumbini, Bandipur, Nagarkot, and Upper Mustang with nearby trail links.
- **Interactive Google Maps + Elevation Profile**: Terrain/Satellite/Road Google Maps with trail polylines, waypoint markers (acclimatization & health posts), bidirectional elevation scrubbing, and an offline **Topo Preview** toggle.
- **Altitude Safety (AMS), Seasons & Emergency SOS**:
  - One-tap emergency contacts (Nepal Tourist Police `1144`, Police `100`, Ambulance `102`, HRA, CIWEC).
  - Month-by-month Nepal weather & visibility calendar (Himalayas vs. Cities/Chitwan vs. Rain-shadow Mustang).
  - Lake Louise AMS symptom self-checker & acclimatization golden rules.
  - Interactive trekking permits & essentials packing checklist.

## Google Maps API Key Setup

1. Enable **Maps SDK for Android**, **Maps SDK for iOS**, and **Maps JavaScript API** (for web) in Google Cloud Console.
2. **Android**: Add your key to `android/local.properties` or pass it as an environment variable/Gradle property:
   ```properties
   MAPS_API_KEY=your_actual_google_maps_api_key
   ```
   (Configured via `manifestPlaceholders["MAPS_API_KEY"]` in `android/app/build.gradle.kts` and `android/app/src/main/AndroidManifest.xml`.)
3. **iOS**: Provide your key in `ios/Runner/AppDelegate.swift` via `GMSServices.provideAPIKey("YOUR_KEY")` after `import GoogleMaps`.
4. **Web**: Add `<script src="https://maps.googleapis.com/maps/api/js?key=YOUR_KEY"></script>` inside `web/index.html` `<head>`.

> **Tip:** You can also switch to **Topo Preview** directly on the Map tab to inspect trails and elevation profiles even without a Google Maps API key or network connection.

## Run & Test

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```
