
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/inventaris_model.dart';
import 'inventaris_data_source.dart';

abstract class InventarisApiDataSource implements InventarisDataSource {}

class InventarisApiDataSourceImpl implements InventarisApiDataSource {
  final String baseUrl;
  final http.Client client;

  InventarisApiDataSourceImpl({
    this.baseUrl = "http://localhost:3000/inventaris",
    http.Client? client,
  }) : client = client ?? http.Client();

  String _extractError(http.Response response, String defaultMsg) {
    try {
      final body = jsonDecode(response.body);
      if (body is Map && body.containsKey('error')) return body['error'].toString();
      if (body is Map && body.containsKey('message')) return body['message'].toString();
    } catch (_) {}
    return "$defaultMsg (Status: ${response.statusCode})";
  }

  @override
  Future<List<InventarisModel>> getAllInventaris() async {
    http.Response response;
    try {
      response = await client.get(Uri.parse(baseUrl)).timeout(const Duration(seconds: 5));
    } catch (e) {
      throw Exception("Gagal terhubung ke REST API ($baseUrl).\nPastikan backend inventaris-api sudah berjalan.");
    }

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((item) => InventarisModel.fromJson(item as Map<String, dynamic>)).toList();
    }
    throw Exception(_extractError(response, "Gagal memuat data"));
  }

  @override
  Future<void> addInventaris(InventarisModel inventaris) async {
    http.Response response;
    try {
      response = await client.post(
        Uri.parse(baseUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(inventaris.toJson()),
      ).timeout(const Duration(seconds: 5));
    } catch (e) {
      throw Exception("Gagal terhubung ke REST API ($baseUrl): $e");
    }

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception(_extractError(response, "Gagal menambahkan data"));
    }
  }

  @override
  Future<void> updateInventaris(int id, InventarisModel inventaris) async {
    http.Response response;
    try {
      response = await client.put(
        Uri.parse("$baseUrl/$id"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(inventaris.toJson()),
      ).timeout(const Duration(seconds: 5));
    } catch (e) {
      throw Exception("Gagal terhubung ke REST API ($baseUrl): $e");
    }

    if (response.statusCode != 200) {
      throw Exception(_extractError(response, "Gagal memperbarui data"));
    }
  }

  @override
  Future<void> deleteInventaris(int id) async {
    http.Response response;
    try {
      response = await client.delete(Uri.parse("$baseUrl/$id")).timeout(const Duration(seconds: 5));
    } catch (e) {
      throw Exception("Gagal terhubung ke REST API ($baseUrl): $e");
    }

    if (response.statusCode != 200) {
      throw Exception(_extractError(response, "Gagal menghapus data"));
    }
  }
}
