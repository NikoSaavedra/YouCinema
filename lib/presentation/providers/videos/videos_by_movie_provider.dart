
import 'package:YouCinema/domain/entities/video.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:YouCinema/presentation/providers/videos/videos_repository_provider.dart';

final videosByMovieProvider = StateNotifierProvider<VideosByMovieNotifier, Map<String, List<Trailer>>>((ref) {
  final videosRepository = ref.watch( videosRepositoryProvider );
  
  return VideosByMovieNotifier( getVideos: videosRepository.getVideos );
});


/*
  {
    '505642': <Video>[],
    '505643': <Video>[],
    '505645': <Video>[],
    '501231': <Video>[],
  }
*/

typedef GetVideosCallback = Future<List<Trailer>>Function(String movieId);

class VideosByMovieNotifier extends StateNotifier<Map<String,List<Trailer>>> {

  final GetVideosCallback getVideos;

  VideosByMovieNotifier({
    required this.getVideos,
  }): super({});


  Future<void> loadVideos( String movieId ) async {
    if ( state[movieId] != null ) return;
    //Pregunta si la id de pelicula existe o no. 
    //En el caso que exista la ID, NO RETORNA NADA. Ya se encuentra en memoria.
    //Por el contrario, agrega a (LISTA DE VIDEOS) al mapa que está en memoria

    final List<Trailer> videos = await getVideos( movieId );
    state = { ...state, movieId: videos };
  }

}