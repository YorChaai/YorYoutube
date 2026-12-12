# Graph Report - youtube  (2026-12-12)

## Corpus Check
- 33 files · ~733,258 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 30 file(s) not represented in the graph (top: .bat 7, .xml 7, (none) 6)

## Summary
- 882 nodes · 1311 edges · 58 communities (29 shown, 29 thin omitted)
- Extraction: 98% EXTRACTED · 2% INFERRED · 0% AMBIGUOUS · INFERRED: 26 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `f0f40921`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Flutter App UI Core
- test_app.py
- SQLite DB & Sync Logic
- upsert_channel
- youtube_sync.py
- Flutter Windows Host View
- 🏛️ ARSITEKTUR ISI SETIAP MODUL (STRUKTUR 5 PILAR ADAPTIF)
- main.py
- Win32 Window Lifecycle
- Custom Dialogs & Hold Menus
- list_channels
- prepare_usb_sync_bridge
- Flutter Plugin Registrant
- youtube_webview_page.dart
- Android MainActivity Host
- Frontend Docs Stub
- db.py
- YouTube Handle Metadata
- 3. Urutan Pengujian Lintas Tool (General Checklist)
- lifespan
- Android Gradle Settings
- Nullable DateTime Type
- test_refresh_falls_back_to_web_tabs_when_rss_returns_404
- test_search_and_cache_marks_failed_short_probe_unchecked
- test_shorts_excluded_by_format_and_under_60s_regular_kept
- test_fallback_refresh_fails_closed_when_short_probe_errors
- _TestHttpResponse
- MainActivity.kt
- _FastScrollbarTrack
- _TestBackendHttpClient
- _TestHttpHeaders
- _TestHttpRequest
- test_live_channel_search_returns_unfollowed_channels_without_caching
- test_live_streaming_detection_and_refresh_cleanup
- test_live_uulv_xml_parses_real_updated_tag_and_zero_duration_transition
- perbandingan_notion_vs_yor_follower_8456c823.md
- promt kutip.md
- get_setting
- Yorpersonal YouTube Subscriptions Hub
- frontend
- Aturan Kerja Proyek YorYoutube
- set_setting
- brave_launcher_io.dart
- purge_existing_shorts
- test_purge_existing_shorts_endpoint_preserves_regular_short_videos
- BaseModel
- test_sync_channel_videos_custom_range_cap_100_and_preserves_old
- post
- _get_permanent_limits
- test_usb_prepare_endpoint_sets_adb_reverse
- build

## God Nodes (most connected - your core abstractions)
1. `get_conn()` - 32 edges
2. `list_channels()` - 21 edges
3. `sync_channel_videos()` - 21 edges
4. `Win32Window` - 21 edges
5. `upsert_channel()` - 20 edges
6. `refresh_all_channels_comprehensive()` - 16 edges
7. `get_setting()` - 14 edges
8. `query_videos()` - 14 edges
9. `upsert_videos()` - 13 edges
10. `_run_background_refresh()` - 13 edges

## Surprising Connections (you probably didn't know these)
- `Tahap 2 — Unit & Backend API Test (`pytest` / `unittest` / `vitest`)` --references--> `lifespan()`  [INFERRED]
  DEBUG_AND_AUDIT_PLAYBOOK.md → backend/main.py
- `test_default_state_limit_and_hide_filter()` --calls--> `get_conn()`  [EXTRACTED]
  backend/test_app.py → backend/db.py
- `wWinMain()` --calls--> `CreateAndAttachConsole()`  [INFERRED]
  frontend/windows/runner/main.cpp → frontend/windows/runner/utils.cpp
- `get_videos()` --calls--> `get_conn()`  [EXTRACTED]
  backend/main.py → backend/db.py
- `test_search_and_cache_marks_failed_short_probe_unchecked()` --calls--> `get_conn()`  [EXTRACTED]
  backend/test_app.py → backend/db.py

## Import Cycles
- None detected.

## Communities (58 total, 29 thin omitted)

### Community 0 - "Flutter App UI Core"
Cohesion: 0.01
Nodes (294): accentColor, activeBgColor, _activeDayFocusListener, _activeDurationThumb, apiKeyPreview, _applyLocalFilterAndPagination, _applyPeriodChoice, _applySyncDataString (+286 more)

### Community 2 - "SQLite DB & Sync Logic"
Cohesion: 0.05
Nodes (27): add, addStream, bufferOutput, _bytes, close, compressionState, contentLength, encoding (+19 more)

### Community 3 - "upsert_channel"
Cohesion: 0.14
Nodes (14): clear_demo_data(), duration_to_seconds(), get_conn(), init_db(), seed_demo_if_empty(), set_channel_hidden(), upsert_channel(), upsert_videos() (+6 more)

### Community 4 - "youtube_sync.py"
Cohesion: 0.11
Nodes (18): mark_videos_not_live(), _extract_web_tab_videos(), _extract_yt_initial_data(), _fetch_playlist_items_ids(), fetch_single_video_live(), _fetch_web_tab_videos(), _is_youtube_short(), parse_iso_duration() (+10 more)

### Community 5 - "Flutter Windows Host View"
Cohesion: 0.14
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 6 - "🏛️ ARSITEKTUR ISI SETIAP MODUL (STRUKTUR 5 PILAR ADAPTIF)"
Cohesion: 0.14
Nodes (13): 1. Banner & Navigasi Modul, 2. Teks Narasi Lengkap (Penulisan Ulang Utuh & Mengalir), 3. Poin-Poin Analisis Mendalam & Terstruktur, 4. Prosedur, Visualisasi Alur, & Diagram Logika, 5. Toolkit Aksi, Template Siap Pakai, & Glosarium, 🏛️ ARSITEKTUR ISI SETIAP MODUL (STRUKTUR 5 PILAR ADAPTIF), Informasi tambahan yang tersirat dalam teks (OPSIONAL, pisahkan dari hasil utama, dan WAJIB tetap berbasis kutipan jika digunakan), MASTER PROMPT 2.0: TRANSFORMASI NASKAH & REKONSTRUKSI MODULAR DINAMIS (+5 more)

### Community 7 - "main.py"
Cohesion: 0.14
Nodes (6): disable_frontend_cache(), export_channels_csv(), import_channels_csv(), ImportCsvPayload, remove_channel(), remove_demo()

### Community 8 - "Win32 Window Lifecycle"
Cohesion: 0.18
Nodes (5): Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 9 - "Custom Dialogs & Hold Menus"
Cohesion: 0.12
Nodes (4): FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_

### Community 10 - "list_channels"
Cohesion: 0.17
Nodes (12): _apply_hide_filter_clause(), list_channels(), list_live_videos(), add_channel(), get_state(), get_videos(), _auth_params_headers(), extract_youtube_video_id() (+4 more)

### Community 12 - "Flutter Plugin Registrant"
Cohesion: 0.14
Nodes (11): _extract_yt_video_id(), get_channel_reload_status(), get_channels_list(), get_video_transcript(), purge_shorts_status(), refresh_youtube_status(), serve_flutter_bootstrap(), serve_versioned_web_asset() (+3 more)

### Community 13 - "youtube_webview_page.dart"
Cohesion: 0.07
Nodes (29): _CustomCalendarDialog, _CustomCalendarDialogState, _DisposeOnUnmount, _DisposeOnUnmountState, _HoldToActionMenuItem, _HoldToActionMenuItemState, _HomeScrollWithBar, _HomeScrollWithBarState (+21 more)

### Community 14 - "Android MainActivity Host"
Cohesion: 0.18
Nodes (10): background_color, description, display, icons, name, orientation, prefer_related_applications, short_name (+2 more)

### Community 15 - "Frontend Docs Stub"
Cohesion: 0.24
Nodes (4): Win32Window, child_content_, quit_on_close_, window_handle_

### Community 16 - "db.py"
Cohesion: 0.19
Nodes (13): delete_channel(), _is_newer_or_equal_ts(), list_channels_for_refresh(), _normalize_utc_iso(), _parse_iso_utc(), period_bounds(), query_videos(), _read_unsub_map() (+5 more)

### Community 18 - "3. Urutan Pengujian Lintas Tool (General Checklist)"
Cohesion: 0.17
Nodes (11): 1. Petakan Arsitektur Dulu dengan Graphify, 2. Cara Mengaktifkan & Mengatur Subagent Audit Paralel, 3. Urutan Pengujian Lintas Tool (General Checklist), 4. Checklist Cepat Bug yang Paling Sering Terjadi, A. Lewat Prompt Langsung ke Agent Utama, B. Tips Agar Subagent Tidak Boros Token, Playbook Debug & Audit Aplikasi (Multi-Tool + Subagent), Tahap 1 — Static & Syntax Check (Detik Pertama) (+3 more)

### Community 19 - "lifespan"
Cohesion: 0.20
Nodes (7): lifespan(), purge_shorts_endpoint(), refresh_youtube(), RefreshYouTubePayload, _run_short_purge_bg(), _on_prog(), _start_short_purge_bg()

### Community 20 - "Android Gradle Settings"
Cohesion: 0.21
Nodes (6): Point, x, y, Size, height, width

### Community 28 - "_FastScrollbarTrack"
Cohesion: 0.50
Nodes (3): _FastScrollbarTrack, MobileHubScreen, PersonalYouTubeApp

### Community 40 - "perbandingan_notion_vs_yor_follower_8456c823.md"
Cohesion: 0.33
Nodes (5): Sheet: Belum Ada di Yor (Unik), Sheet: Hanya di Yor (Belum Notion), Sheet: Notion Semua Link, Sheet: Ringkasan, Sheet: Sudah Ada di Yor (Unik)

### Community 41 - "promt kutip.md"
Cohesion: 0.40
Nodes (4): Daftar topik yang dibahas, Informasi tambahan yang tersirat dalam teks (OPSIONAL, pisahkan dari hasil utama, dan WAJIB tetap berbasis kutipan jika digunakan), Penjelasan detail untuk setiap topik, Ringkasan isi teks (Gambaran umum, tanpa menghilangkan konteks utama, maksimal 3–5 kalimat, tanpa interpretasi tambahan)

### Community 42 - "get_setting"
Cohesion: 0.17
Nodes (8): get_setting(), reload_single_channel(), _run_background_refresh(), search_youtube_channels_endpoint(), sync_all(), _sync_live_snapshot_in_place(), import_oauth_subscriptions(), sync_public_subscriptions_by_channel()

### Community 43 - "Yorpersonal YouTube Subscriptions Hub"
Cohesion: 0.50
Nodes (3): Cara Menjalankan, Fitur Utama, Yorpersonal YouTube Subscriptions Hub

### Community 48 - "set_setting"
Cohesion: 0.22
Nodes (4): set_setting(), save_settings(), SettingsPayload, test_get_videos_with_youtube_link_fetches_live_without_caching()

### Community 49 - "brave_launcher_io.dart"
Cohesion: 0.17
Nodes (7): _browserChannel, false, isFlutterTestEnv, launchUrlInBraveNative, false, isFlutterTestEnv, launchUrlInBraveNative

### Community 50 - "purge_existing_shorts"
Cohesion: 0.29
Nodes (3): apply_short_check_batch(), list_unchecked_short_candidates(), purge_existing_shorts()

### Community 52 - "BaseModel"
Cohesion: 0.29
Nodes (6): AddChannelPayload, ChannelReloadPayload, HidePayload, SyncPayload, UiStatePayload, update_channel_hide()

### Community 54 - "post"
Cohesion: 0.18
Nodes (11): increment_channel_watched(), record_watch(), DeviceSyncPayload, import_sync_bundle_endpoint(), refresh_youtube_consume(), subscribe_channel_endpoint(), sync_exchange_device(), unfollow_channel_endpoint() (+3 more)

### Community 55 - "_get_permanent_limits"
Cohesion: 0.67
Nodes (4): _get_permanent_limits(), get_settings(), _save_permanent_limit(), update_ui_state()

## Knowledge Gaps
- **354 isolated node(s):** `isFlutterTestEnv`, `_browserChannel`, `false`, `launchUrlInBraveNative`, `isFlutterTestEnv` (+349 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 605 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **29 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `upsert_channel()` connect `upsert_channel` to `test_live_channel_search_returns_unfollowed_channels_without_caching`, `test_live_streaming_detection_and_refresh_cleanup`, `main.py`, `test_live_uulv_xml_parses_real_updated_tag_and_zero_duration_transition`, `get_setting`, `list_channels`, `db.py`, `test_purge_existing_shorts_endpoint_preserves_regular_short_videos`, `test_sync_channel_videos_custom_range_cap_100_and_preserves_old`, `test_refresh_falls_back_to_web_tabs_when_rss_returns_404`, `test_search_and_cache_marks_failed_short_probe_unchecked`, `test_shorts_excluded_by_format_and_under_60s_regular_kept`, `test_fallback_refresh_fails_closed_when_short_probe_errors`?**
  _High betweenness centrality (0.015) - this node is a cross-community bridge._
- **What connects `isFlutterTestEnv`, `_browserChannel`, `false` to the rest of the system?**
  _354 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Flutter App UI Core` be split into smaller, more focused modules?**
  _Cohesion score 0.0061162079510703364 - nodes in this community are weakly interconnected._
- **Why does `list_channels()` connect `list_channels` to `upsert_channel`, `test_live_channel_search_returns_unfollowed_channels_without_caching`, `test_live_streaming_detection_and_refresh_cleanup`, `main.py`, `test_live_uulv_xml_parses_real_updated_tag_and_zero_duration_transition`, `get_setting`, `Flutter Plugin Registrant`, `db.py`, `set_setting`, `test_refresh_falls_back_to_web_tabs_when_rss_returns_404`, `test_shorts_excluded_by_format_and_under_60s_regular_kept`, `test_fallback_refresh_fails_closed_when_short_probe_errors`?**
  _High betweenness centrality (0.014) - this node is a cross-community bridge._
- **Should `SQLite DB & Sync Logic` be split into smaller, more focused modules?**
  _Cohesion score 0.045454545454545456 - nodes in this community are weakly interconnected._
- **Why does `lifespan()` connect `lifespan` to `3. Urutan Pengujian Lintas Tool (General Checklist)`, `purge_existing_shorts`, `upsert_channel`, `main.py`?**
  _High betweenness centrality (0.012) - this node is a cross-community bridge._
- **Should `upsert_channel` be split into smaller, more focused modules?**
  _Cohesion score 0.14285714285714285 - nodes in this community are weakly interconnected._