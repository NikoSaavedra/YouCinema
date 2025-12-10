import 'dart:async';

import 'package:flutter/material.dart';
import 'package:assets_audio_player/assets_audio_player.dart';

class FullScreenLoader extends StatefulWidget {
  const FullScreenLoader({Key? key}) : super(key: key);

  @override
  FullScreenLoaderState createState() => FullScreenLoaderState();
}

class FullScreenLoaderState extends State<FullScreenLoader>
    with TickerProviderStateMixin {
  late AssetsAudioPlayer audioPlayer; // Instancia de AssetsAudioPlayer
  bool isLogoVisible = true;
  Timer? timer; // Temporizador para ocultar el logo y reproducir el sonido

  final loadingMessagesController = StreamController<String>();

  @override
  void initState() {
    super.initState();
    audioPlayer = AssetsAudioPlayer(); // Inicializar AssetsAudioPlayer

    timer = Timer(const Duration(seconds: 4), () {
      if (mounted) {
        setState(() {
          isLogoVisible = false; // Ocultar el logo después de 2 segundos
          playLogoSound(); // Reproducir sonido cuando aparezca el logo
        });
      }
    });

    startLoadingMessages(); // Iniciar generación de mensajes de carga
  }

  @override
  void dispose() {
    audioPlayer.dispose(); // Liberar recursos de AssetsAudioPlayer
    timer?.cancel(); // Cancelar el temporizador si está activo
    loadingMessagesController.close(); // Cerrar el StreamController
    super.dispose();
  }

  void startLoadingMessages() {
    final messages = <String>[
      'Cargando películas',
      'Cargando estrenos',
      'Cargando populares',
      'Esto está tardando más de lo esperado :(',
    ];

    var step = 0;
    Timer.periodic(const Duration(milliseconds: 1400), (_) {
      if (!loadingMessagesController.isClosed) {
        loadingMessagesController.sink.add(messages[step % messages.length]);
        step++;
      }
    });
  }

  Future<void> playLogoSound() async {
    await audioPlayer.open(
      Audio('assets/sounds/moneda.mp3'),
    );
    audioPlayer.play(); // Iniciar la reproducción del sonido
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedOpacity(
        opacity: isLogoVisible ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 1500),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset('assets/Logo.jpeg'),
            ),
            const SizedBox(height: 30),
            const Text('Espere por favor'),
            const SizedBox(height: 10),
            const CircularProgressIndicator(strokeWidth: 2),
            const SizedBox(height: 10),
            StreamBuilder<String>(
              stream: loadingMessagesController.stream,
              builder: (context, snapshot) {
                if (!snapshot.hasData) return const Text('Cargando...');

                return Text(snapshot.data!);
              },
            ),
          ],
        ),
      ),
    );
  }
}
