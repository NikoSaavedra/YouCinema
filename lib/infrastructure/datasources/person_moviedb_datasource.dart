import 'package:dio/dio.dart';
import 'package:YouCinema/config/constants/environment.dart';
import 'package:YouCinema/domain/datasources/person_datasource.dart';
import 'package:YouCinema/domain/entities/person.dart';
import 'package:YouCinema/infrastructure/mappers/person_mapper.dart';
import 'package:YouCinema/infrastructure/models/moviedb/popular_response.dart';

class PersonPopularDatasource extends PersonDatasource {
  final dio = Dio(BaseOptions(
    baseUrl: 'https://api.themoviedb.org/3',
    queryParameters: {
      'api_key': Environment.theMovieDbKey,
      'language': 'es-MX',
    },
  ));

  List<Person> _jsonToMovies(Map<String, dynamic> json) {
    final personDBResponse = PersonPopular.fromJson(json);
    final List<Person> personas = personDBResponse.results
        .map(
          (results) => PersonMapper.personaToEntity(results),
        )
        .toList();
    return personas;
  }

  @override
  Future<List<Person>> getPersonPopular({int page = 1}) async {
    final response = await dio.get(
      '/person/popular',
      queryParameters: {'page': page},
    );
    return _jsonToMovies(response.data) as List<Person>;
  }
}
