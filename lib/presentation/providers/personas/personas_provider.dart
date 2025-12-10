
import 'package:YouCinema/domain/entities/person.dart';
import 'package:YouCinema/presentation/providers/personas/personas_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final personPopularProvider = StateNotifierProvider<PersonasNotifier, List<Person>>((ref) {
  final fetchMoreMovies = ref.watch( personasRepositoryProvider ).getPersonPopular;
  return PersonasNotifier(
    fetchMorePersonas: fetchMoreMovies
  );
});

typedef PersonaCallback = Future<List<Person>> Function({ int page });

class PersonasNotifier extends StateNotifier<List<Person>> {
  
  int currentPage = 0;
  bool isLoading = false;
  PersonaCallback fetchMorePersonas;


  PersonasNotifier({
    required this.fetchMorePersonas,
  }): super([]);

  Future<void> loadNextPage() async{
    if ( isLoading ) return;
    isLoading = true;

    currentPage++;
    final List<Person> personas = await fetchMorePersonas( page: currentPage );
    state = [...state, ...personas];
    
    await Future.delayed(const Duration(milliseconds: 300));
    isLoading = false;
  }


}

