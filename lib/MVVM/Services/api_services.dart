import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiServices {
  ApiServices._interval();
  static final ApiServices _instance = ApiServices._interval();

  factory ApiServices() {
    return _instance;
  }
  Future parseData(String url, String apiKey) async {
    final response = await http.get(
      Uri.parse(url),
      headers: {"Authorization": apiKey},
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to load data: ${response.statusCode}");
    }
  }
}
