import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/surah_provider.dart';
import '../providers/quran_provider.dart';
import '../widgets/surah_card_widget.dart';
import 'detail_surah_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      context.read<SurahProvider>().fetchSurahList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'QuraFlutter',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Theme.of(context).primaryColor,
        elevation: 0,
      ),
      body: Column(
        children: [
          _buildHeader(),
          _buildSearchBar(),
          Expanded(
            child: Consumer<SurahProvider>(
              builder: (context, provider, child) {
                if (provider.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (provider.errorMessage.isNotEmpty) {
                  return Center(child: Text(provider.errorMessage));
                }
                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: provider.surahList.length,
                  itemBuilder: (context, index) {
                    final surah = provider.surahList[index];
                    return SurahCardWidget(surah: surah);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Assalamualaikum,',
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),
          const SizedBox(height: 8),
          const Text(
            'Mari Baca Al-Quran Hari Ini',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Consumer<QuranProvider>(
            builder: (context, quranProvider, child) {
              return GestureDetector(
                onTap: () {
                  if (quranProvider.lastReadSurahNomor != 0) {
                    final surah = context.read<SurahProvider>().surahList.firstWhere(
                          (s) => s.nomor == quranProvider.lastReadSurahNomor,
                        );
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailSurahScreen(surah: surah),
                      ),
                    );
                  }
                },
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.menu_book, color: Colors.white),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Terakhir Dibaca',
                            style: TextStyle(color: Colors.white70, fontSize: 12),
                          ),
                          Text(
                            quranProvider.lastReadSurah == 'Belum ada data'
                                ? quranProvider.lastReadSurah
                                : '${quranProvider.lastReadSurah} : Ayat ${quranProvider.lastReadAyat}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      if (quranProvider.lastReadSurahNomor != 0)
                        const Icon(Icons.arrow_forward_ios, color: Colors.white70, size: 14),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: TextField(
        onChanged: (value) => context.read<SurahProvider>().searchSurah(value),
        decoration: InputDecoration(
          hintText: 'Cari Nama Surah...',
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          filled: true,
          fillColor: Colors.grey[100],
        ),
      ),
    );
  }
}
