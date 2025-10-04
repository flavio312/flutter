import 'dart:convert';
import 'package:http/http.dart' as http;

class HttpClient {
  final String baseUrl;

  HttpClient({this.baseUrl = "http://98.90.60.196:3000/api"});

  Future<dynamic> get({required String endpoint}) async {
    final url = Uri.parse('$baseUrl$endpoint');
    final response = await http.get(url);

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body);
    } else {
      throw Exception("GET Error: ${response.statusCode} - ${response.body}");
    }
  }

  Future<dynamic> post({required String endpoint, required Map<String, dynamic> body}) async {
    final url = Uri.parse('$baseUrl$endpoint');
    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(body),
    );

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body);
    } else {
      throw Exception("POST Error: ${response.statusCode} - ${response.body}");
    }
  }

  Future<dynamic> put({required String endpoint, required Map<String, dynamic> body}) async {
    final url = Uri.parse('$baseUrl$endpoint');
    final response = await http.put(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(body),
    );

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body);
    } else {
      throw Exception("PUT Error: ${response.statusCode} - ${response.body}");
    }
  }

  Future<void> delete({required String endpoint}) async {
    final url = Uri.parse('$baseUrl$endpoint');
    final response = await http.delete(url);

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception("DELETE Error: ${response.statusCode} - ${response.body}");
    }
  }
}
