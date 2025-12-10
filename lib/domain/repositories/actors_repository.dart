import 'package:YouCinema/domain/entities/actor.dart';


abstract class ActorsRepository {

  Future<List<Video>> getActorsByMovie( String movieId );

}