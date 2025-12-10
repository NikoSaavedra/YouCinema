import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:YouCinema/config/router/app_router.dart';
import 'package:YouCinema/domain/entities/movie.dart';
import 'package:YouCinema/presentation/providers/movies/movie_info_provider.dart';
import 'package:YouCinema/presentation/providers/videos/videos_by_movie_provider.dart';

import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:flutter/services.dart';



class VideosMovie extends ConsumerStatefulWidget {
  static const name = 'videos-movie';
  final String movieId;

  const VideosMovie({Key? key, required this.movieId}) : super(key: key);

  @override
  VideosMovieState createState() => VideosMovieState();
}

class VideosMovieState extends ConsumerState<VideosMovie> {
  
  @override
  void initState() {
    super.initState();
    ref.read(videosByMovieProvider.notifier).loadVideos(widget.movieId);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final Movie? movie = ref.watch(movieInfoProvider)[widget.movieId];

    if (movie == null) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: size.height * 0.06,
        elevation: 0,
        backgroundColor: const Color.fromRGBO(240, 151, 233, 1),
        title: Text(
          'جَرَّار: ${movie.originalTitle}',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 25,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: FilledButton(
               onPressed: () => appRouter.go('/home/0'), 
              child: const Text('يبدأ', style: TextStyle(fontSize: 17)),
            ),
          ),
        ],
      ),
      body: CustomScrollView(
        physics: const ClampingScrollPhysics(),
        slivers: [
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => _VideoSimilar(movId: movie.id.toString()),
              childCount: 1,
            ),
          ),
        ],
      ),
    );
  }
}

class _VideoSimilar extends ConsumerWidget {
  final String movId;
  

  const _VideoSimilar({required this.movId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final Size size = MediaQuery.of(context).size;
    final textStyles = Theme.of(context).textTheme;
    final videosByMovie = ref.watch(videosByMovieProvider);

    
    if (videosByMovie[movId] == null || videosByMovie[movId]!.isEmpty) {
      return Column(
        
        children: [
          const SizedBox(          
            height: 400,
            ),
          Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Text(
              'الفيلم ليس لديه مقطورة',
              style: textStyles.titleLarge!.copyWith(
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      );
    } 
      
      //CircularProgressIndicator(strokeWidth: 2);
    

    final videos = videosByMovie[movId]!;

    return SizedBox(
      height: size.height * 0.94,
      child: ListView.builder(
        scrollDirection: Axis.vertical,
        itemCount: videos.length,
        itemBuilder: (context, index) {
          final video = videos[index];
          final numeroTrailer = index + 1; // Calcular el número de trailer


          return GestureDetector(
            onTap: () => _playVideo(context, video.key, numeroTrailer),
            child: Card(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image.network(
                    _getThumbnailUrl(video.site, video.key),
                    fit: BoxFit.cover,
                  ),
                  const Icon(Icons.play_circle_outline, size: 50),
                   Positioned(
                        top: 8,
                        left: 35,
                        child: Text(
                          'Trailer $numeroTrailer',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _playVideo(BuildContext context, String videoKey, int numeroTrailer) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => VideoPlayerScreen(videoKey: videoKey, numeroTrailer: numeroTrailer),
      ),
    );
  }

  String _getThumbnailUrl(String site, String videoKey) {
    if (site.toLowerCase() == 'youtube') {
      return 'https://img.youtube.com/vi/$videoKey/0.jpg';
    }
    // Agrega aquí lógica para otros sitios de alojamiento de videos si es necesario
    return ''; // URL de imagen predeterminada si no se reconoce el sitio
  }
}

class VideoPlayerScreen extends StatefulWidget {
  final String videoKey;
  final int numeroTrailer;

  const VideoPlayerScreen({Key? key, required this.videoKey, required this.numeroTrailer})
      : super(key: key);

  @override
  VideoPlayerScreenState createState() => VideoPlayerScreenState();
}

class VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late YoutubePlayerController _controller;
  bool _isFullScreen = false;
  double _volume = 1.0;
  bool _isMuted = false;

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: widget.videoKey,
      flags: const YoutubePlayerFlags(
        //autoPlay: true,
        //mute: false,
        hideThumbnail: true,
        showLiveFullscreenButton: false,
        mute: false,
        autoPlay: false,
        disableDragSeek: true,
        loop: false,
        isLive: false,
        forceHD: false,
        enableCaption: false,
      ),
    )..addListener(_listener);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _listener() {
    if (_isFullScreen != _controller.value.isFullScreen) {
      setState(() {
        _isFullScreen = _controller.value.isFullScreen;
      });
      SystemChrome.setEnabledSystemUIMode(_isFullScreen
          ? SystemUiMode.immersive
          : SystemUiMode.edgeToEdge);
    }
  }

  void _setVolume(double volume) {
    setState(() {
      _volume = volume;
    });
    _controller.setVolume(volume.round());
  }

  void _toggleMute() {
    setState(() {
      _isMuted = !_isMuted;
    });
    _controller.setVolume(_isMuted ? 0 : _volume.round());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _isFullScreen
          ? null
          : AppBar(
              title: Text(
                'Trailer ${widget.numeroTrailer}',
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
      body: Column(
        children: [
          Expanded(
            child: YoutubePlayer(
              controller: _controller,
              showVideoProgressIndicator: true,
              progressIndicatorColor: Colors.blueAccent,
              onReady: () {
                // ignore: avoid_print
                //print('Player is ready.');
              },
            ),
          ),
          
        ],
      ),
    );
  }
}

