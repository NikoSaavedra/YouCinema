
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:YouCinema/domain/entities/movie.dart';

import 'package:YouCinema/presentation/providers/movies/movies_repository_provider.dart';

final searchQueryProvider = StateProvider<String>((ref) => '');

 final searchedMoviesProvider = StateNotifierProvider<SearchedMoviesNotifier, List<Movie>>((ref) {

   final movieRepository = ref.read( movieRepositoryProvider);

   return SearchedMoviesNotifier(
    searchMovies: movieRepository.searchMovies, 
    ref: ref
    );

 });

typedef SearchMoviesCallBack = Future<List<Movie>> Function(String query);

class SearchedMoviesNotifier extends StateNotifier<List<Movie>> {

  final SearchMoviesCallBack searchMovies;
  final Ref ref;

  SearchedMoviesNotifier( {
    required this.searchMovies,
    required this.ref,
  }): super([]);

  Future<List<Movie>> searchMoviesByQuery( String query) async {

    final List<Movie> movies = await searchMovies(query);
    ref.read(searchQueryProvider.notifier).update((state) => query); // Ultimo estado es el valor del query

    state = movies; //guarda el estado la lista de peliculas de la ultima busqueda
    return movies;
  }
  
  

}