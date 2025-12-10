import 'package:YouCinema/domain/datasources/actors_datasource.dart';
import 'package:YouCinema/domain/entities/actor.dart';
import 'package:YouCinema/domain/repositories/actors_repository.dart';

class ActorRepositoryImpl extends ActorsRepository {

  final ActorsDatasource datasource;
  ActorRepositoryImpl(this.datasource);


  @override
  Future<List<Video>> getActorsByMovie(String movieId){
    return datasource.getActorsByMovie(movieId);
  }


}