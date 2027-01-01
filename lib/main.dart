
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PixoraApp());
}

const Color bg = Color(0xFF0B0A12);
const Color surface = Color(0xFF191625);
const Color purple = Color(0xFF9B75FF);
const Color pink = Color(0xFFE879F9);

class PixoraApp extends StatelessWidget {
  const PixoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PIXORA AI',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: purple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<void> _openGallery(BuildContext context) async {
    try {
      final picker = ImagePicker();
      final image = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 95,
      );

      if (image != null && context.mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PhotoEditorPage(
              image: File(image.path),
            ),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Fotoğraf seçilemedi: $e')),
        );
      }
    }
  }

  void _comingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature yakında PIXORA AI içinde olacak!'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bg,
        titleSpacing: 20,
        title: const Row(
          children: [
            Icon(Icons.auto_awesome, color: purple),
            SizedBox(width: 9),
            Text(
              'PIXORA',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                letterSpacing: 2,
              ),
            ),
            SizedBox(width: 5),
            Text(
              'AI',
              style: TextStyle(
                color: purple,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => _comingSoon(context, 'Ayarlar'),
            icon: const Icon(Icons.settings_outlined),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 30),
        children: [
          _heroSection(),
          const SizedBox(height: 28),

          const Text(
            'YARATICI STÜDYO',
            style: TextStyle(
              color: Colors.white54,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 14),

          _featureCard(
            context,
            icon: Icons.auto_awesome,
            title: 'AI Görsel Oluştur',
            subtitle: 'Hayalindeki görseli metinden üret.',
            color: purple,
            onTap: () => _comingSoon(context, 'AI Görsel Oluşturma'),
          ),
          _featureCard(
            context,
            icon: Icons.photo_camera_back_outlined,
            title: 'Fotoğraf Düzenle',
            subtitle: 'Galerinden fotoğraf seç ve düzenlemeye başla.',
            color: pink,
            onTap: () => _openGallery(context),
          ),
          _featureCard(
            context,
            icon: Icons.movie_creation_outlined,
            title: 'AI Video Oluştur',
            subtitle: 'Fikirlerini kısa videolara dönüştür.',
            color: Colors.cyanAccent,
            onTap: () => _comingSoon(context, 'AI Video'),
          ),
          _featureCard(
            context,
            icon: Icons.animation_outlined,
            title: 'Fotoğraftan Video',
            subtitle: 'Fotoğraflarına hareket kazandır.',
            color: Colors.orangeAccent,
            onTap: () => _comingSoon(context, 'Fotoğraftan Video'),
          ),
          _featureCard(
            context,
            icon: Icons.face_retouching_natural,
            title: 'Sanal Influencer Stüdyosu',
            subtitle: 'Kurgusal karakterler ve tutarlı görünümler oluştur.',
            color: Colors.pinkAccent,
            onTap: () => _comingSoon(context, 'Sanal Influencer'),
          ),

          const SizedBox(height: 22),
          _bottomBanner(),
          const SizedBox(height: 25),

          const Center(
            child: Text(
              'PIXORA AI  •  CREATE BEYOND LIMITS',
              style: TextStyle(
                color: Colors.white30,
                fontSize: 10,
                letterSpacing: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _heroSection() {
    return Container(
      padding: const EdgeInsets.all(23),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF38215E),
            Color(0xFF21152F),
            Color(0xFF171321),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color: purple.withValues(alpha: 0.35),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 7,
            ),
            decoration: BoxDecoration(
              color: purple.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              '✦  AI CREATIVE STUDIO',
              style: TextStyle(
                color: Color(0xFFD5BFFF),
                fontSize: 10,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ),
          const SizedBox(height: 22),
          const Text(
            'Hayal et.\nOluştur.\nSınırları aş.',
            style: TextStyle(
              fontSize: 32,
              height: 1.15,
              fontWeight: FontWeight.w900,
              letterSpacing: -1,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Yaratıcılığını yapay zekânın gücüyle keşfet.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 23),
          Row(
            children: [
              const Icon(
                Icons.bolt,
                color: Color(0xFFE9C7FF),
                size: 19,
              ),
              const SizedBox(width: 7),
              const Text(
                'Yeni nesil yaratıcı deneyim',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _featureCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.06),
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Row(
            children: [
              Container(
                width: 51,
                height: 51,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(icon, color: color, size: 25),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Colors.white54,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                size: 15,
                color: Colors.white38,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bottomBanner() {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: const Color(0xFF171321),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: purple.withValues(alpha: 0.2),
        ),
      ),
      child: const Row(
        children: [
          Icon(Icons.auto_awesome, color: purple, size: 25),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Yaratıcılığın için yeni araçlar hazırlanıyor.',
              style: TextStyle(
                fontSize: 12,
                color: Colors.white70,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PhotoEditorPage extends StatefulWidget {
  final File image;

  const PhotoEditorPage({
    super.key,
    required this.image,
  });

  @override
  State<PhotoEditorPage> createState() => _PhotoEditorPageState();
}

class _PhotoEditorPageState extends State<PhotoEditorPage> {
  final TextEditingController promptController =
      TextEditingController();

  @override
  void dispose() {
    promptController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Fotoğraf Stüdyosu',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Image.file(
              widget.image,
              height: 340,
              width: double.infinity,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => const SizedBox(
                height: 250,
                child: Center(
                  child: Icon(Icons.broken_image, size: 50),
                ),
              ),
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'Nasıl düzenlemek istersin?',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: promptController,
            maxLines: 4,
            decoration: InputDecoration(
              hintText:
                  'Örnek: Arka planı gün batımı yap, sinematik görünüm ver...',
              filled: true,
              fillColor: surface,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'AI düzenleme motorunu bir sonraki aşamada bağlayacağız.',
                  ),
                ),
              );
            },
            icon: const Icon(Icons.auto_awesome),
            label: const Text('AI İLE DÜZENLE'),
            style: FilledButton.styleFrom(
              backgroundColor: purple,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 55),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
