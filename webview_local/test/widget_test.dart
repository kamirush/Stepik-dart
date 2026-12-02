import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_platform_interface/webview_flutter_platform_interface.dart';
import 'package:webview_local_example/main.dart';

void main() {
  testWidgets('Loads the local page and sends confirmation to JavaScript', (
    tester,
  ) async {
    final platform = _TestWebViewPlatform();
    WebViewPlatform.instance = platform;

    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.byType(WebViewWidget), findsOneWidget);
    final controller = platform.controller;
    expect(controller.loadedAsset, 'assets/index.html');
    expect(controller.javaScriptMode, JavaScriptMode.unrestricted);
    expect(controller.channel.name, 'MyJSChannel');

    const message = 'Hello Flutter from Javascript';
    controller.channel.onMessageReceived(
      const JavaScriptMessage(message: message),
    );
    await tester.pumpAndSettle();

    expect(find.text(message), findsOneWidget);
    await tester.tap(find.text('Хорошо'));
    await tester.pumpAndSettle();

    expect(find.text(message), findsNothing);
    expect(controller.executedScript, 'sendOK()');
  });
}

class _TestWebViewPlatform extends WebViewPlatform {
  late _TestWebViewController controller;

  @override
  PlatformWebViewController createPlatformWebViewController(
    PlatformWebViewControllerCreationParams params,
  ) => controller = _TestWebViewController(params);

  @override
  PlatformWebViewWidget createPlatformWebViewWidget(
    PlatformWebViewWidgetCreationParams params,
  ) => _TestWebViewWidget(params);
}

class _TestWebViewController extends PlatformWebViewController {
  _TestWebViewController(super.params) : super.implementation();

  JavaScriptMode? javaScriptMode;
  late JavaScriptChannelParams channel;
  String? loadedAsset;
  String? executedScript;

  @override
  Future<void> setJavaScriptMode(JavaScriptMode javaScriptMode) async {
    this.javaScriptMode = javaScriptMode;
  }

  @override
  Future<void> addJavaScriptChannel(JavaScriptChannelParams params) async {
    channel = params;
  }

  @override
  Future<void> loadFlutterAsset(String key) async {
    loadedAsset = key;
  }

  @override
  Future<void> runJavaScript(String javaScript) async {
    executedScript = javaScript;
  }
}

class _TestWebViewWidget extends PlatformWebViewWidget {
  _TestWebViewWidget(super.params) : super.implementation();

  @override
  Widget build(BuildContext context) => const SizedBox.expand();
}
