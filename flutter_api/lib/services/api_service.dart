import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/mahasiswa.dart';

class ApiService {
  // UNTUK FLUTTER WEB (Chrome)
  static const String baseUrl = "http://127.0.0.1:5000";

  static Future<List<Mahasiswa>> getMahasiswa() async {
    final response = await http.get(
      Uri.parse("$baseUrl/mahasiswa"),
      headers: {"Content-Type": "application/json"},
    );

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => Mahasiswa.fromJson(e)).toList();
    } else {
      throw Exception("Gagal mengambil data");
    }
  }

  static Future<void> tambahMahasiswa(Mahasiswa mhs) async {
    final response = await http.post(
      Uri.parse("$baseUrl/mahasiswa"),
      headers: {"Content-Type": "application/json"},
      body: json.encode(mhs.toJson()),
    );

    if (response.statusCode != 201) {
      throw Exception("Gagal menambah data");
    }
  }
}
