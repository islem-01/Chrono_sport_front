import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'main_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late AnimationController _logoFadeController;
  late Animation<double> _logoFadeAnimation;
  bool _showLogo = false;

  @override
  void initState() {
    super.initState();
    _logoFadeController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
    _logoFadeAnimation = CurvedAnimation(parent: _logoFadeController, curve: Curves.easeIn);
  }

  @override
  void dispose() {
    _logoFadeController.dispose();
    super.dispose();
  }

  void _startLogoTransition() {
    setState(() => _showLogo = true);
    _logoFadeController.forward();

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MainPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: !_showLogo
            ? Lottie.asset(
          'assets/animation.json',
          width: 220,
          height: 220,
          fit: BoxFit.contain,
          onLoaded: (composition) {
            Future.delayed(composition.duration, () {
              if (!mounted) return;
              _startLogoTransition();
            });
          },
        )
            : FadeTransition(
          opacity: _logoFadeAnimation,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset('assets/logo.png', height: 120),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
