import 'package:YouCinema/domain/entities/person.dart';

abstract class PersonDatasource {

 Future<List<Person>> getPersonPopular({ int page = 1 });


}