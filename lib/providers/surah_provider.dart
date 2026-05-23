import 'package:flutter/material.dart';
import '../models/surah.dart';
import '../services/api_service.dart';

class SurahProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  List<Surah> _allSurah = []; // Cache semua surah
  List<Surah> _surahList = []; // List yang ditampilkan (bisa difilter)
  bool _isLoading = false;
  String _errorMessage = '';

  List<Surah> get surahList => _surahList;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  Future<void> fetchSurahList() async {
    if (_allSurah.isNotEmpty) {
      _surahList = _allSurah;
      notifyListeners();
      return;
    }

    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      _allSurah = await _apiService.getSurahList();
      _surahList = _allSurah;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Fitur Search Tanpa API Call
  void searchSurah(String query) {
    if (query.isEmpty) {
      _surahList = _allSurah;
    } else {
      _surahList = _allSurah.where((s) => 
        s.namaLatin.toLowerCase().contains(query.toLowerCase())
      ).toList();
    }
    notifyListeners();
  }
}
