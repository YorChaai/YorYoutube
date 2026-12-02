# Graph Report - youtube  (2026-12-02)

## Corpus Check
- 30 files · ~730,921 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 30 file(s) not represented in the graph (top: .bat 7, .xml 7, (none) 6)

## Summary
- 824 nodes · 1226 edges · 51 communities (25 shown, 26 thin omitted)
- Extraction: 98% EXTRACTED · 2% INFERRED · 0% AMBIGUOUS · INFERRED: 26 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `abd5a0e3`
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
- _run_short_purge_bg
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
- test_sync_channel_videos_custom_range_cap_100_and_preserves_old
- test_live_streaming_detection_and_refresh_cleanup
- test_live_uulv_xml_parses_real_updated_tag_and_zero_duration_transition
- perbandingan_notion_vs_yor_follower_8456c823.md
- promt kutip.md
- Yorpersonal YouTube Subscriptions Hub
- frontend
- Aturan Kerja Proyek YorYoutube
- delete_channel
- test_purge_existing_shorts_endpoint_preserves_regular_short_videos
- list_channels
- post

## God Nodes (most connected - your core abstractions)
1. `get_conn()` - 31 edges
2. `sync_channel_videos()` - 21 edges
3. `Win32Window` - 21 edges
4. `upsert_channel()` - 20 edges
5. `list_channels()` - 20 edges
6. `refresh_all_channels_comprehensive()` - 16 edges
7. `get_setting()` - 14 edges
8. `query_videos()` - 14 edges
9. `upsert_videos()` - 13 edges
10. `_run_background_refresh()` - 13 edges

## Surprising Connections (you probably didn't know these)
- `Tahap 2 — Unit & Backend API Test (`pytest` / `unittest` / `vitest`)` --references--> `lifespan()`  [INFERRED]
  DEBUG_AND_AUDIT_PLAYBOOK.md → backend/main.py
- `_fake_sync_channel()` --calls--> `upsert_videos()`  [EXTRACTED]
  backend/test_app.py → backend/db.py
- `wWinMain()` --calls--> `CreateAndAttachConsole()`  [INFERRED]
  frontend/windows/runner/main.cpp → frontend/windows/runner/utils.cpp
- `test_default_state_limit_and_hide_filter()` --calls--> `get_conn()`  [EXTRACTED]
  backend/test_app.py → backend/db.py
- `test_init_db_drops_legacy_region_and_refresh_scans_hidden_channels()` --calls--> `get_conn()`  [EXTRACTED]
  backend/test_app.py → backend/db.py

## Import Cycles
- None detected.

## Communities (51 total, 26 thin omitted)

### Community 0 - "Flutter App UI Core"
Cohesion: 0.01
Nodes (289): accentColor, activeBgColor, _activeDayFocusListener, _activeDurationThumb, apiKeyPreview, _applyLocalFilterAndPagination, _applyPeriodChoice, _applySyncDataString (+281 more)

### Community 2 - "SQLite DB & Sync Logic"
Cohesion: 0.04
Nodes (27): add, addStream, bufferOutput, _bytes, close, compressionState, contentLength, encoding (+19 more)

### Community 3 - "upsert_channel"
Cohesion: 0.14
Nodes (8): set_channel_hidden(), upsert_channel(), test_background_refresh_counts_hidden_channel_new_videos(), _fake_sync_channel(), test_init_db_drops_legacy_region_and_refresh_scans_hidden_channels(), test_sync_device_data_reconciles_hidden_state_with_legacy_and_timestamps(), test_sync_exchange_returns_missing_videos_for_known_video_ids(), import_oauth_subscriptions()

### Community 4 - "youtube_sync.py"
Cohesion: 0.10
Nodes (25): duration_to_seconds(), mark_videos_not_live(), upsert_videos(), _auth_params_headers(), _extract_web_tab_videos(), _extract_yt_initial_data(), _fetch_playlist_items_ids(), _fetch_web_tab_videos() (+17 more)

### Community 5 - "Flutter Windows Host View"
Cohesion: 0.14
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 6 - "🏛️ ARSITEKTUR ISI SETIAP MODUL (STRUKTUR 5 PILAR ADAPTIF)"
Cohesion: 0.14
Nodes (13): 1. Banner & Navigasi Modul, 2. Teks Narasi Lengkap (Penulisan Ulang Utuh & Mengalir), 3. Poin-Poin Analisis Mendalam & Terstruktur, 4. Prosedur, Visualisasi Alur, & Diagram Logika, 5. Toolkit Aksi, Template Siap Pakai, & Glosarium, 🏛️ ARSITEKTUR ISI SETIAP MODUL (STRUKTUR 5 PILAR ADAPTIF), Informasi tambahan yang tersirat dalam teks (OPSIONAL, pisahkan dari hasil utama, dan WAJIB tetap berbasis kutipan jika digunakan), MASTER PROMPT 2.0: TRANSFORMASI NASKAH & REKONSTRUKSI MODULAR DINAMIS (+5 more)

### Community 7 - "main.py"
Cohesion: 0.15
Nodes (7): disable_frontend_cache(), _get_permanent_limits(), get_settings(), prepare_usb_sync_bridge(), _save_permanent_limit(), UiStatePayload, update_ui_state()

### Community 8 - "Win32 Window Lifecycle"
Cohesion: 0.18
Nodes (5): Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 9 - "Custom Dialogs & Hold Menus"
Cohesion: 0.12
Nodes (4): FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_

### Community 10 - "get_conn"
Cohesion: 0.16
Nodes (10): apply_short_check_batch(), clear_demo_data(), get_conn(), init_db(), list_channels_for_refresh(), list_unchecked_short_candidates(), seed_demo_if_empty(), lifespan() (+2 more)

### Community 12 - "Flutter Plugin Registrant"
Cohesion: 0.17
Nodes (10): export_sync_bundle_endpoint(), get_channel_reload_status(), purge_shorts_status(), refresh_youtube_status(), search_youtube_channels_endpoint(), serve_flutter_bootstrap(), serve_versioned_web_asset(), serve_web_index() (+2 more)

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
Cohesion: 0.24
Nodes (8): _is_newer_or_equal_ts(), _normalize_utc_iso(), _parse_iso_utc(), period_bounds(), query_videos(), _reconcile_hidden_state(), _safe_nonneg_int(), sync_device_data()

### Community 18 - "3. Urutan Pengujian Lintas Tool (General Checklist)"
Cohesion: 0.17
Nodes (11): 1. Petakan Arsitektur Dulu dengan Graphify, 2. Cara Mengaktifkan & Mengatur Subagent Audit Paralel, 3. Urutan Pengujian Lintas Tool (General Checklist), 4. Checklist Cepat Bug yang Paling Sering Terjadi, A. Lewat Prompt Langsung ke Agent Utama, B. Tips Agar Subagent Tidak Boros Token, Playbook Debug & Audit Aplikasi (Multi-Tool + Subagent), Tahap 1 — Static & Syntax Check (Detik Pertama) (+3 more)

### Community 19 - "_run_short_purge_bg"
Cohesion: 0.25
Nodes (6): purge_shorts_endpoint(), refresh_youtube(), RefreshYouTubePayload, _run_short_purge_bg(), _on_prog(), _start_short_purge_bg()

### Community 20 - "Android Gradle Settings"
Cohesion: 0.21
Nodes (6): Point, x, y, Size, height, width

### Community 37 - "test_sync_channel_videos_custom_range_cap_100_and_preserves_old"
Cohesion: 0.12
Nodes (5): set_setting(), save_settings(), SettingsPayload, test_live_channel_search_returns_unfollowed_channels_without_caching(), test_sync_channel_videos_custom_range_cap_100_and_preserves_old()

### Community 40 - "perbandingan_notion_vs_yor_follower_8456c823.md"
Cohesion: 0.33
Nodes (5): Sheet: Belum Ada di Yor (Unik), Sheet: Hanya di Yor (Belum Notion), Sheet: Notion Semua Link, Sheet: Ringkasan, Sheet: Sudah Ada di Yor (Unik)

### Community 41 - "promt kutip.md"
Cohesion: 0.40
Nodes (4): Daftar topik yang dibahas, Informasi tambahan yang tersirat dalam teks (OPSIONAL, pisahkan dari hasil utama, dan WAJIB tetap berbasis kutipan jika digunakan), Penjelasan detail untuk setiap topik, Ringkasan isi teks (Gambaran umum, tanpa menghilangkan konteks utama, maksimal 3–5 kalimat, tanpa interpretasi tambahan)

### Community 43 - "Yorpersonal YouTube Subscriptions Hub"
Cohesion: 0.50
Nodes (3): Cara Menjalankan, Fitur Utama, Yorpersonal YouTube Subscriptions Hub

### Community 49 - "delete_channel"
Cohesion: 0.28
Nodes (6): delete_channel(), _read_unsub_map(), subscribe_channel(), remove_channel(), remove_demo(), unfollow_channel_endpoint()

### Community 52 - "list_channels"
Cohesion: 0.15
Nodes (14): _apply_hide_filter_clause(), get_setting(), list_channels(), list_live_videos(), ChannelReloadPayload, export_channels_csv(), get_channels_list(), get_state() (+6 more)

### Community 54 - "post"
Cohesion: 0.13
Nodes (17): increment_channel_watched(), record_watch(), add_channel(), AddChannelPayload, DeviceSyncPayload, HidePayload, import_sync_bundle_endpoint(), ImportCsvPayload (+9 more)

## Knowledge Gaps
- **327 isolated node(s):** `s`, `inTrim`, `exTrim`, `inDt`, `exDt` (+322 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 567 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **26 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `upsert_channel()` connect `upsert_channel` to `youtube_sync.py`, `test_sync_channel_videos_custom_range_cap_100_and_preserves_old`, `test_live_streaming_detection_and_refresh_cleanup`, `test_live_uulv_xml_parses_real_updated_tag_and_zero_duration_transition`, `get_conn`, `db.py`, `test_purge_existing_shorts_endpoint_preserves_regular_short_videos`, `list_channels`, `test_refresh_falls_back_to_web_tabs_when_rss_returns_404`, `test_search_and_cache_marks_failed_short_probe_unchecked`, `test_shorts_excluded_by_format_and_under_60s_regular_kept`, `test_fallback_refresh_fails_closed_when_short_probe_errors`?**
  _High betweenness centrality (0.018) - this node is a cross-community bridge._
- **What connects `s`, `inTrim`, `exTrim` to the rest of the system?**
  _327 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Flutter App UI Core` be split into smaller, more focused modules?**
  _Cohesion score 0.00625 - nodes in this community are weakly interconnected._
- **Why does `list_channels()` connect `list_channels` to `upsert_channel`, `youtube_sync.py`, `test_sync_channel_videos_custom_range_cap_100_and_preserves_old`, `test_live_streaming_detection_and_refresh_cleanup`, `test_live_uulv_xml_parses_real_updated_tag_and_zero_duration_transition`, `get_conn`, `db.py`, `test_refresh_falls_back_to_web_tabs_when_rss_returns_404`, `test_shorts_excluded_by_format_and_under_60s_regular_kept`, `test_fallback_refresh_fails_closed_when_short_probe_errors`?**
  _High betweenness centrality (0.014) - this node is a cross-community bridge._
- **Should `SQLite DB & Sync Logic` be split into smaller, more focused modules?**
  _Cohesion score 0.04081632653061224 - nodes in this community are weakly interconnected._
- **Why does `lifespan()` connect `get_conn` to `3. Urutan Pengujian Lintas Tool (General Checklist)`, `_run_short_purge_bg`, `main.py`?**
  _High betweenness centrality (0.014) - this node is a cross-community bridge._
- **Should `upsert_channel` be split into smaller, more focused modules?**
  _Cohesion score 0.14166666666666666 - nodes in this community are weakly interconnected._