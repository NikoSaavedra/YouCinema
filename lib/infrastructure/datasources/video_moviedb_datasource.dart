import 'package:YouCinema/config/constants/environment.dart';
import 'package:YouCinema/domain/datasources/videos_datasource.dart';
import 'package:YouCinema/domain/entities/video.dart';

import 'package:dio/dio.dart';
import 'package:YouCinema/infrastructure/mappers/video_mapper.dart';
import 'package:YouCinema/infrastructure/models/moviedb/videodb_response.dart';


class VideotoMovieDatasource extends VideosDatasource {

  final dio = Dio(BaseOptions(
    baseUrl: 'https://api.themoviedb.org/3',
    queryParameters: {
      'api_key': Environment.theMovieDbKey,
      'language': 'es-MX'
    }
  ));

  @override
  Future<List<Trailer>> getVideos(String movieId) async {
  final response = await dio.get('/movie/$movieId/videos');
  final vidResponse = VideosResponse.fromJson(response.data);

  List<Trailer> videos = vidResponse.results.map((results) => VideoMapper.videoToEntity(results)).toList();
  
  return videos;
  
}


}


