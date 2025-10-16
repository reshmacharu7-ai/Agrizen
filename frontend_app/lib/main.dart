import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const AgriZenApp());
}

class AgriZenApp extends StatelessWidget {
  const AgriZenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AgriZenHomePage(),
    );
  }
}

class AgriZenHomePage extends StatefulWidget {
  const AgriZenHomePage({super.key});

  @override
  State<AgriZenHomePage> createState() => _AgriZenHomePageState();
}

class _AgriZenHomePageState extends State<AgriZenHomePage>
    with TickerProviderStateMixin {
  late AnimationController _colorController;
  late AnimationController _textController;
  late AnimationController _iconController;
  late Animation<Color?> _colorAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;
  late Animation<double> _iconAnimation;

  @override
  void initState() {
    super.initState();

    // Gradient animation
    _colorController =
    AnimationController(vsync: this, duration: const Duration(seconds: 6))
      ..repeat(reverse: true);
    _colorAnimation = ColorTween(
      begin: const Color(0xFF0F2027),
      end: const Color(0xFF2C5364),
    ).animate(CurvedAnimation(parent: _colorController, curve: Curves.easeInOut));

    // Text animation
    _textController =
    AnimationController(vsync: this, duration: const Duration(seconds: 2))
      ..forward();
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
        CurvedAnimation(parent: _textController, curve: Curves.elasticOut));
    _opacityAnimation = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: _textController, curve: Curves.easeIn));

    // Icon bounce animation
    _iconController =
    AnimationController(vsync: this, duration: const Duration(seconds: 2))
      ..repeat(reverse: true);
    _iconAnimation =
        Tween<double>(begin: 0, end: 15).animate(_iconController);
  }

  @override
  void dispose() {
    _colorController.dispose();
    _textController.dispose();
    _iconController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _colorAnimation,
      builder: (context, child) {
        return Scaffold(
          body: Stack(
            children: [
              // Animated gradient background
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      _colorAnimation.value!,
                      const Color(0xFF2C5364),
                      const Color(0xFF0F2027),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),

              // Animated background waves
              Positioned.fill(
                child: CustomPaint(
                  painter: WavePainter(),
                ),
              ),

              // Home page content
              Center(
                child: ScaleTransition(
                  scale: _scaleAnimation,
                  child: FadeTransition(
                    opacity: _opacityAnimation,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Title and bouncing icon
                        AnimatedBuilder(
                          animation: _iconAnimation,
                          builder: (context, child) {
                            return Transform.translate(
                              offset: Offset(0, -_iconAnimation.value),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'AgriZen',
                                    style: TextStyle(
                                      fontSize: 42,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white.withOpacity(0.95),
                                      shadows: const [
                                        Shadow(
                                          color: Colors.black26,
                                          offset: Offset(2, 2),
                                          blurRadius: 4,
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Icon(
                                    Icons.grass,
                                    color: Colors.lightGreenAccent.shade200,
                                    size: 32,
                                  ),
                                ],
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 12),

                        // Subtitle
                        Text(
                          'Empowering Farmers',
                          style: TextStyle(
                            fontSize: 20,
                            color:
                            Colors.greenAccent.shade100.withOpacity(0.9),
                            fontStyle: FontStyle.italic,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'Technology + Innovation for Agriculture',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white70,
                            letterSpacing: 0.8,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 40),

                        // Next page button
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const NextPage()),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.lightGreenAccent.shade200,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 32, vertical: 16),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20)),
                          ),
                          child: const Text(
                            'Next',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// Optional: Next page
class NextPage extends StatelessWidget {
  const NextPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'Next Page Content Here',
          style: TextStyle(fontSize: 24, color: Colors.greenAccent.shade100),
        ),
      ),
    );
  }
}

// Custom painter for background waves
class WavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.05)
      ..style = PaintingStyle.fill;

    final path = Path();
    for (double i = 0; i < size.width; i++) {
      double y = 20 * sin((i / size.width * 2 * pi) + DateTime.now().millisecondsSinceEpoch * 0.0005);
      if (i == 0) {
        path.moveTo(i, size.height / 2 + y);
      } else {
        path.lineTo(i, size.height / 2 + y);
      }
    }
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
