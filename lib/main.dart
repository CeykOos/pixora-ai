import 'package:flutter/material.dart';

void main() {
  runApp(const PixoraApp());
}

class PixoraApp extends StatelessWidget {
  const PixoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PIXORA AI',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF101018),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF9B75FF),
          brightness: Brightness.dark,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'PIXORA AI',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 20),
          const Text(
            'Hayal et. Oluştur. Düzenle.',
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Yaratıcılığın yeni adresi.',
            style: TextStyle(color: Colors.white60, fontSize: 16),
          ),
          const SizedBox(height: 30),
          _featureCard(
            Icons.auto_awesome,
            'AI Görsel Oluştur',
            'Yazdığın fikirleri görsele dönüştür.',
          ),
          _featureCard(
            Icons.photo_library_outlined,
            'Fotoğraf Düzenle',
            'Fotoğraflarını istediğin gibi değiştir.',
          ),
          _featureCard(
            Icons.checkroom,
            'Kıyafet Stüdyosu',
            'Farklı kıyafet ve tarzları dene.',
          ),
          _featureCard(
            Icons.palette_outlined,
            'Yaratıcı Tasarım',
            'Yeni stiller ve sanat eserleri oluştur.',
          ),
          const SizedBox(height: 25),
          const Center(
            child: Text(
              'PIXORA AI  •  CREATE BEYOND LIMITS',
              style: TextStyle(color: Colors.white38, fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _featureCard(
    IconData icon,
    String title,
    String subtitle,
  ) {
    return Card(
      color: const Color(0xFF1D1B29),
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(14),
        leading: CircleAvatar(
          backgroundColor: const Color(0xFF35264F),
          child: Icon(icon, color: const Color(0xFFB99AFF)),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(subtitle),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}
