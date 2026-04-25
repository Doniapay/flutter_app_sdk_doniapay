import 'package:flutter/material.dart';
import 'src/ui/donia_pay_webview.dart';

class DoniaPay {
  static Future<void> startPayment({
    required BuildContext context,
    required String paymentUrl,
    required String successUrl,
    required String cancelUrl,
    required Function(String status) onResult,
  }) async {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DoniaPayWebView(
          paymentUrl: paymentUrl,
          successUrl: successUrl,
          cancelUrl: cancelUrl,
          onResult: onResult,
        ),
      ),
    );
  }
}
