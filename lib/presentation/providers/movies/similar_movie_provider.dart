
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:YouCinema/domain/entities/movie.dart';
import 'package:YouCinema/presentation/providers/movies/movies_repository_provider.dart';

final similarMoviesProvider = StateNotifierProvider<SimilarMovieNotifier, Map<String, List<Movie>>>((ref) {
  final similarRepository = ref.watch( movieRepositoryProvider );
  return SimilarMovieNotifier (getMovies : similarRepository.getSimilar);
});

/* de cada ID de pelicula tenemos una lista de peliculas similares
y todo adentro de un diccionario.
  {
    '505642': <Movie>[],
    '505643': <movie>[],
    '505645': <movie>[],
    '501231': <movie>[],
  }
*/


typedef GetMovieCallback = Future<List<Movie>>Function(String movieId);

class SimilarMovieNotifier extends StateNotifier<Map<String,List<Movie>>> {
  
  
  final GetMovieCallback getMovies;

  SimilarMovieNotifier({
    required this.getMovies,
  }): super({});

Future<void> loadMovies( String movieId ) async {
    
    if ( state[movieId] != null ) return;
    //Pregunta si la id de pelicula existe o no. 
    //En el caso que exista la ID, NO RETORNA NADA. Ya se encuentra en memoria.
    //Por el contrario, agrega MOVIES(LISTA DE MOVIE) al mapa que está en memoria

    final List<Movie> movies = await getMovies( movieId);
    state = { ...state, movieId: movies };
  
  }
}

  