import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:YouCinema/domain/entities/person.dart';
import 'package:YouCinema/infrastructure/models/moviedb/popular_response.dart';
import 'package:translator/translator.dart';

class KnownForScreen extends StatelessWidget {
  final List<KnownFor> knownForList;
  final  Person person;

  const KnownForScreen({
    super.key, 
    required this.knownForList, 
    required this.person});

  

  @override
  Widget build(BuildContext context) {

    final textStyles = Theme.of(context).textTheme;

    
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.amber,
        title: Text('أفلام: ${person.name}',
        style: const TextStyle(fontSize: 25, fontWeight: FontWeight.normal),),
      ),
      body: ListView.builder(
        itemCount: knownForList.length,
        itemBuilder: (context, index) {
          final actor = knownForList[index];
          
          Future<String> _translateOverview() async {
            final translator = GoogleTranslator();

            try {
              Translation translation = await translator.translate(actor.overview, from: 'es', to: 'ar');
              return translation.text;
            } catch (e) {
              print('Error translating overview: $e');
              return actor.overview; // En caso de error, devuelve el texto original
            }
          }
         


          return Column(
            children: [
               const SizedBox( height: 25),
               GestureDetector(    
                onTap: () => context.push('/home/0/movie/${ actor.id }'),
                 child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.network(
                    actor.posterPath,
                    width:  MediaQuery.of(context).size.width * 0.5,
                  ),
                             ),
               ),

              const SizedBox( height: 10),
              
               FutureBuilder<String>(
                future: _translateOverview(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.done) {
                    return ListTile(
                title: Text(actor.originalTitle ?? actor.name ?? '', style: textStyles.titleLarge,),
                
                subtitle: Text(snapshot.data ?? actor.overview, style: textStyles.bodyLarge,),
                // Mostrar otros datos de KnownFor según sea necesario
                
              );
                  } else {
                    return const CircularProgressIndicator(); // Muestra un indicador de carga mientras se traduce
                  }
                },
              ),
              
               const SizedBox( height: 30),
            ],
          );
        },
      ),
    );
  }
}
