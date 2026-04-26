import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Karena pakai Laragon, arahkan ke localhost laptop kamu
  static const String baseUrl = 'http://127.0.0.1:8000/api';

  // Fungsi Login
  static Future<Map<String, dynamic>> login(
    String email,
    String password,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Email atau Password salah!');
    }
  }

  // Fungsi Registrasi (Biar lengkap pas demo ditanya dosen)
  static Future<Map<String, dynamic>> register(
    String name,
    String email,
    String password,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'name': name, 'email': email, 'password': password}),
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Registrasi Gagal!');
    }
  }
}
