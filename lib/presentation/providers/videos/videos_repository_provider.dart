
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:YouCinema/infrastructure/datasources/video_moviedb_datasource.dart';
import 'package:YouCinema/infrastructure/repositories/video_repository_impl.dart';


// Este repositorio es inmutable
final videosRepositoryProvider = Provider((ref) {
  return VideoRepositoryImpl( VideotoMovieDatasource() );
});
