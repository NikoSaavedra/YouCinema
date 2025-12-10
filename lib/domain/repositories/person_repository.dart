import 'package:YouCinema/domain/entities/person.dart';

abstract class PersonRepository {

 Future<List<Person>> getPersonPopular({ int page = 1 });
}