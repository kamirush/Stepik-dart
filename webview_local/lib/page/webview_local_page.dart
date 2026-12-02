import 'dart:async';

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewLocalPage extends StatefulWidget {
  const WebViewLocalPage({super.key});

  @override
  State<WebViewLocalPage> createState() => _WebViewLocalPageState();
}

class _WebViewLocalPageState extends State<WebViewLocalPage> {
  late final WebViewController? _controller;

  @override
  void initState() {
    super.initState();
    final controller = WebViewPlatform.instance == null
        ? null
        : WebViewController();
    _controller = controller;
    if (controller != null) {
      unawaited(_loadPage(controller));
    }
  }

  Future<void> _loadPage(WebViewController controller) async {
    await controller.setJavaScriptMode(JavaScriptMode.unrestricted);
    if (!mounted) return;
    await controller.addJavaScriptChannel(
      'MyJSChannel',
      onMessageReceived: (message) => _showMessage(controller, message.message),
    );
    if (!mounted) return;
    await controller.loadFlutterAsset('assets/index.html');
  }

  Future<void> _showMessage(
    WebViewController controller,
    String message,
  ) async {
    if (!mounted) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        content: Text(message, style: const TextStyle(fontSize: 35)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Хорошо'),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      await controller.runJavaScript('sendOK()');
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    return Scaffold(
      appBar: AppBar(title: const Text('WebView Local')),
      body: controller == null
          ? const Center(
              child: Text('WebView доступен на Android, iOS и macOS.'),
            )
          : WebViewWidget(controller: controller),
    );
  }
}
