import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:http/http.dart' as http;

class DoniaPayService {
  final String apiKey;
  final String baseUrl = "https://api.doniapay.com/v2/order/synchronize";

  DoniaPayService({required this.apiKey});

  Future<Map<String, dynamic>> preparePayment(Map<String, dynamic> rawData) async {
    String payload = base64.encode(utf8.encode(json.encode(rawData)));
    
    var key = utf8.encode(apiKey);
    var bytes = utf8.encode(payload);
    var hmacSha256 = Hmac(sha256, key);
    var digest = hmacSha256.convert(bytes);
    String signature = digest.toString();

    final response = await http.post(
      Uri.parse('$baseUrl/prepare'),
      headers: {
        "X-Signature-Key": apiKey,
        "donia-signature": signature,
        "Content-Type": "application/json",
      },
      body: json.encode({'dp_payload': payload}),
    );

    return json.decode(response.body);
  }

  Future<Map<String, dynamic>> confirmPayment(String transactionId) async {
    final response = await http.post(
      Uri.parse('$baseUrl/confirm'),
      headers: {
        "X-Signature-Key": apiKey,
        "Content-Type": "application/json",
      },
      body: json.encode({"transaction_id": transactionId}),
    );

    return json.decode(response.body);
  }
}
