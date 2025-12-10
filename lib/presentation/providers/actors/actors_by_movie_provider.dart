import 'package:YouCinema/domain/entities/actor.dart';
import 'package:YouCinema/presentation/providers/actors/actors_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final actorsByMovieProvider = StateNotifierProvider<ActorsByMovieNotifier, Map<String, List<Video>>>((ref) {
  final actorsRepository = ref.watch( actorsRepositoryProvider );
  
  return ActorsByMovieNotifier( getActors: actorsRepository.getActorsByMovie );
});


/*
  {
    '505642': <Actor>[],
    '505643': <Actor>[],
    '505645': <Actor>[],
    '501231': <Actor>[],
  }
*/

typedef GetActorsCallback = Future<List<Video>>Function(String movieId);

class ActorsByMovieNotifier extends StateNotifier<Map<String,List<Video>>> {

  final GetActorsCallback getActors;

  ActorsByMovieNotifier({
    required this.getActors,
  }): super({});


  Future<void> loadActors( String movieId ) async {
    if ( state[movieId] != null ) return;
    //Pregunta si la id de pelicula existe o no. 
    //En el caso que exista la ID, NO RETORNA NADA. Ya se encuentra en memoria.
    //Por el contrario, agrega ACTORS(LISTA DE ACTORES) al mapa que está en memoria

    final List<Video> actors = await getActors( movieId );
    state = { ...state, movieId: actors };
  }

}