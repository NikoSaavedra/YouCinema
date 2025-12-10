
import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
//import 'package:assets_audio_player/assets_audio_player.dart';
import 'package:go_router/go_router.dart';
import 'dart:async';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;

class CustomBottomNavigation extends StatefulWidget {
  final int currentIndex;

  const CustomBottomNavigation({
    Key? key,
    required this.currentIndex,
  }) : super(key: key);

  @override
  CustomBottomNavigationState createState() => CustomBottomNavigationState();
}

class CustomBottomNavigationState extends State<CustomBottomNavigation> {

  final firebase_storage.FirebaseStorage storage = firebase_storage.FirebaseStorage.instance;

  //final audioPlayer = AssetsAudioPlayer();
  //final Map<int, Audio> audios = {}; // Map to store audios for different indices
  //final Map<int, Duration> audioPositions = {}; // Map to store audio positions for different indices
   
  Timer? delayedSoundTimer;

  /*@override
  void initState() {
    super.initState();
    audios[0] = Audio.network('https://firebasestorage.googleapis.com/v0/b/newproyectofotosyaudios.appspot.com/o/TuCinema%2FMusica%2FAudioApp.mp3?alt=media&token=c031fde9-eaf0-4714-9bb5-002e62466548');//MusicaHome.mp3
    audioPositions[0] = Duration.zero;

    if (widget.currentIndex == 0) {
      delayedSoundTimer = Timer(const Duration(seconds: 5), () {
        playSound(0);
      });
    }
  }*/

  /*@override
  void dispose() {
    audioPlayer.stop();
    delayedSoundTimer?.cancel();
    super.dispose();
  }*/

  void onItemTapped(BuildContext context, int index) {

    //audioPlayer.stop(); // Detener la reproducción de audio actual
    //delayedSoundTimer?.cancel();

    switch (index) {
      case 0:
        context.go('/home/0');
        //playSound(index);
        break;
      case 1:
        //audioPlayer.stop();
       // if (!audios.containsKey(1)) {
       //   audios[1] = Audio.network('https://firebasestorage.googleapis.com/v0/b/newproyectofotosyaudios.appspot.com/o/TuCinema%2FMusica%2FSonidoActor.mp3?alt=media&token=7254eb3a-6940-44d3-9181-ec8c5ec876a2&_gl=1*17cghst*_ga*MTc0MTI0OTgyNy4xNjgwNTYwODcy*_ga_CW55HF8NVT*MTY5NzQ1NzQ4Ni4zNDUuMS4xNjk3NDU4ODk4LjQyLjAuMA..');///musica_actor.mp3
       // }
        context.go('/home/1');
        //playSound(index);
        break;
      case 2:
        //audioPlayer.stop();
       // if (!audios.containsKey(2)) {
        //  audios[2] = Audio.network('https://firebasestorage.googleapis.com/v0/b/newproyectofotosyaudios.appspot.com/o/TuCinema%2FMusica%2FSonidoFavorito.mp3?alt=media&token=31f898ee-d332-499b-a404-4cc458cb5f46&_gl=1*1p1yu1o*_ga*MTc0MTI0OTgyNy4xNjgwNTYwODcy*_ga_CW55HF8NVT*MTY5NzQ1NzQ4Ni4zNDUuMS4xNjk3NDU4OTUwLjYwLjAuMA..');//musica_fav.mp3
       // }
        context.go('/home/2');
        //playSound(index);
        
        break;
    }
  }

  /*void playSound(int index) {
    audioPlayer.open(audios[index]!, autoStart: true, seek: audioPositions[index]);
    audioPlayer.currentPosition.listen((position) {
      audioPositions[index] = position;
    });
  }*/

  @override
  Widget build(BuildContext context) {
    return AnimatedBottomNavigationBar(
      activeIndex: widget.currentIndex,
      onTap: (value) => onItemTapped(context, value),
      icons: const [
        Icons.home_max,
        Icons.person_outline_outlined,
        Icons.favorite_outline,
      ],
      gapLocation: GapLocation.end,
      notchSmoothness: NotchSmoothness.defaultEdge,
      leftCornerRadius: 0,
      rightCornerRadius: 0,
      backgroundColor: const Color.fromARGB(255, 237, 249, 255),
      inactiveColor: Colors.blueAccent,
      activeColor: Colors.red,
      elevation: 4.0,
      iconSize: 35.0,
      gapWidth: 10.0,
      borderColor: Colors.amber,
      shadow: BoxShadow(
        color: Colors.grey.withOpacity(0.5),
        blurRadius: 6.0,
        offset: const Offset(0, 3),
      ),
    );
  }
}
