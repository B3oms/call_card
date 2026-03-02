import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  
  static const Color oliveGreen = Color(0xFF6B8E23);
  static const Color lightGreen = Color(0xFFE8F5E9);
  static const Color flowerPink = Color(0xFFF8BBD0);

  final String email = 'mailto:icyjemt@gmail.com';
  final String github = 'https://github.com/B3oms';
  final String imageLink = 'https://www.instagram.com/iceegemm/';

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightGreen,
      body: Stack(
        children: [
          CustomPaint(
            size: Size.infinite,
            painter: FlowerDropletBackgroundPainter(),
          ),

          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () => _launch(imageLink),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 160,
                        height: 160,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          gradient: RadialGradient(
                            colors: [
                              Colors.green.withOpacity(0.15),
                              Colors.transparent,
                            ],
                            stops: const [0.0, 1.0],
                            radius: 0.8,
                          ),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.green.withOpacity(0.3),
                              blurRadius: 12,
                              spreadRadius: 2,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            'assets/pics/Profile.png',
                            height: 140,
                            width: 140,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  decoration: BoxDecoration(
                    color: oliveGreen,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'Iceegemm',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                ),
                const SizedBox(height: 8),

                const Text(
                  'BSIT STUDENT / ANAK NG NANAY KO',
                  style: TextStyle(
                    color: Colors.black54,
                    fontSize: 12,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 25),

                GestureDetector(
                  onTap: () => _launch(email),
                  child: _InfoBox(
                    text: 'EMAIL: icyjemt@gmail.com',
                    borderColor: oliveGreen,
                  ),
                ),
                const SizedBox(height: 12),

                GestureDetector(
                  onTap: () => _launch(github),
                  child: _InfoBox(
                    text: 'GITHUB: GITHUB.COM/B30MS',
                    borderColor: oliveGreen,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoBox extends StatelessWidget {
  final String text;
  final Color borderColor;

  const _InfoBox({
    required this.text,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: Border.all(color: borderColor, width: 1.5),
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 12,
          letterSpacing: 1,
        ),
      ),
    );
  }
}
class FlowerDropletBackgroundPainter extends CustomPainter {
  final Random random = Random();

  @override
  void paint(Canvas canvas, Size size) {
    final flowerPaint = Paint()..style = PaintingStyle.fill;

    for (int i = 0; i < 50; i++) {
      final dx = random.nextDouble() * size.width;
      final dy = random.nextDouble() * size.height;
      final radius = 4 + random.nextDouble() * 6;
      flowerPaint.color =
          Colors.pink.shade100.withOpacity(0.7 + random.nextDouble() * 0.3);
      canvas.drawCircle(Offset(dx, dy), radius, flowerPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
