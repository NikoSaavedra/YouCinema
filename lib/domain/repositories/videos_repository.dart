import 'package:YouCinema/domain/entities/video.dart';



abstract class VideosRepository {

  Future<List<Trailer>> getVideos( String movieId );

}