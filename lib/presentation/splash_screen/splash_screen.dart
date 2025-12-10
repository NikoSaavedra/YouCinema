import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:assets_audio_player/assets_audio_player.dart';
import 'package:YouCinema/config/router/app_router.dart';
import 'package:YouCinema/config/theme/app_theme.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;


class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key});

  @override
  SplashScreenState createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {

  final firebase_storage.FirebaseStorage storage =
      firebase_storage.FirebaseStorage.instance;

  final assetsAudioPlayer = AssetsAudioPlayer();

  @override
  void initState() {
    super.initState();
    playLogoSound();
  }

  @override
  void dispose() {
    assetsAudioPlayer.dispose();
    super.dispose();
  }

  Future<void> playLogoSound() async {
    try {
      await assetsAudioPlayer.open(
        Audio('assets/moneda.mp3'),//('https://firebasestorage.googleapis.com/v0/b/newproyectofotosyaudios.appspot.com/o/TuCinema%2FMusica%2FInicialAudio.mp3?alt=media&token=07555466-848a-427c-86ba-7ecef21266d8'),//terminator.mp3
      );
      await assetsAudioPlayer.play();
    } catch (e) {
      //print("Error playing logo sound: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
      splash: ConstrainedBox(
        constraints: const BoxConstraints.expand(),
        child: Image.asset(
          'assets/splash.png',
      )),
      backgroundColor: Colors.cyanAccent,
      splashIconSize: 450,
      duration: 4000,
      splashTransition: SplashTransition.slideTransition,
      nextScreen: const AppRouter(),
    );
  }
}

class AppRouter extends StatelessWidget {
  const AppRouter({Key? key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
      theme: AppTheme().getTheme(),
    );
  }
}
