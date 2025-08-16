
import 'package:bcs/services/authapiservice.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class RoleApiService {
  static final String baseUrl = AuthApiServices.baseUrl;

  Future<Map<String, dynamic>?> clientRole() async {
    try {
      // SharedPreferences prefs = await SharedPreferences.getInstance();
      // String? token = prefs.getString('token'); // Get token from SharedPreferences

      final response = await http.get(
        Uri.parse('$baseUrl/api/client-role'),
        headers: {
          'Content-Type': 'application/json',
        },
      );

      // print("response : $response");
      print("response  status code roles: ${response.statusCode}");
          
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        //  print("Decoded roles response: $data");
        return data['data']; 
        // return data['address']; // Assuming the response contains an 'address' field
      } else {
        throw Exception('Failed to load role');
      }
    } catch (e) {
      print("Error fetching latest role: $e");
      return null;
    }
  }

  Future<Map<String, dynamic>?> clientUrls() async {
    try {
      // SharedPreferences prefs = await SharedPreferences.getInstance();
      // String? token = prefs.getString('token'); // Get token from SharedPreferences

      final response = await http.get(
        Uri.parse('$baseUrl/api/client-urls'),
        headers: {
          'Content-Type': 'application/json',
        },
      );

      // print("response : $response");
      print("response  status code Urls: ${response.statusCode}");
          
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        //  print("Decoded urls response: $data");
        return data; 
        // return data['address']; // Assuming the response contains an 'address' field
      } else {
        throw Exception('Failed to load urls');
      }
    } catch (e) {
      print("Error fetching latest urls: $e");
      return null;
    }
  }

}