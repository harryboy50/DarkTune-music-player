# 🎵 DarkTune — "Feel Every Beat."

> **Production-Ready, High-Fidelity Music Streaming Platform built with Flutter, Riverpod, Clean Architecture, and the Stitch "Obsidian Neon" Design System.**

---

## ✨ Features & Modules

- **🎨 Obsidian Neon Design System**: True Black AMOLED void (`#000000`), Primary Neon Purple (`#A855F7`), Lavender accents (`#D8B4FE`), and 24px Glassmorphic blur panels.
- **🔐 Complete Authentication Flow**: Splash, Onboarding, Welcome, Login, Signup, Forgot Password, Social Auth, and Guest Login.
- **🎵 Interactive Stitch Home View**: AI Mix Hero Carousel, Recently Played tiles, Trending Tracks, Popular Artist circles, and Genre Cards.
- **🔍 Advanced Search Engine**: Real-time filtering, Recent search memory chips, Voice Search dialog, and Trending Search queries.
- **🎧 Ambient Music Player System**: Floating Mini Player, Vinyl Album Rotation (`AlbumRotationCard`), Audio Waveform Visualizer (`AudioVisualizerWidget`), Up Next Queue drawer, Sleep Timer modal, and Lossless Quality Selector (FLAC 24-bit/192kHz).
- **🎤 Synchronized Live Lyrics Engine**: Auto-scrolling lyrics, Multi-language toolbar (English, Devnagari Hindi, Roman Hindi), Behind-the-Track story annotations, and Karaoke sing-along overlay.
- **📚 Library & Folder Manager**: Gradient Liked Songs banner, Filter chips bar (`All`, `Playlists`, `Artists`, `Albums`, `Downloads`, `History`, `Folders`), Followed Artists, Saved Albums, and Custom Playlist Folders.
- **🎼 Playlist Management & Detail**: Cover & description header, Private/Public toggle, Pin playlist button, Collaborative link generator, and popup sort menu.
- **💾 Downloads & Offline Storage**: Storage gauge card with used vs. total space, Wi-Fi Only toggle, Audio Quality selector, and download task queue with Pause/Resume/Retry controls.
- **👤 User Profile & Listening Stats**: Soundscape Bento Grid (`42h listening time`, `Top Genre Synthwave`, `Global Rank #124`), Gamer Music Achievement cards, and VIP Hi-Fi Membership showcase.
- **⚙️ 10-Band Equalizer & Settings**: 10-Band frequency sliders (`31Hz` to `16kHz`), Presets (`Flat`, `Bass Boost`, `Vocal`, `Electronic`, `Rock`, `Custom`), Theme switcher (`AMOLED Dark`, `Obsidian Night`, `Midnight Purple`), Multi-language picker (`English`, `Hindi`, `Spanish`, `French`, `Japanese`), Backup & Restore JSON modal.
- **🌐 REST Network & Dio Layer**: Dio Client pipeline, Auth Interceptor, Logging Interceptor, Exponential Retry Interceptor, and `NetworkErrorHandler`.
- **📻 Background Audio Handler**: `DarkTuneAudioHandler` extending `BaseAudioHandler` for background playback notifications, lock screen MediaSession controls, and gapless queue playlists.
- **💻 Desktop & PWA Responsive Layout**: Desktop Sidebar navigation (screens ≥1000px), Keyboard Shortcuts (`Space`, `Arrows`, `Key F`), Standalone PWA manifest, and `MouseRegion` hover scale & glow effects.

---

## 🛠️ Tech Stack & Architecture

- **Framework**: Flutter 3.44+ (Stable) & Dart 3.12+ (Stable)
- **State Management**: Riverpod (`flutter_riverpod`)
- **Navigation**: GoRouter with `StatefulShellRoute.indexedStack` for persistent mini-player overlay
- **HTTP & REST API**: Dio (`dio`) with Custom Interceptors
- **Audio Engine**: `just_audio` & `audio_service`
- **Local Cache**: Hive (`hive_flutter`)
- **Design Paradigm**: Clean Architecture (Domain -> Data -> Presentation)

---

## 🚀 Quick Start Guide

### Prerequisites
- Flutter SDK (v3.19.0 or higher)
- Dart SDK (v3.3.0 or higher)

### Installation

```bash
# 1. Clone the repository
git clone https://github.com/your-username/stitch_dark_tune_music_platform.git
cd stitch_dark_tune_music_platform

# 2. Install dependencies
flutter pub get

# 3. Run static code analysis
flutter analyze

# 4. Run full test suite
flutter test

# 5. Launch app locally
flutter run -d chrome
```

### Production Build

```bash
# Build release web app
flutter build web --release
```

---

## 🧪 Testing Suite

Run all automated unit, widget, and golden UI tests:

```bash
flutter test
```

```
00:01 +7: All tests passed!
```

---

## 📄 License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.
