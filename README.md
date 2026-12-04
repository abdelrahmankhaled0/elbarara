<div align="center">

<img src="assets/images/logo.png" alt="Al-Bararah logo" width="110" />

# البررة · Al-Bararah

**An Arabic-first Islamic companion app built with Flutter.**
Quran with tafsir and word meanings, prayer times with adhan reminders, Qibla compass,
azkar and hadith, Hijri calendar, zakat calculator and the 99 Names of Allah.

![Flutter](https://img.shields.io/badge/Flutter-Dart%203.14-02569B?logo=flutter&logoColor=white)
![State](https://img.shields.io/badge/State-Cubit%20(flutter__bloc)-0F5132)
![Localization](https://img.shields.io/badge/Locale-Arabic%20%7C%20English-C59B27)
![Themes](https://img.shields.io/badge/Theme-Light%20%26%20Dark-13221B)

</div>

---

## Screens

<p align="center">
  <img src="docs/screens/home.webp" width="19%" alt="Home" />
  <img src="docs/screens/quran.webp" width="19%" alt="Mushaf reading" />
  <img src="docs/screens/prayer.webp" width="19%" alt="Prayer times" />
  <img src="docs/screens/qibla.webp" width="19%" alt="Qibla compass" />
  <img src="docs/screens/zakat.webp" width="19%" alt="Zakat calculator" />
</p>

<p align="center"><sub>UI design previews: Home · Mushaf reading · Prayer times · Qibla · Zakat</sub></p>

## Features

| Module | What it does |
| --- | --- |
| **Home** | Hijri date and moon phase, next-prayer countdown, and a daily ayah, hadith, dua and Name of Allah with quick actions. |
| **Quran** | 114 surahs (Makki/Madani, ayah count, revelation order), Juz and reciters, full-text search, Mushaf page mode and verse-by-verse study mode, surah and ayah audio with a persistent mini player, auto-play of the next surah, and full lock-screen / notification controls (play/pause, next/previous surah, ±10s, seek bar). |
| **Ayah tools** | Switchable tafsir books, word-by-word root and morphology, and **mutashabihat** comparison with the differing words highlighted. |
| **Azkar & Hadith** | Duas by category with a repetition counter ring, hadith collections, search, and a reader that styles the chain of narration (sanad). |
| **Prayer times** | Location-based times, selectable calculation methods, monthly and Ramadan timetables, scheduled **adhan notifications** with an optional full adhan sound, and **azkar reminders** (morning, evening, sleep, after each prayer with a chosen delay, and custom reminders at any time of day) — all managed from a settings screen. |
| **Qibla** | Live compass with smoothing and true-north correction: turn the phone until the Kaaba reaches the fixed pointer. Works offline and shows a calibration hint when the sensor needs it. |
| **Hijri calendar** | Month grid, Islamic events, moon phases, upcoming new moons, and a Hijri ⇄ Gregorian converter. |
| **Zakat** | Live gold and silver prices, nisab check, wealth zakat, agricultural zakat (ushr) and an educational guide. |
| **Names** | The 99 Names of Allah with a reflection sheet, and a directory of Islamic names with origin and meaning. |

**Offline:** every screen that was opened before keeps working without internet (last saved data, up to 60 MB, with an "offline" banner), today's prayer times are taken from the saved month, and any surah can be **downloaded** with the button next to it to listen without internet. Downloads and saved data are managed from *التحميلات والتخزين* in the More tab.

Also: full **RTL** layout, Arabic and English localization, persisted light/dark theme, and skeleton loading states.

## Tech stack

| Area | Packages |
| --- | --- |
| State management | `flutter_bloc` (Cubit) |
| Networking | `dio`, `retrofit`, `json_serializable` |
| Dependency injection | `get_it` |
| Navigation | `go_router` |
| Localization | `easy_localization`, `intl` |
| Device services | `geolocator`, `geocoding`, `flutter_compass`, `just_audio`, `audio_service`, `flutter_local_notifications`, `timezone` |
| Storage | `shared_preferences`, `path_provider` (offline cache and audio downloads) |
| UI | `flutter_screenutil`, `skeletonizer`, `smooth_page_indicator`, `font_awesome_flutter` |
| Typography | Cairo (UI), Amiri (Quran, hadith, duas), Aref Ruqaa (brand) |

## Architecture

Feature-first structure. Each feature owns its data layer and its presentation layer
(`cubit/`, `screens/`, `widgets/`); shared code lives in `core/`.

```text
lib/
├── main.dart
├── core/
│   ├── injection/      # GetIt service locator
│   ├── router/         # go_router routes and navigation helpers
│   ├── services/       # WebService (Retrofit), audio, location, notifications, adhan scheduler, storage
│   ├── theme/          # ThemeCubit, light/dark themes
│   ├── utils/          # colors, fonts, Arabic normalizer, prayer helpers
│   └── widgets/        # AppCard, search field, skeletons, segmented tabs, retry widget
└── feature/
    ├── splash/  onboarding/  layout/  home/
    ├── quran/  azkar/  prayer_times/  qibla/
    ├── hijri_calendar/  zakat/  mutashabihat/
    └── asma_ul_husna/  islamic_names/  more/
        └── data/ · presentation/ (cubit, screens, widgets)
```

Data comes from a REST API ([Ummah API](https://ummahapi.com/)) through a single Retrofit
`WebService` (`lib/core/services/web_service.dart`) covering Quran, tafsir, hadith, duas,
prayer times, Qibla, zakat, names and Hijri endpoints.

## Getting started

**Requirements:** Flutter with Dart SDK `^3.14.0`, and an Android or iOS device/emulator.

```bash
git clone https://github.com/abdelrahmankhaled0/elbarara.git
cd elbarara
flutter pub get
flutter run
```

Generated files (`*.g.dart`) are committed. If you change a Retrofit service or a model, regenerate them:

```bash
dart run build_runner build --delete-conflicting-outputs
```

### Permissions (Android)

Internet, fine/coarse location (prayer times and Qibla), exact alarms and boot completed
(adhan reminders), and foreground media playback (Quran audio).

### Adhan sound

The app ships with Mishary Alafasi's adhan (taken from the unlicensed
[abodehq/Athan-MP3](https://github.com/abodehq/Athan-MP3) collection; make sure you are
allowed to distribute it before publishing, or replace it). To use another recording, put it at
`android/app/src/main/res/raw/adhan.mp3` (the file name must be exactly `adhan`)
and rebuild. If the file is missing, adhan notifications fall back to the default
notification sound and the "تشغيل صوت الأذان" option is hidden. Use a recording
you have the rights to distribute. On iOS the default notification sound is used.

### Religious content (needs review before release)
Some content ships inside the app as JSON so it is free and works offline:
- `assets/data/asma_ul_husna_ar.json` — short Arabic meaning + "أثر الاسم" for the 99 names, drafted from «تفسير أسماء الله الحسنى» (السعدي) and «فقه الأسماء الحسنى» (عبد الرزاق البدر).
- `assets/data/why_articles.json` — the «ليه؟» articles, citing only ayat and well-known authentic hadith with references.
- `assets/data/quran_topics.json` — topics with their ayat (text copied from the Quran API) and the tadabbur questions. Check that every ayah really fits its topic.

These files are marked `"status": "draft"`: have them reviewed by a trusted student of knowledge before publishing. Editing the JSON is enough, no code changes needed.

Tafsir al-Sa'di is loaded from the free quran.com API (`api.quran.com/api/v4/tafsirs/91/...`) and cached for offline use like the other tafsirs.

### Scholars and courses (دروس وكورسات)
The list lives in [`content/courses.json`](content/courses.json) and the app downloads it from
`https://raw.githubusercontent.com/abdelrahmankhaled0/elbarara/main/content/courses.json`
(free, no server). Edit it on `main` and users get the update the next time they open
the courses screen, without a new release. The last downloaded copy is saved for offline use.

- `scholars`: `id`, `name`, `title` (one line), `bio`, `channelUrl` (optional).
- `courses`: `id`, `title`, `scholarId`, `category` (one of `categories[].id`), `level`,
  `description`, `lessons` (`title` + `url`). Lessons open in YouTube/the browser.
- Only `https` links are accepted; lessons with bad links and courses with no valid lessons are skipped.
- Don't change a course `id` or reorder its lessons once published: progress is saved by lesson position.
- Keep the copy in `assets/data/courses.json` (used before the first download) in sync and raise
  `version` when you update it, so the newest copy wins.

Courses can have an empty `scholarId` when the presenter isn't listed yet. A lesson can be a
whole YouTube playlist link. Have the list reviewed by a trusted student of knowledge before publishing.

## Author

**Abdelrahman Khaled**, Flutter developer · [Portfolio](https://abdelrahman-khaled-dev.vercel.app) · [GitHub](https://github.com/abdelrahmankhaled0) · [LinkedIn](https://www.linkedin.com/in/3bdelra7man-khaled)
