import 'package:YouCinema/domain/entities/actor.dart';



abstract class ActorsDatasource {

  Future<List<Video>> getActorsByMovie( String movieId );

}