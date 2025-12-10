import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:YouCinema/infrastructure/datasources/person_moviedb_datasource.dart';
import 'package:YouCinema/infrastructure/repositories/person_repository_imp.dart';

// Este repositorio es inmutable
final personasRepositoryProvider = Provider((ref) {
  return PersonRepositoryImpl( PersonPopularDatasource() );
});


