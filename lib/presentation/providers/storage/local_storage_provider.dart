import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:YouCinema/infrastructure/datasources/isar_datasource.dart';
import 'package:YouCinema/infrastructure/repositories/local_storage_repository_impl.dart';

final localStorageRepositoryProvider = Provider((ref) {
  return LocalStorageRepositoryImpl(IsarDatasource() );
});