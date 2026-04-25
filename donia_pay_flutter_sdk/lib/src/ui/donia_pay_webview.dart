import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class DoniaPayWebView extends StatefulWidget {
  final String paymentUrl;
  final String successUrl;
  final String cancelUrl;
  final Function(String status) onResult;

  const DoniaPayWebView({
    super.key,
    required this.paymentUrl,
    required this.successUrl,
    required this.cancelUrl,
    required this.onResult,
  });

  @override
  State<DoniaPayWebView> createState() => _DoniaPayWebViewState();
}

class _DoniaPayWebViewState extends State<DoniaPayWebView> {
  late final WebViewController controller;

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (NavigationRequest request) {
            if (request.url.contains(widget.successUrl)) {
              Navigator.pop(context);
              widget.onResult("success");
              return NavigationDecision.prevent;
            }
            if (request.url.contains(widget.cancelUrl)) {
              Navigator.pop(context);
              widget.onResult("cancelled");
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.paymentUrl));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Secure Payment")),
      body: WebViewWidget(controller: controller),
    );
  }
}
