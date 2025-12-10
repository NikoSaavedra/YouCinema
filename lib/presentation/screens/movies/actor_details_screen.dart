import 'package:YouCinema/ads/tresad_full_screen.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;
import '../../../infrastructure/datasources/actor_wikipedia_datasource.dart';
import 'package:provider/provider.dart' as provider;

class WikiPublicidadProvider extends ChangeNotifier {
  bool _isPubliced = false;

  bool get isPubliced => _isPubliced;

  void setIsPubliced(bool value) {
    _isPubliced = value;
    notifyListeners();
  }
}


class ActorDetailsScreen extends StatefulWidget {
  final String actorName;
  final String actorFoto;

  const ActorDetailsScreen({Key? key, 
  required this.actorName, 
  required this.actorFoto,})
      : super(key: key);

  @override
  ActorDetailsScreenState createState() => ActorDetailsScreenState();
}

class ActorDetailsScreenState extends State<ActorDetailsScreen> {
  final firebase_storage.FirebaseStorage storage = firebase_storage.FirebaseStorage.instance;
  late Future<String> _actorPageIdFuture;
  late String _actorPageId;

  @override
  void initState() {
    super.initState();
    _actorPageIdFuture = ActorsApi.searchActorPageId(widget.actorName);
  }

  void launchActorPage() async {
    final actorUrl = 'https://en.wikipedia.org/?curid=$_actorPageId';

    if (await canLaunchUrl(Uri.parse(actorUrl))) {
      await launchUrl(Uri.parse(actorUrl));
    } else {
      throw 'Could not launch $actorUrl';
    }
  }

  @override
  Widget build(BuildContext context) {

  final textStyles = Theme.of(context).textTheme;
  final wikipublicidadProvider = provider.Provider.of<WikiPublicidadProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text('Has selected ${widget.actorName}', 
             style: textStyles.titleLarge?.copyWith( color: Colors.black87 
              )
        ),
        
      ),
      body: Center(
        child: FutureBuilder<String>(
          future: _actorPageIdFuture,
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              _actorPageId = snapshot.data!;
              return Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(height:35),
                  FadeIn(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.network(
                            widget.actorFoto,
                            height: 210,
                            width: 165,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                  const SizedBox(height:15),
                  Text(
                    ' ${widget.actorName}',
                    style: const TextStyle(fontSize: 25),
                  ),
                  
                  const SizedBox(height:20),
                  const Text(
                    'Information on Wikipedia',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  
                  const SizedBox(height: 16),
                  FilledButton(
                    
                    onPressed:() async { 
                                                      
                                          if (wikipublicidadProvider.isPubliced ) {
                                                          context.read<WikiPublicidadProvider>().setIsPubliced(false);  
                                                          
                                                          launchActorPage();
                                                            //volver(); // Si recogerPremioPressed es true, llama a la función volver
                                                          } else {
                                                            //_handleRecogerPremioPressed(); // Si recogerPremioPressed es false, llama a _handleRecogerPremioPressed
                                                          provider.Provider.of<WikiPublicidadProvider>(context, listen:false).setIsPubliced(true); 
                                                          
                                                          Navigator.push(
                                                                context,
                                                                MaterialPageRoute(
                                                                  builder: (context) => const TresAdFullScreen(),
                                                                ),
                                                              );
                                                              
                                                        }
                                                    }, 
                    child: const Text('Go to Wikipedia', style: TextStyle(fontSize: 20),),
                    /*  onPressed:() async { 
                                                      
                                          if (wikipublicidadProvider.isPubliced ) {
                                                          context.read<WikiPublicidadProvider>().setIsPubliced(false);  
                                                          _launchActorPage,
                                                            //volver(); // Si recogerPremioPressed es true, llama a la función volver
                                                          } else {
                                                            //_handleRecogerPremioPressed(); // Si recogerPremioPressed es false, llama a _handleRecogerPremioPressed
                                                          provider.Provider.of<WikiPublicidadProvider>(context, listen:false).setIsPubliced(true); 
                                                          
                                                          Navigator.push(
                                                                context,
                                                                MaterialPageRoute(
                                                                  builder: (context) => const AdFullScreen(),
                                                                ),
                                                              );
                                                              
                                                        }
                                                    },   */
                  ),
                  const SizedBox(height:70),
                  const SizedBox(
                    child:  FadeInImage(
                      placeholder: AssetImage('assets/no-imagen.jpg'),//NetworkImage('https://firebasestorage.googleapis.com/v0/b/newproyectofotosyaudios.appspot.com/o/TuCinema%2Fno-imagen.jpg?alt=media&token=c4f3fdc5-2fcf-4c59-8131-275c2a5ea877'),//no-imagen.jpg
                      image: AssetImage('assets/Wikipedia.png'),//NetworkImage('https://firebasestorage.googleapis.com/v0/b/newproyectofotosyaudios.appspot.com/o/TuCinema%2FWikipedia.png?alt=media&token=75068741-0df6-4f05-9bb8-eb733fb4e6c1'),//Wikipedia.png
                      height: 180,
                      width: 180,
                      fit: BoxFit.contain
                      )
                  ),
                ],
              );
            } else if (snapshot.hasError) {
              return Text(
                'Error: ${snapshot.error}',
                style: const TextStyle(color: Colors.red),
              );
            } else {
              return const CircularProgressIndicator();
            }
          },
        ),
      ),
    );
  }
}
