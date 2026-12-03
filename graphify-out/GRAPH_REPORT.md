# Graph Report - youtube  (2026-12-03)

## Corpus Check
- 30 files · ~732,157 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 30 file(s) not represented in the graph (top: .bat 7, .xml 7, (none) 6)

## Summary
- 840 nodes · 1252 edges · 57 communities (28 shown, 29 thin omitted)
- Extraction: 98% EXTRACTED · 2% INFERRED · 0% AMBIGUOUS · INFERRED: 26 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `1c6b4271`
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
- get_conn
- get_video_transcript
- Flutter Plugin Registrant
- Project Documentation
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
- FlutterActivity
- _FastScrollbarTrack
- _TestBackendHttpClient
- _TestHttpHeaders
- _TestHttpRequest
- test_live_channel_search_returns_unfollowed_channels_without_caching
- test_live_streaming_detection_and_refresh_cleanup
- test_live_uulv_xml_parses_real_updated_tag_and_zero_duration_transition
- perbandingan_notion_vs_yor_follower_8456c823.md
- promt kutip.md
- httpx
- Yorpersonal YouTube Subscriptions Hub
- frontend
- Aturan Kerja Proyek YorYoutube
- set_setting
- delete_channel
- get_state
- test_purge_existing_shorts_endpoint_preserves_regular_short_videos
- get_setting
- test_sync_channel_videos_custom_range_cap_100_and_preserves_old
- post
- import_channels_csv
- test_usb_prepare_endpoint_sets_adb_reverse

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
- `_fake_sync_channel()` --calls--> `upsert_videos()`  [EXTRACTED]
  backend/test_app.py → backend/db.py
- `wWinMain()` --calls--> `CreateAndAttachConsole()`  [INFERRED]
  frontend/windows/runner/main.cpp → frontend/windows/runner/utils.cpp
- `test_init_db_drops_legacy_region_and_refresh_scans_hidden_channels()` --calls--> `get_conn()`  [EXTRACTED]
  backend/test_app.py → backend/db.py

## Import Cycles
- None detected.

## Communities (57 total, 29 thin omitted)

### Community 0 - "Flutter App UI Core"
Cohesion: 0.01
Nodes (294): accentColor, activeBgColor, _activeDayFocusListener, _activeDurationThumb, apiKeyPreview, _applyLocalFilterAndPagination, _applyPeriodChoice, _applySyncDataString (+286 more)

### Community 2 - "SQLite DB & Sync Logic"
Cohesion: 0.04
Nodes (27): add, addStream, bufferOutput, _bytes, close, compressionState, contentLength, encoding (+19 more)

### Community 3 - "upsert_channel"
Cohesion: 0.17
Nodes (5): set_channel_hidden(), test_background_refresh_counts_hidden_channel_new_videos(), _fake_sync_channel(), test_init_db_drops_legacy_region_and_refresh_scans_hidden_channels(), test_sync_device_data_reconciles_hidden_state_with_legacy_and_timestamps()

### Community 4 - "youtube_sync.py"
Cohesion: 0.11
Nodes (14): _extract_web_tab_videos(), extract_youtube_video_id(), _extract_yt_initial_data(), _fetch_playlist_items_ids(), _fetch_web_tab_videos(), _is_youtube_short(), parse_iso_duration(), _parse_sync_bound() (+6 more)

### Community 5 - "Flutter Windows Host View"
Cohesion: 0.14
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 6 - "🏛️ ARSITEKTUR ISI SETIAP MODUL (STRUKTUR 5 PILAR ADAPTIF)"
Cohesion: 0.14
Nodes (13): 1. Banner & Navigasi Modul, 2. Teks Narasi Lengkap (Penulisan Ulang Utuh & Mengalir), 3. Poin-Poin Analisis Mendalam & Terstruktur, 4. Prosedur, Visualisasi Alur, & Diagram Logika, 5. Toolkit Aksi, Template Siap Pakai, & Glosarium, 🏛️ ARSITEKTUR ISI SETIAP MODUL (STRUKTUR 5 PILAR ADAPTIF), Informasi tambahan yang tersirat dalam teks (OPSIONAL, pisahkan dari hasil utama, dan WAJIB tetap berbasis kutipan jika digunakan), MASTER PROMPT 2.0: TRANSFORMASI NASKAH & REKONSTRUKSI MODULAR DINAMIS (+5 more)

### Community 7 - "main.py"
Cohesion: 0.12
Nodes (6): disable_frontend_cache(), HidePayload, prepare_usb_sync_bridge(), remove_channel(), remove_demo(), update_channel_hide()

### Community 8 - "Win32 Window Lifecycle"
Cohesion: 0.18
Nodes (5): Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 9 - "Custom Dialogs & Hold Menus"
Cohesion: 0.12
Nodes (4): FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_

### Community 10 - "get_conn"
Cohesion: 0.23
Nodes (16): clear_demo_data(), duration_to_seconds(), get_conn(), init_db(), list_channels(), mark_videos_not_live(), seed_demo_if_empty(), upsert_channel() (+8 more)

### Community 12 - "Flutter Plugin Registrant"
Cohesion: 0.16
Nodes (11): export_sync_bundle_endpoint(), get_channel_reload_status(), get_channels_list(), purge_shorts_status(), refresh_youtube_status(), search_youtube_channels_endpoint(), serve_flutter_bootstrap(), serve_versioned_web_asset() (+3 more)

### Community 13 - "Project Documentation"
Cohesion: 0.20
Nodes (12): _CustomCalendarDialog, _CustomCalendarDialogState, _DisposeOnUnmount, _DisposeOnUnmountState, _HoldToActionMenuItem, _HoldToActionMenuItemState, _HomeScrollWithBar, _HomeScrollWithBarState (+4 more)

### Community 14 - "Android MainActivity Host"
Cohesion: 0.18
Nodes (10): background_color, description, display, icons, name, orientation, prefer_related_applications, short_name (+2 more)

### Community 15 - "Frontend Docs Stub"
Cohesion: 0.24
Nodes (4): Win32Window, child_content_, quit_on_close_, window_handle_

### Community 16 - "db.py"
Cohesion: 0.22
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

### Community 40 - "perbandingan_notion_vs_yor_follower_8456c823.md"
Cohesion: 0.33
Nodes (5): Sheet: Belum Ada di Yor (Unik), Sheet: Hanya di Yor (Belum Notion), Sheet: Notion Semua Link, Sheet: Ringkasan, Sheet: Sudah Ada di Yor (Unik)

### Community 41 - "promt kutip.md"
Cohesion: 0.40
Nodes (4): Daftar topik yang dibahas, Informasi tambahan yang tersirat dalam teks (OPSIONAL, pisahkan dari hasil utama, dan WAJIB tetap berbasis kutipan jika digunakan), Penjelasan detail untuk setiap topik, Ringkasan isi teks (Gambaran umum, tanpa menghilangkan konteks utama, maksimal 3–5 kalimat, tanpa interpretasi tambahan)

### Community 42 - "httpx"
Cohesion: 0.21
Nodes (8): add_channel(), _auth_params_headers(), fetch_single_video_live(), import_oauth_subscriptions(), refresh_all_channel_statistics(), resolve_and_add_channel(), _safe_json(), search_youtube_channels_live()

### Community 43 - "Yorpersonal YouTube Subscriptions Hub"
Cohesion: 0.50
Nodes (3): Cara Menjalankan, Fitur Utama, Yorpersonal YouTube Subscriptions Hub

### Community 48 - "set_setting"
Cohesion: 0.22
Nodes (4): set_setting(), save_settings(), SettingsPayload, test_get_videos_with_youtube_link_fetches_live_without_caching()

### Community 49 - "delete_channel"
Cohesion: 0.38
Nodes (5): delete_channel(), _read_unsub_map(), subscribe_channel(), subscribe_channel_endpoint(), unfollow_channel_endpoint()

### Community 50 - "get_state"
Cohesion: 0.33
Nodes (7): _apply_hide_filter_clause(), list_live_videos(), _get_permanent_limits(), get_state(), _save_permanent_limit(), UiStatePayload, update_ui_state()

### Community 51 - "test_purge_existing_shorts_endpoint_preserves_regular_short_videos"
Cohesion: 0.15
Nodes (4): apply_short_check_batch(), list_unchecked_short_candidates(), test_purge_existing_shorts_endpoint_preserves_regular_short_videos(), purge_existing_shorts()

### Community 52 - "get_setting"
Cohesion: 0.15
Nodes (12): get_setting(), AddChannelPayload, ChannelReloadPayload, get_settings(), ImportCsvPayload, refresh_youtube(), RefreshYouTubePayload, reload_single_channel() (+4 more)

### Community 54 - "post"
Cohesion: 0.21
Nodes (9): increment_channel_watched(), record_watch(), DeviceSyncPayload, import_sync_bundle_endpoint(), refresh_youtube_consume(), sync_exchange_device(), watch_channel(), watch_video() (+1 more)

## Knowledge Gaps
- **332 isolated node(s):** `s`, `inTrim`, `exTrim`, `inDt`, `exDt` (+327 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 580 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **29 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `upsert_channel()` connect `get_conn` to `upsert_channel`, `test_live_channel_search_returns_unfollowed_channels_without_caching`, `test_live_streaming_detection_and_refresh_cleanup`, `test_live_uulv_xml_parses_real_updated_tag_and_zero_duration_transition`, `httpx`, `db.py`, `test_purge_existing_shorts_endpoint_preserves_regular_short_videos`, `test_search_and_cache_marks_failed_short_probe_unchecked`, `test_sync_channel_videos_custom_range_cap_100_and_preserves_old`, `test_refresh_falls_back_to_web_tabs_when_rss_returns_404`, `import_channels_csv`, `test_shorts_excluded_by_format_and_under_60s_regular_kept`, `test_fallback_refresh_fails_closed_when_short_probe_errors`?**
  _High betweenness centrality (0.017) - this node is a cross-community bridge._
- **What connects `s`, `inTrim`, `exTrim` to the rest of the system?**
  _332 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Flutter App UI Core` be split into smaller, more focused modules?**
  _Cohesion score 0.006134969325153374 - nodes in this community are weakly interconnected._
- **Why does `list_channels()` connect `get_conn` to `upsert_channel`, `test_live_channel_search_returns_unfollowed_channels_without_caching`, `test_live_streaming_detection_and_refresh_cleanup`, `test_live_uulv_xml_parses_real_updated_tag_and_zero_duration_transition`, `httpx`, `Flutter Plugin Registrant`, `db.py`, `set_setting`, `get_state`, `get_setting`, `test_refresh_falls_back_to_web_tabs_when_rss_returns_404`, `import_channels_csv`, `test_shorts_excluded_by_format_and_under_60s_regular_kept`, `test_fallback_refresh_fails_closed_when_short_probe_errors`?**
  _High betweenness centrality (0.016) - this node is a cross-community bridge._
- **Should `SQLite DB & Sync Logic` be split into smaller, more focused modules?**
  _Cohesion score 0.04081632653061224 - nodes in this community are weakly interconnected._
- **Why does `lifespan()` connect `lifespan` to `3. Urutan Pengujian Lintas Tool (General Checklist)`, `get_conn`, `test_purge_existing_shorts_endpoint_preserves_regular_short_videos`, `main.py`?**
  _High betweenness centrality (0.014) - this node is a cross-community bridge._
- **Should `youtube_sync.py` be split into smaller, more focused modules?**
  _Cohesion score 0.11264367816091954 - nodes in this community are weakly interconnected._