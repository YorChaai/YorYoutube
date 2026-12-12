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
    if (mounted) {
      Navigator.of(context).pop();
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
