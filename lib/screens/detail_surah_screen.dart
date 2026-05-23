import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../models/surah.dart';
import '../services/api_service.dart';
import '../providers/quran_provider.dart';
import '../widgets/ayat_card_widget.dart';

class DetailSurahScreen extends StatefulWidget {
  final Surah surah;

  const DetailSurahScreen({super.key, required this.surah});

  @override
  State<DetailSurahScreen> createState() => _DetailSurahScreenState();
}

class _DetailSurahScreenState extends State<DetailSurahScreen> {
  final ApiService _apiService = ApiService();
  bool _isLoading = true;
  List<dynamic> _ayatList = [];

  @override
  void initState() {
    super.initState();
    _fetchDetailSurah();
  }

  Future<void> _fetchDetailSurah() async {
    try {
      final data = await _apiService.getDetailSurah(widget.surah.nomor);
      setState(() {
        _ayatList = data['ayat'];
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.surah.namaLatin,
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Theme.of(context).primaryColor,
        iconTheme: const IconThemeData(color: Colors.white),
      ),  
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _ayatList.length + 1, // +1 untuk header banner
              itemBuilder: (context, index) {
                if (index == 0) {
                  return _buildBanner();
                }
                final ayat = _ayatList[index - 1];
                return AyatCardWidget(
                  ayat: ayat,
                  surahName: widget.surah.namaLatin,
                  surahNomor: widget.surah.nomor,
                );
              },
            ),
    );
  }

  Widget _buildBanner() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1B4242), Color(0xFF5C8374)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            widget.surah.namaLatin,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            widget.surah.arti,
            style: const TextStyle(color: Colors.white70, fontSize: 16),
          ),
          const Divider(color: Colors.white30, height: 32),
          Text(
            '${widget.surah.tempatTurun} • ${widget.surah.jumlahAyat} AYAT',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w500,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          Consumer<QuranProvider>(
            builder: (context, quranProvider, child) {
              final isThisSurahPlaying = quranProvider.isPlaying && 
                  quranProvider.currentAudioUrl == widget.surah.audioFull;
              return ElevatedButton.icon(
                onPressed: () {
                  quranProvider.playAudio(widget.surah.audioFull);
                },
                icon: Icon(isThisSurahPlaying ? Icons.pause : Icons.play_arrow),
                label: Text(isThisSurahPlaying ? 'Pause Murottal' : 'Putar Murottal'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF1B4242),
                ),
              );
            },
          ),
          const SizedBox(height: 16),
          if (widget.surah.nomor != 1 && widget.surah.nomor != 9)
            Text(
              'بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ',
              style: GoogleFonts.amiri(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
        ],
      ),
    );
  }
}
