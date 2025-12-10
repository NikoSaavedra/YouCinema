import 'package:YouCinema/domain/datasources/videos_datasource.dart';

import 'package:YouCinema/domain/entities/video.dart';
import 'package:YouCinema/domain/repositories/videos_repository.dart';



class VideoRepositoryImpl extends VideosRepository {

  final VideosDatasource datasource;
  VideoRepositoryImpl(this.datasource);


  @override
  Future<List<Trailer>> getVideos(String movieId){
    return datasource.getVideos(movieId);
  }
}