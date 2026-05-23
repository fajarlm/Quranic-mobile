import 'package:flutter/material.dart';
import '../models/surah.dart';
import '../screens/detail_surah_screen.dart';

class SurahCardWidget extends StatelessWidget {
  final Surah surah;

  const SurahCardWidget({super.key, required this.surah});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailSurahScreen(surah: surah),
            ),
          );
        },
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Stack(
          alignment: Alignment.center,
          children: [
            const Icon(Icons.star_border_outlined, size: 40, color: Color(0xFF1B4242)),
            Text(
              surah.nomor.toString(),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            ),
          ],
        ),
        title: Text(
          surah.namaLatin,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          '${surah.tempatTurun} • ${surah.jumlahAyat} Ayat',
          style: const TextStyle(color: Colors.grey, fontSize: 12),
        ),
        trailing: Text(
          surah.nama,
          style: const TextStyle(
            color: Color(0xFF1B4242),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
