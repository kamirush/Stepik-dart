import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

enum MenuOptions { clearCache, clearCookies }

class WebViewPage extends StatefulWidget {
  const WebViewPage({super.key});

  @override
  State<WebViewPage> createState() => _WebViewPageState();
}

class _WebViewPageState extends State<WebViewPage> {
  late final WebViewController _webController = WebViewController()
    ..setJavaScriptMode(JavaScriptMode.unrestricted)
    ..setNavigationDelegate(
      NavigationDelegate(
        onProgress: (progress) {
          if (!mounted) return;
          setState(() => _progress = progress / 100);
        },
        onPageStarted: (url) => log('Новый сайт: $url'),
        onPageFinished: (_) => log('Страница полностью загружена'),
        onNavigationRequest: (request) {
          final host = Uri.tryParse(request.url)?.host;
          if (host == 'm.youtube.com') {
            log('Навигация заблокирована: ${request.url}');
            return NavigationDecision.prevent;
          }
          return NavigationDecision.navigate;
        },
      ),
    )
    ..loadRequest(Uri.https('flutter.dev'));

  double _progress = 0;

  @override
  Widget build(BuildContext context) {
    if (WebViewPlatform.instance == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('WebView')),
        body: const Center(
          child: Text('WebView доступен на Android, iOS и macOS.'),
        ),
      );
    }

    return PopScope<Object?>(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (!didPop) await _goBack();
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('WebView'),
          actions: [
            IconButton(
              icon: const Icon(Icons.arrow_back_ios),
              onPressed: _goBack,
            ),
            IconButton(
              icon: const Icon(Icons.arrow_forward_ios),
              onPressed: () async {
                if (await _webController.canGoForward()) {
                  await _webController.goForward();
                } else {
                  log('Нет записи в истории');
                }
              },
            ),
            IconButton(
              icon: const Icon(Icons.replay),
              onPressed: () => _webController.reload(),
            ),
            PopupMenuButton<MenuOptions>(
              onSelected: (option) async {
                switch (option) {
                  case MenuOptions.clearCache:
                    await _onClearCache();
                  case MenuOptions.clearCookies:
                    await _onClearCookies();
                }
              },
              itemBuilder: (context) => const [
                PopupMenuItem(
                  value: MenuOptions.clearCache,
                  child: Text('Удалить кеш'),
                ),
                PopupMenuItem(
                  value: MenuOptions.clearCookies,
                  child: Text('Удалить Cookies'),
                ),
              ],
            ),
          ],
        ),
        body: Column(
          children: [
            LinearProgressIndicator(
              value: _progress,
              color: Colors.red,
              backgroundColor: Colors.black,
            ),
            Expanded(child: WebViewWidget(controller: _webController)),
          ],
        ),
      ),
    );
  }

  Future<void> _goBack() async {
    if (await _webController.canGoBack()) {
      await _webController.goBack();
    } else {
      log('Нет записи в истории');
    }
  }

  Future<void> _onClearCookies() async {
    final hadCookies = await WebViewCookieManager().clearCookies();
    if (!mounted) return;
    final message = hadCookies ? 'Cookies удалены' : 'Сохранённых Cookies нет';
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _onClearCache() async {
    await _webController.clearCache();
    await _webController.clearLocalStorage();
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Кеш очищен')));
  }
}
