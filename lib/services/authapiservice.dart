import 'dart:convert';
import 'package:bcs/config/constants.dart';
import 'package:http/http.dart' as http;


class AuthApiServices {

  static final String baseUrl = AppConfig.baseUrl;


    Future<Map<String, dynamic>> register(Map<String, dynamic> data) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/register-client-user'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(data),
      );

      print('▶ POST $baseUrl');
      print('⌛ Status Code: ${response.statusCode}');
      print('📦 Response Body: ${response.body}');

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to add BMI');
      }
    } catch (e) {
      print('Error : $e');
      rethrow; 
    }
  }

  Future<Map<String, dynamic>> login(Map<String, dynamic> data) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/login-client-user'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(data),
      );

      print("Status Code: ${response.statusCode}");
      // print("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to add BMI');
      }
    } catch (e) {
      print('Error : $e');
      rethrow;
    }
  }
}