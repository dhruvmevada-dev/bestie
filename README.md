# 💙 My Best Friend App — Redesigned

A beautiful deep-blue dark themed Flutter app for Khushboo's Best Friend Day!

---

## 🖼️ How to Add Your Photos

The app has **image placeholders** everywhere. Replace them with your real photos in 3 easy steps:

### Step 1 — Create the images folder
```
your_project/
  assets/
    images/          ← create this folder
    friendship_data.json
```

### Step 2 — Add your photos with these exact names

| File name | Where it appears |
|-----------|-----------------|
| `profile.jpg` | Home screen — your friend's photo |
| `timeline_header.jpg` | Top of Timeline screen |
| `timeline_1.jpg` | Timeline: "The Beginning" event |
| `timeline_2.jpg` | Timeline: "Research Paper Saga" event |
| `timeline_3.jpg` | Timeline: "Late Night Pep Talks" event |
| `timeline_4.jpg` | Timeline: "Midnight Philosopher" event |
| `timeline_5.jpg` | Timeline: "Guilty Pizza Moment" event |
| `timeline_6.jpg` | Timeline: "Exam Season Survivors" event |
| `timeline_7.jpg` | Timeline: "1 AM Conversations" event |
| `memories_hero.jpg` | Top of Memories screen (big hero photo) |
| `memory_1.jpg` | Memory: "The 21 Papers Download" |
| `memory_2.jpg` | Memory: "Perfecting the Ma'am Reply" |
| `memory_3.jpg` | Memory: "I'm More Entertaining Than Movies" |
| `memory_4.jpg` | Memory: "The Pizza Guilt Trip" |
| `memory_5.jpg` | Memory: "Jode J Suishu" |
| `memory_6.jpg` | Memory: "Tameta Nu Shak Rotli" |
| `memory_7.jpg` | Memory: "Eeww, Stop Being Formal" |
| `certificate_photo.jpg` | Certificate screen — her photo |

### Step 3 — Uncomment the Image.asset lines

In each screen file, find the comment:
```dart
// ── REPLACE THIS with: Image.asset(assetPath, ...) once you add your images ──
```

In `shared_widgets.dart`, replace the `_PlaceholderImage(...)` widget with:
```dart
Image.asset(
  assetPath,
  height: height,
  width: double.infinity,
  fit: fit,
),
```

In `home_screen.dart` (`_ProfileImage` widget), replace the `Container(...)` with:
```dart
Image.asset('assets/images/profile.png', fit: BoxFit.cover),
```

---

## 📦 Dependencies

```yaml
google_fonts: ^6.2.1
flutter_animate: ^4.5.0
```

Run: `flutter pub get`

---

## 🎨 Theme Colors

| Color | Usage | Hex |
|-------|-------|-----|
| Sky Blue | Primary accent, borders | `#38BDF8` |
| Indigo | Secondary, gradients | `#818CF8` |
| Mint | Success, teal accents | `#6EE7B7` |
| Pink | Memories, moments | `#F472B6` |
| Amber | Certificate, special | `#FBBF24` |
| Violet | Reasons, flip cards | `#A78BFA` |

---

## 📁 Folder Structure

```
lib/
  main.dart
  models/
    models.dart
  screens/
    home_screen.dart
    timeline_screen.dart
    memories_screen.dart
    reasons_screen.dart
    report_card_screen.dart
    certificate_screen.dart
    shayari_screen.dart
  services/
    data_service.dart
  utils/
    app_theme.dart
    shared_widgets.dart        ← image placeholders & shared UI
assets/
  friendship_data.json
  images/                      ← add your photos here!
```

---

Made with 💙 for Khushboo Mistry
