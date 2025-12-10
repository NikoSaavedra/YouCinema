
import 'package:YouCinema/domain/datasources/person_datasource.dart';
import 'package:YouCinema/domain/entities/person.dart';
import 'package:YouCinema/domain/repositories/person_repository.dart';

class PersonRepositoryImpl extends PersonRepository {

  final PersonDatasource datasource;
  PersonRepositoryImpl(this.datasource);


  @override
  Future<List<Person>> getPersonPopular({int page = 1}){
    return datasource.getPersonPopular(page: page);
  }
}