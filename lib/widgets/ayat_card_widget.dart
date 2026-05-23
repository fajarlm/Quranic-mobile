import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/quran_provider.dart';

class AyatCardWidget extends StatelessWidget {
  final Map<String, dynamic> ayat;
  final String surahName;
  final int surahNomor;

  const AyatCardWidget({
    super.key,
    required this.ayat,
    required this.surahName,
    required this.surahNomor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 14,
                backgroundColor: const Color(0xFF1B4242),
                child: Text(
                  ayat['nomorAyat'].toString(),
                  style: const TextStyle(color: Colors.white, fontSize: 10),
                ),
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.share_outlined, size: 20),
                onPressed: () {
                  // Share functionality
                },
              ),
              Consumer<QuranProvider>(
                builder: (context, quranProvider, child) {
                  final isBookmarked = quranProvider.lastReadSurah == surahName &&
                      quranProvider.lastReadAyat == ayat['nomorAyat'];
                  return IconButton(
                    icon: Icon(
                      isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                      size: 20,
                      color: isBookmarked ? const Color(0xFF1B4242) : null,
                    ),
                    onPressed: () {
                      quranProvider.saveLastRead(
                        surahName,
                        ayat['nomorAyat'],
                        surahNomor,
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Tersimpan di Terakhir Dibaca: $surahName Ayat ${ayat['nomorAyat']}'),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          ayat['teksArab'],
          textAlign: TextAlign.right,
          style: GoogleFonts.amiri(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            height: 2,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          ayat['teksLatin'],
          style: const TextStyle(
            color: Color(0xFF1B4242),
            fontSize: 14,
            fontStyle: FontStyle.italic,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          ayat['teksIndonesia'],
          style: const TextStyle(fontSize: 14),
        ),
        const Divider(height: 48, thickness: 1),
      ],
    );
  }
}
