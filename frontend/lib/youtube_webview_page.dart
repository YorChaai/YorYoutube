import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

const String _kMobileChromeUserAgent =
    'Mozilla/5.0 (Linux; Android 14; Mobile) AppleWebKit/537.36 '
    '(KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36';

const List<String> _kBlockedAdHosts = <String>[
  'doubleclick.net',
  'googlesyndication.com',
  'googleadservices.com',
  'adservice.google.',
  'pagead2.googlesyndication.com',
  'tpc.googlesyndication.com',
  'youtube.com/pagead/',
  'youtube.com/api/stats/ads',
  'youtube.com/ptracking',
];

const String _kYoutubeAdBlockJs = r'''
(function() {
  if (window.__yorAdBlockerInstalled) return;
  window.__yorAdBlockerInstalled = true;

  try {
    localStorage.setItem('yt-player-quality', JSON.stringify({
      data: JSON.stringify({ quality: 1080, previousQuality: 1080 }),
      expiration: Date.now() + 31536000000,
      creation: Date.now()
    }));
  } catch (_) {}

  var styleId = 'yor-adblock-style';
  if (!document.getElementById(styleId)) {
    var st = document.createElement('style');
    st.id = styleId;
    st.textContent = [
      'ytm-promoted-sparkles-web-renderer,',
      'ytm-promoted-video-renderer,',
      'ytd-ad-slot-renderer,',
      'ytd-in-feed-ad-layout-renderer,',
      'ytm-companion-slot-renderer,',
      'ytm-statement-banner-renderer,',
      'ytm-mealbar-promo-renderer,',
      '.ytp-ad-overlay-container,',
      '.ytp-ad-image-overlay,',
      '.ytp-ad-text-overlay,',
      '.ytp-ad-message-container,',
      '.ad-showing .ytp-ad-player-overlay,',
      '.ad-showing .ytp-ad-player-overlay-layout {',
      '  display: none !important;',
      '}'
    ].join('\n');
    (document.head || document.documentElement).appendChild(st);
  }

  function applyPreferred1080p(player) {
    try {
      if (!player) return;
      var vid = '';
      if (typeof player.getVideoData === 'function') {
        var vd = player.getVideoData();
        if (vd && vd.video_id) vid = vd.video_id;
      }
      var curKey = vid || location.href;
      if (window.__yorLastQualityKey === curKey) return;
      if (typeof player.getAvailableQualityLevels !== 'function') return;
      var levels = player.getAvailableQualityLevels();
      if (!levels || !levels.length) return;
      var order = ['hd1080', 'hd720', 'large', 'medium', 'small', 'tiny'];
      var target = null;
      for (var i = 0; i < order.length; i++) {
        if (levels.indexOf(order[i]) !== -1) {
          target = order[i];
          break;
        }
      }
      if (!target) return;
      if (typeof player.setPlaybackQualityRange === 'function') {
        player.setPlaybackQualityRange(target, target);
      }
      if (typeof player.setPlaybackQuality === 'function') {
        player.setPlaybackQuality(target);
      }
      window.__yorLastQualityKey = curKey;
    } catch (_) {}
  }

  function cleanAds() {
    try {
      var skipSelectors = [
        '.ytp-ad-skip-button',
        '.ytp-ad-skip-button-modern',
        '.ytp-skip-ad-button',
        'button.ytp-ad-skip-button-modern',
        '[id^="skip-button"] button',
        '[id^="skip-button"]'
      ];
      for (var i = 0; i < skipSelectors.length; i++) {
        var btn = document.querySelector(skipSelectors[i]);
        if (btn && typeof btn.click === 'function') {
          btn.click();
        }
      }

      var player = document.querySelector('#movie_player, .html5-video-player');
      var isAd = player && (
        player.classList.contains('ad-showing') ||
        player.classList.contains('ad-interrupting')
      );
      if (isAd) {
        var video = document.querySelector('video.html5-main-video, video');
        if (video) {
          video.muted = true;
          if (isFinite(video.duration) && video.duration > 0) {
            video.currentTime = video.duration;
          } else {
            video.playbackRate = 16;
          }
        }
      } else if (player) {
        applyPreferred1080p(player);
      }
    } catch (_) {}
  }

  cleanAds();
  setInterval(cleanAds, 250);
  try {
    var obs = new MutationObserver(cleanAds);
    obs.observe(document.documentElement, {
      childList: true,
      subtree: true,
      attributes: true,
      attributeFilter: ['class']
    });
  } catch (_) {}
})();
''';

Uri normalizeToMobileYoutubeUri(Uri url) {
  final host = url.host.toLowerCase();
  if (host == 'www.youtube.com' || host == 'youtube.com') {
    return url.replace(host: 'm.youtube.com');
  }
  return url;
}

class YoutubeWebViewPage extends StatefulWidget {
  const YoutubeWebViewPage({super.key, required this.initialUrl});

  final Uri initialUrl;

  @override
  State<YoutubeWebViewPage> createState() => _YoutubeWebViewPageState();
}

class _YoutubeWebViewPageState extends State<YoutubeWebViewPage> {
  late final WebViewController _controller;
  int _progress = 0;
  bool _confirmDialogOpen = false;

  @override
  void initState() {
    super.initState();
    final targetUri = normalizeToMobileYoutubeUri(widget.initialUrl);
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setUserAgent(_kMobileChromeUserAgent)
      ..setBackgroundColor(const Color(0xFF0F0F0F))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (pct) {
            if (!mounted) return;
            setState(() => _progress = pct.clamp(0, 100));
            if (pct >= 30) {
              _controller.runJavaScript(_kYoutubeAdBlockJs).catchError((_) {});
            }
          },
          onPageFinished: (_) {
            _controller.runJavaScript(_kYoutubeAdBlockJs).catchError((_) {});
          },
          onNavigationRequest: (NavigationRequest request) {
            final lower = request.url.toLowerCase();
            if (lower.startsWith('intent://') ||
                lower.startsWith('vnd.youtube:') ||
                lower.startsWith('youtube://') ||
                lower.startsWith('market://')) {
              return NavigationDecision.prevent;
            }
            for (final adHost in _kBlockedAdHosts) {
              if (lower.contains(adHost)) {
                return NavigationDecision.prevent;
              }
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(targetUri);
  }

  Future<void> _handleBackPressed() async {
    if (await _controller.canGoBack()) {
      await _controller.goBack();
      return;
    }
    if (!mounted || _confirmDialogOpen) return;
    _confirmDialogOpen = true;
    try {
      final shouldLeave = await showDialog<bool>(
        context: context,
        barrierDismissible: true,
        builder: (ctx) => AlertDialog(
          backgroundColor: const Color(0xFF212121),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(color: Color(0xFF333333)),
          ),
          titlePadding: const EdgeInsets.fromLTRB(20, 14, 10, 6),
          title: Row(
            children: [
              const Expanded(
                child: Text(
                  'Kembali ke Home?',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              IconButton(
                tooltip: 'Tutup',
                icon: const Icon(Icons.close, color: Colors.white70, size: 22),
                onPressed: () => Navigator.of(ctx).pop(false),
              ),
            ],
          ),
          content: const Text(
            'Apakah Anda yakin ingin keluar dari halaman ini dan kembali ke Home?',
            style: TextStyle(fontSize: 13.5, color: Colors.white70, height: 1.4),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text(
                'Tetap di Sini',
                style: TextStyle(color: Colors.white70),
              ),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF0033),
                foregroundColor: Colors.white,
              ),
              child: const Text('Kembali ke Home'),
            ),
          ],
        ),
      );
      if (shouldLeave == true && mounted) {
        Navigator.of(context).pop();
      }
    } finally {
      _confirmDialogOpen = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope<Object?>(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        _handleBackPressed();
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF0F0F0F),
        body: SafeArea(
          child: Stack(
            children: [
              WebViewWidget(controller: _controller),
              if (_progress < 100)
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: LinearProgressIndicator(
                    value: _progress / 100.0,
                    minHeight: 2,
                    backgroundColor: Colors.transparent,
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Color(0xFFFF0033),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
