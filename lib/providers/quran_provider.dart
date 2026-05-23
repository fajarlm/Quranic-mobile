import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class QuranProvider with ChangeNotifier {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isPlaying = false;
  String? _currentAudioUrl;
  
  String? get currentAudioUrl => _currentAudioUrl;
  
  // Last Read data
  String _lastReadSurah = 'Belum ada data';
  int _lastReadAyat = 0;
  int _lastReadSurahNomor = 0;

  bool get isPlaying => _isPlaying;
  String get lastReadSurah => _lastReadSurah;
  int get lastReadAyat => _lastReadAyat;
  int get lastReadSurahNomor => _lastReadSurahNomor;

  QuranProvider() {
    _loadLastRead();
    _audioPlayer.playerStateStream.listen((state) {
      _isPlaying = state.playing;
      notifyListeners();
    });
  }

  // --- Audio Logic ---
  Future<void> playAudio(String url) async {
    try {
      if (_currentAudioUrl == url) {
        if (_isPlaying) {
          await _audioPlayer.pause();
        } else {
          await _audioPlayer.play();
        }
      } else {
        _currentAudioUrl = url;
        await _audioPlayer.setUrl(url);
        await _audioPlayer.play();
      }
    } catch (e) {
      debugPrint("Error playing audio: $e");
    }
    notifyListeners();
  }

  Future<void> stopAudio() async {
    await _audioPlayer.stop();
    _isPlaying = false;
    notifyListeners();
  }

  // --- Last Read Logic ---
  Future<void> saveLastRead(String surahName, int ayatNomor, int surahNomor) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('last_surah', surahName);
    await prefs.setInt('last_ayat', ayatNomor);
    await prefs.setInt('last_surah_nomor', surahNomor);

    _lastReadSurah = surahName;
    _lastReadAyat = ayatNomor;
    _lastReadSurahNomor = surahNomor;
    notifyListeners();
  }

  Future<void> _loadLastRead() async {
    final prefs = await SharedPreferences.getInstance();
    _lastReadSurah = prefs.getString('last_surah') ?? 'Belum ada data';
    _lastReadAyat = prefs.getInt('last_ayat') ?? 0;
    _lastReadSurahNomor = prefs.getInt('last_surah_nomor') ?? 0;
    notifyListeners();
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }
}
