# 🏗️ DarkTune Architecture Document

## Overview

DarkTune is built using **Clean Architecture** combined with **Riverpod** for state management and **GoRouter** for declarative navigation. The platform separates business logic from UI rendering and network infrastructure.

---

## 📁 Directory Structure

```
lib/
├── core/
│   ├── api/                  # REST API Services (User, Song, Playlist, Notification, Analytics)
│   ├── audio/                # DarkTuneAudioHandler & AudioServiceManager background audio
│   ├── config/               # Environment & app constants (EnvConfig)
│   ├── constants/            # Animation durations, asset paths, layout tokens
│   ├── network/              # DioClient, ApiException, NetworkErrorHandler, Interceptors
│   ├── repositories/         # Core clean architecture repositories (Song, Artist, User)
│   ├── router/               # AppRouter, MainShellScreen, PageRouteTransitions
│   ├── storage/              # CacheManager Hive local storage
│   ├── theme/                # AppColors, AppTypography, AppTheme (Obsidian Neon Design System)
│   ├── widgets/              # GlassContainer, NeonButton, SkeletonLoader, DesktopSidebar, HoverGlassCard
│   └── core.dart             # Centralized barrel export
│
├── models/                   # Centralized immutable domain entities (SongModel, AlbumModel)
│
├── features/
│   ├── authentication/       # Login, Signup, Forgot Password, Welcome, Splash
│   ├── home/                 # Stitch Home Screen, Hero Cards, Trending Tiles
│   ├── search/               # Real-time search, voice search, category chips
│   ├── player/               # Mini Player, Full Player, Queue Drawer, Visualizer, Sleep Timer
│   ├── lyrics/               # Synchronized live lyrics engine, translations, Karaoke
│   ├── library/              # Liked Songs, Offline Downloads, Followed Artists, Saved Albums
│   ├── playlist/             # Playlist Detail, Editing, Pinning, Collaborative Links
│   ├── downloads/            # Storage usage gauge, Wi-Fi Only toggle, Active Queue
│   ├── profile/              # User Profile banner, Soundscape Stats Bento Grid, Achievements
│   └── settings/             # 10-Band Equalizer, Theme Mode, Language, Backup/Restore
│
└── main.dart                 # Application entry point & ProviderScope initialization
```

---

## 🔄 Layer Breakdown

### 1. Domain Layer (`domain/`)
- Contains pure Dart business entities (`SongModel`, `PlaylistModel`, `UserEntity`), value objects, enums, and repository interface contracts (`SongRepository`, `PlaylistRepository`).
- Zero dependencies on Flutter UI or external packages.

### 2. Data Layer (`data/`)
- Implements repository interfaces (`SongRepositoryImpl`, `PlaylistRepositoryImpl`).
- Interacts with remote data sources (`DioClient`, `ApiClient`, Supabase SDK) and local storage (`CacheManager` Hive box).

### 3. Presentation Layer (`presentation/`)
- Consists of Riverpod `StateNotifierProvider` classes (`PlayerNotifier`, `SettingsNotifier`, `ProfileNotifier`) managing immutable UI state objects.
- Renders responsive Flutter widgets using the **Stitch Obsidian Neon Design System** (`GlassContainer`, `NeonButton`, `SkeletonLoader`).

---

## 🌐 Network & Audio Pipeline

```
[UI Widget] ──> [Riverpod Notifier] ──> [Repository Implementation] ──> [ApiClient] ──> [Dio Client]
                                                                                            │
                                                                                    (Interceptors)
                                                                                            │
                                                                           ┌────────────────┴──────────────┐
                                                                           ▼                               ▼
                                                                  [AuthInterceptor]               [RetryInterceptor]
```

```
[UI Mini/Full Player] ──> [PlayerNotifier Stream] ──> [DarkTuneAudioHandler] ──> [just_audio AudioPlayer]
                                                               │
                                                     (BaseAudioHandler)
                                                               │
                                                    [OS MediaSession / Lock Screen]
```

---

## 🧪 Testing Guidelines

- **Unit Tests**: Located in `test/unit/`. Focus on repository implementations and Riverpod `StateNotifier` logic.
- **Widget Tests**: Located in `test/widget/`. Focus on reusable UI components (`GlassContainer`, `NeonButton`).
- **Golden Tests**: Located in `test/golden/`. Focus on visual layout stability.
