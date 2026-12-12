# Graph Report - youtube  (2026-12-12)

## Corpus Check
- 34 files · ~736,078 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 30 file(s) not represented in the graph (top: .bat 7, .xml 7, (none) 6)

## Summary
- 901 nodes · 1332 edges · 60 communities (30 shown, 30 thin omitted)
- Extraction: 98% EXTRACTED · 2% INFERRED · 0% AMBIGUOUS · INFERRED: 29 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `d9f44e74`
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
- json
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
- extract_youtube_video_id
- Yorpersonal YouTube Subscriptions Hub
- frontend
- Aturan Kerja Proyek YorYoutube
- set_setting
- brave_launcher_io.dart
- purge_existing_shorts
- Dokumentasi Lengkap Perubahan, Diagnosa Bug, & Pengembangan Aplikasi
- get_setting
- test_sync_channel_videos_custom_range_cap_100_and_preserves_old
- post
- BaseModel
- test_usb_prepare_endpoint_sets_adb_reverse
- build
- import_channels_csv
- get_video_transcript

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
- `A. Proyek YouTube Hub / YorFollower (`D:\Aplikasi\youtube`)` --references--> `sync_device_data()`  [INFERRED]
  DOKUMENTASI_PERUBAHAN_LENGKAP.md → backend/db.py
- `A. Proyek YouTube Hub / YorFollower (`D:\Aplikasi\youtube`)` --references--> `fetch_single_video_live()`  [INFERRED]
  DOKUMENTASI_PERUBAHAN_LENGKAP.md → backend/youtube_sync.py
- `A. Proyek YouTube Hub / YorFollower (`D:\Aplikasi\youtube`)` --references--> `extract_youtube_video_id()`  [INFERRED]
  DOKUMENTASI_PERUBAHAN_LENGKAP.md → backend/youtube_sync.py
- `test_default_state_limit_and_hide_filter()` --calls--> `get_conn()`  [EXTRACTED]
  backend/test_app.py → backend/db.py

## Import Cycles
- None detected.

## Communities (60 total, 30 thin omitted)

### Community 0 - "Flutter App UI Core"
Cohesion: 0.01
Nodes (296): accentColor, activeBgColor, _activeDayFocusListener, _activeDurationThumb, apiKeyPreview, _applyLocalFilterAndPagination, _applyPeriodChoice, _applySyncDataString (+288 more)

### Community 2 - "SQLite DB & Sync Logic"
Cohesion: 0.05
Nodes (27): add, addStream, bufferOutput, _bytes, close, compressionState, contentLength, encoding (+19 more)

### Community 3 - "upsert_channel"
Cohesion: 0.15
Nodes (13): duration_to_seconds(), get_conn(), init_db(), seed_demo_if_empty(), set_channel_hidden(), upsert_channel(), upsert_videos(), test_background_refresh_counts_hidden_channel_new_videos() (+5 more)

### Community 4 - "youtube_sync.py"
Cohesion: 0.12
Nodes (14): mark_videos_not_live(), _extract_web_tab_videos(), _fetch_playlist_items_ids(), _fetch_web_tab_videos(), _is_youtube_short(), parse_iso_duration(), _parse_sync_bound(), _probe_short_kind() (+6 more)

### Community 5 - "Flutter Windows Host View"
Cohesion: 0.14
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 6 - "🏛️ ARSITEKTUR ISI SETIAP MODUL (STRUKTUR 5 PILAR ADAPTIF)"
Cohesion: 0.14
Nodes (13): 1. Banner & Navigasi Modul, 2. Teks Narasi Lengkap (Penulisan Ulang Utuh & Mengalir), 3. Poin-Poin Analisis Mendalam & Terstruktur, 4. Prosedur, Visualisasi Alur, & Diagram Logika, 5. Toolkit Aksi, Template Siap Pakai, & Glosarium, 🏛️ ARSITEKTUR ISI SETIAP MODUL (STRUKTUR 5 PILAR ADAPTIF), Informasi tambahan yang tersirat dalam teks (OPSIONAL, pisahkan dari hasil utama, dan WAJIB tetap berbasis kutipan jika digunakan), MASTER PROMPT 2.0: TRANSFORMASI NASKAH & REKONSTRUKSI MODULAR DINAMIS (+5 more)

### Community 7 - "main.py"
Cohesion: 0.13
Nodes (7): disable_frontend_cache(), _get_permanent_limits(), get_settings(), prepare_usb_sync_bridge(), _save_permanent_limit(), UiStatePayload, update_ui_state()

### Community 8 - "Win32 Window Lifecycle"
Cohesion: 0.18
Nodes (5): Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 9 - "Custom Dialogs & Hold Menus"
Cohesion: 0.12
Nodes (4): FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_

### Community 10 - "list_channels"
Cohesion: 0.15
Nodes (19): _apply_hide_filter_clause(), get_setting(), list_channels(), list_live_videos(), add_channel(), get_state(), get_videos(), _run_background_refresh() (+11 more)

### Community 11 - "json"
Cohesion: 0.24
Nodes (7): delete_channel(), _read_unsub_map(), subscribe_channel(), remove_channel(), subscribe_channel_endpoint(), unfollow_channel_endpoint(), _extract_yt_initial_data()

### Community 12 - "Flutter Plugin Registrant"
Cohesion: 0.19
Nodes (10): export_sync_bundle_endpoint(), get_channel_reload_status(), get_channels_list(), purge_shorts_status(), refresh_youtube_status(), serve_flutter_bootstrap(), serve_versioned_web_asset(), serve_web_index() (+2 more)

### Community 13 - "youtube_webview_page.dart"
Cohesion: 0.06
Nodes (31): _CustomCalendarDialog, _CustomCalendarDialogState, _DisposeOnUnmount, _DisposeOnUnmountState, _HoldToActionMenuItem, _HoldToActionMenuItemState, _HomeScrollWithBar, _HomeScrollWithBarState (+23 more)

### Community 14 - "Android MainActivity Host"
Cohesion: 0.18
Nodes (10): background_color, description, display, icons, name, orientation, prefer_related_applications, short_name (+2 more)

### Community 15 - "Frontend Docs Stub"
Cohesion: 0.24
Nodes (4): Win32Window, child_content_, quit_on_close_, window_handle_

### Community 16 - "db.py"
Cohesion: 0.24
Nodes (9): _is_newer_or_equal_ts(), list_channels_for_refresh(), _normalize_utc_iso(), _parse_iso_utc(), period_bounds(), query_videos(), _reconcile_hidden_state(), _safe_nonneg_int() (+1 more)

### Community 18 - "3. Urutan Pengujian Lintas Tool (General Checklist)"
Cohesion: 0.17
Nodes (11): 1. Petakan Arsitektur Dulu dengan Graphify, 2. Cara Mengaktifkan & Mengatur Subagent Audit Paralel, 3. Urutan Pengujian Lintas Tool (General Checklist), 4. Checklist Cepat Bug yang Paling Sering Terjadi, A. Lewat Prompt Langsung ke Agent Utama, B. Tips Agar Subagent Tidak Boros Token, Playbook Debug & Audit Aplikasi (Multi-Tool + Subagent), Tahap 1 — Static & Syntax Check (Detik Pertama) (+3 more)

### Community 19 - "lifespan"
Cohesion: 0.33
Nodes (5): lifespan(), purge_shorts_endpoint(), _run_short_purge_bg(), _on_prog(), _start_short_purge_bg()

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
Cohesion: 0.15
Nodes (4): apply_short_check_batch(), list_unchecked_short_candidates(), test_purge_existing_shorts_endpoint_preserves_regular_short_videos(), purge_existing_shorts()

### Community 51 - "Dokumentasi Lengkap Perubahan, Diagnosa Bug, & Pengembangan Aplikasi"
Cohesion: 0.14
Nodes (13): 1. Permasalahan Awal, 2. Tujuan, 3. Proses dan Pembahasan, 4. Solusi yang Dipilih, 5. Implementasi Detail, 6. Output Akhir, 7. Status Pekerjaan, 8. Kesimpulan (+5 more)

### Community 52 - "get_setting"
Cohesion: 0.33
Nodes (3): ChannelReloadPayload, reload_single_channel(), _sync_live_snapshot_in_place()

### Community 54 - "post"
Cohesion: 0.15
Nodes (12): clear_demo_data(), increment_channel_watched(), record_watch(), DeviceSyncPayload, import_sync_bundle_endpoint(), refresh_youtube_consume(), remove_demo(), restore_demo() (+4 more)

### Community 55 - "BaseModel"
Cohesion: 0.22
Nodes (7): AddChannelPayload, HidePayload, ImportCsvPayload, refresh_youtube(), RefreshYouTubePayload, SyncPayload, update_channel_hide()

## Knowledge Gaps
- **358 isolated node(s):** `isFlutterTestEnv`, `_browserChannel`, `false`, `launchUrlInBraveNative`, `isFlutterTestEnv` (+353 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 620 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **30 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `upsert_channel()` connect `upsert_channel` to `test_live_channel_search_returns_unfollowed_channels_without_caching`, `test_live_streaming_detection_and_refresh_cleanup`, `test_live_uulv_xml_parses_real_updated_tag_and_zero_duration_transition`, `list_channels`, `db.py`, `purge_existing_shorts`, `test_sync_channel_videos_custom_range_cap_100_and_preserves_old`, `test_refresh_falls_back_to_web_tabs_when_rss_returns_404`, `test_search_and_cache_marks_failed_short_probe_unchecked`, `test_shorts_excluded_by_format_and_under_60s_regular_kept`, `test_fallback_refresh_fails_closed_when_short_probe_errors`, `import_channels_csv`?**
  _High betweenness centrality (0.015) - this node is a cross-community bridge._
- **What connects `isFlutterTestEnv`, `_browserChannel`, `false` to the rest of the system?**
  _358 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Flutter App UI Core` be split into smaller, more focused modules?**
  _Cohesion score 0.0060790273556231 - nodes in this community are weakly interconnected._
- **Why does `list_channels()` connect `list_channels` to `upsert_channel`, `test_live_channel_search_returns_unfollowed_channels_without_caching`, `test_live_streaming_detection_and_refresh_cleanup`, `test_live_uulv_xml_parses_real_updated_tag_and_zero_duration_transition`, `Flutter Plugin Registrant`, `db.py`, `set_setting`, `get_setting`, `test_refresh_falls_back_to_web_tabs_when_rss_returns_404`, `test_shorts_excluded_by_format_and_under_60s_regular_kept`, `test_fallback_refresh_fails_closed_when_short_probe_errors`, `import_channels_csv`?**
  _High betweenness centrality (0.015) - this node is a cross-community bridge._
- **Should `SQLite DB & Sync Logic` be split into smaller, more focused modules?**
  _Cohesion score 0.045454545454545456 - nodes in this community are weakly interconnected._
- **Why does `A. Proyek YouTube Hub / YorFollower (`D:\Aplikasi\youtube`)` connect `extract_youtube_video_id` to `db.py`, `list_channels`, `Dokumentasi Lengkap Perubahan, Diagnosa Bug, & Pengembangan Aplikasi`?**
  _High betweenness centrality (0.013) - this node is a cross-community bridge._
- **Should `youtube_sync.py` be split into smaller, more focused modules?**
  _Cohesion score 0.12169312169312169 - nodes in this community are weakly interconnected._