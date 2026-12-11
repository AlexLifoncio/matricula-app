import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/api_config.dart';

class ApiService {
  static const String baseUrl = ApiConfig.baseUrl;
  // ---------- SEGURIDAD ----------
  static Future<Map<String, dynamic>?> login(String login, String clave) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/seguridad/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'login': login, 'clave': clave}),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data['idusuario'] != null) {
        return Map<String, dynamic>.from(data);
      }
    }
    return null;
  }

  // ---------- ALUMNOS ----------
  static Future<List<dynamic>> getAlumnos() async {
    final response = await http.get(Uri.parse('$baseUrl/api/alumno'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body) as List<dynamic>;
    }
    throw Exception('Error al cargar alumnos');
  }

  static Future<void> createAlumno(Map<String, dynamic> alumno) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/alumno'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(alumno),
    );
    if (response.statusCode != 200) {
      throw Exception('Error al registrar alumno');
    }
  }

  static Future<void> updateAlumno(int id, Map<String, dynamic> alumno) async {
    final response = await http.put(
      Uri.parse('$baseUrl/api/alumno/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(alumno),
    );
    if (response.statusCode != 200) {
      throw Exception('Error al actualizar alumno');
    }
  }

  static Future<void> deleteAlumno(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/api/alumno/$id'));
    if (response.statusCode != 200) {
      throw Exception('Error al eliminar alumno');
    }
  }

  // ---------- MATRÍCULAS ----------
  static Future<List<dynamic>> getMatriculas() async {
    final response = await http.get(Uri.parse('$baseUrl/api/matricula'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body) as List<dynamic>;
    }
    throw Exception('Error al cargar matrículas');
  }
}
