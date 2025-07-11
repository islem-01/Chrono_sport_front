import 'package:chrono_sports_events/pages/LanguageSelector.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'main_page.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}
class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late VideoPlayerController _controller;
  String _selectedLanguage = '';

  late AnimationController _animController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _controller = VideoPlayerController.asset('assets/chrono_sports_events.mp4')
      ..initialize().then((_) {
        setState(() {});
        _controller.setLooping(true);  // boucle la vidéo si tu veux
        _controller.play();
      });

    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeIn),
    );

    _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeInOut),
    );

    // Animation apparition choix langue au démarrage
    _animController.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _animController.dispose();
    super.dispose();
  }

  void _onLanguageSelected(String langCode) {
    setState(() {
      _selectedLanguage = langCode;
    });

    _controller.pause();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const MainPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _controller.value.isInitialized
          ? Stack(
        children: [
          Container(color: Colors.black),
          Center(
            child: SizedBox(
              height: MediaQuery.of(context).size.height,
              child: AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: VideoPlayer(_controller),
              ),
            ),
          ),
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 30),
                  padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),

                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        "Choisissez la langue",
                        style: TextStyle(
                          color: Color(0xFFE7060E),
                          fontSize: 10,

                        ),
                      ),
                      const SizedBox(height: 12),
                      LanguageSelector(onLanguageChanged: _onLanguageSelected),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      )
          : const SizedBox.shrink(),
    );


  }
}
