import 'dart:convert';
import 'package:http/http.dart' as http;

class ScannerApiService {
  static const String apiUrl = 'https://posclient.pspldemo.in/update-temp-barcode';

  Future<bool> sendBarcodeData({required String email, required String code}) async {
    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'code': code,
        }),
      );

      if (response.statusCode == 200) {
        print("✅ Barcode sent successfully: ${response.body}");
        return true;
      } else {
        print("❌ Failed to send barcode: ${response.statusCode} - ${response.body}");
        return false;
      }
    } catch (e) {
      print("❌ Error: $e");
      return false;
    }
  }
}
