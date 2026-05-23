import 'package:dio/dio.dart';
import '../models/surah.dart';

class ApiService {
  final Dio _dio = Dio();
  final String _baseUrl = 'https://equran.id/api/v2';

  Future<List<Surah>> getSurahList() async {
    try {
      final response = await _dio.get('$_baseUrl/surat');
      if (response.statusCode == 200) {
        List data = response.data['data'];
        return data.map((json) => Surah.fromJson(json)).toList();
      } else {
        throw Exception('Gagal memuat daftar surah');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<Map<String, dynamic>> getDetailSurah(int nomor) async {
    try {
      final response = await _dio.get('$_baseUrl/surat/$nomor');
      if (response.statusCode == 200) {
        return response.data['data'];
      } else {
        throw Exception('Gagal memuat detail surah');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
