
import 'package:YouCinema/domain/entities/person.dart';
import 'package:YouCinema/infrastructure/models/moviedb/popular_response.dart';

class PersonMapper {
  static Person personaToEntity(ResultPerson pers) {
    final List<Map<String, dynamic>> knownForData = pers.knownFor.map((e) => e.toJson()).toList();

    return Person(
      adult: pers.adult,
      gender: pers.gender,
      id: pers.id,
      knownFor: knownForData,
      name: pers.name,
      popularity: pers.popularity,
      profilePath: (pers.profilePath != '')
          ? 'https://image.tmdb.org/t/p/w500${pers.profilePath}'
          : 'https://st3.depositphotos.com/4111759/13425/v/600/depositphotos_134255710-stock-illustration-avatar-vector-male-profile-gray.jpg',
    );
  }
}

