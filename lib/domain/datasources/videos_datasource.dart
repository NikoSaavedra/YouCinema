import 'package:YouCinema/domain/entities/video.dart';



abstract class VideosDatasource {

  Future<List<Trailer>> getVideos( String movieId );

}