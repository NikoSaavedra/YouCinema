import 'package:YouCinema/domain/entities/video.dart';

import 'package:YouCinema/infrastructure/models/moviedb/videodb_response.dart';

class VideoMapper {
  static Trailer videoToEntity( ResultVideo film ) =>
      Trailer(
        iso6391: film.iso6391,
        iso31661: film.iso31661,
        name: film.name,
        key: film.key,
        site: film.site,
        size: film.size,
        type: film.type,
        official: film.official,
        publishedAt: film.publishedAt,
        id: film.id,
        
      );
}
