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
];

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
