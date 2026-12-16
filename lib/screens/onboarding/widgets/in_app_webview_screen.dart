import 'package:wedlock_application/resources/widgets/wedlock_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../../resources/colors/app_color.dart';

class InAppWebViewScreen extends StatefulWidget {
  final String url;
  final String title;

  const InAppWebViewScreen({
    super.key,
    required this.url,
    required this.title,
  });

  @override
  State<InAppWebViewScreen> createState() => _InAppWebViewScreenState();
}

class _InAppWebViewScreenState extends State<InAppWebViewScreen> {
  late final WebViewController _controller;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setUserAgent(
        "Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Mobile Safari/537.36",
      )
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (String url) {
            if (mounted) setState(() => _isLoading = true);
          },
          onPageFinished: (String url) {
            // The site is a JS single-page app (~6MB bundle): the page
            // "finishes" long before anything is drawn, so keep the spinner
            // until the React root actually has content.
            _waitForRender();
          },
          onWebResourceError: (WebResourceError error) {
            debugPrint(
                'WebView error: ${error.errorCode} ${error.description} (${error.url})');
            if (mounted) {
              setState(() {
                _isLoading = false;
                _error = error.description;
              });
            }
          },
        ),
      )
      ..setOnConsoleMessage((m) => debugPrint('WebView console: ${m.message}'))
      ..loadRequest(Uri.parse(widget.url));
  }

  Future<void> _waitForRender() async {
    for (var i = 0; i < 60 && mounted; i++) {
      try {
        final r = await _controller.runJavaScriptReturningResult(
            "document.getElementById('root') ? document.getElementById('root').childElementCount : 0");
        if ((int.tryParse(r.toString()) ?? 0) > 0) break;
      } catch (_) {}
      await Future.delayed(const Duration(milliseconds: 500));
    }
    if (mounted) {
      await _injectFontFamily();
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _injectFontFamily() async {
    try {
      await _controller.runJavaScript("""
        (function() {
          var id = 'wedlock-font-override';
          if (document.getElementById(id)) return;
          var style = document.createElement('style');
          style.id = id;
          style.textContent = "html, body, p, li, h1, h2, h3, h4, h5, h6, span, div, a { font-family: 'Poppins', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif !important; }";
          (document.head || document.documentElement).appendChild(style);
        })();
      """);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.close, color: AppColor.blackColor),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          widget.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: WedlockAppBar.pageTitle,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.open_in_browser, color: AppColor.blackColor),
            tooltip: "Open in browser",
            onPressed: () {
              launchUrl(
                Uri.parse(widget.url),
                mode: LaunchMode.externalApplication,
              );
            },
          ),
        ],
        centerTitle: true,
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (_error != null)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("Couldn't load page\n$_error",
                        textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () => launchUrl(Uri.parse(widget.url),
                          mode: LaunchMode.externalApplication),
                      child: const Text("Open in browser"),
                    ),
                  ],
                ),
              ),
            ),
          if (_isLoading)
            const Center(
              child: CircularProgressIndicator(color: AppColor.secondaryColor),
            ),
        ],
      ),
    );
  }
}

