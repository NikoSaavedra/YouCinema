import 'package:flutter/material.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;
import 'package:cached_network_image/cached_network_image.dart';


class MyImagen3D extends StatefulWidget {
  const MyImagen3D({Key? key}) : super(key: key);

  @override
  State<MyImagen3D> createState() => _MyImagen3DState();
}

class _MyImagen3DState extends State<MyImagen3D> with TickerProviderStateMixin {

final firebase_storage.FirebaseStorage storage =
      firebase_storage.FirebaseStorage.instance;

List<AnimationController> _animationControllers = [];

  final ScrollController _listController = ScrollController(); // Crear el controlador

  bool _expanded = false;
  bool _showButton = true;

  List<List<String>> imageGroups = [
    ['https://firebasestorage.googleapis.com/v0/b/newproyectofotosyaudios.appspot.com/o/TuCinema%2F1.jpg?alt=media&token=e7e42078-4253-4d54-9b21-5a8c661e2916',
     'https://firebasestorage.googleapis.com/v0/b/newproyectofotosyaudios.appspot.com/o/TuCinema%2F2.png?alt=media&token=cabb47a5-055c-4910-918d-683149d098f5', 
     'https://firebasestorage.googleapis.com/v0/b/newproyectofotosyaudios.appspot.com/o/TuCinema%2F3.png?alt=media&token=2e3b96ba-1ce9-4198-ad30-00007d7997c2'],//Imagen 1, 2, 3
    ['https://firebasestorage.googleapis.com/v0/b/newproyectofotosyaudios.appspot.com/o/TuCinema%2F4.jpeg?alt=media&token=10484c59-d1fb-41c1-aee3-6bf4284c8260', 
    'https://firebasestorage.googleapis.com/v0/b/newproyectofotosyaudios.appspot.com/o/TuCinema%2F5.png?alt=media&token=758e703b-090c-4cce-990a-61a5085217e9', 
    'https://firebasestorage.googleapis.com/v0/b/newproyectofotosyaudios.appspot.com/o/TuCinema%2F6.png?alt=media&token=db86ccbe-e910-473d-976f-9d7284754c2b'],//Imagen 4, 5 , 6
    ['https://firebasestorage.googleapis.com/v0/b/newproyectofotosyaudios.appspot.com/o/TuCinema%2F7.png?alt=media&token=0b962d31-7b54-4492-bd45-e4111c293435', 
    'https://firebasestorage.googleapis.com/v0/b/newproyectofotosyaudios.appspot.com/o/TuCinema%2F8.png?alt=media&token=8a6335c5-67b5-4851-a555-3e850019fda4', 
    'https://firebasestorage.googleapis.com/v0/b/newproyectofotosyaudios.appspot.com/o/TuCinema%2F9.png?alt=media&token=06a2d9dc-6fcd-446e-9026-c9e86dbad0d5'],// Imagen 7, 8, 9
    // Agrega aquí más grupos de imágenes en forma de lista
  ];

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < imageGroups.length; i++) {
      AnimationController animationController = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 200),
      );
      _animationControllers.add(animationController);
    }
  }

  @override
  void dispose() {
    for (var controller in _animationControllers) {
      controller.dispose();
    }
    super.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        
        SizedBox(
          width: MediaQuery.of(context).size.width,
          child: GestureDetector(
            onTap: () {
              if (_expanded) {
                for (var controller in _animationControllers) {
                  controller.reverse();
                }
              } else {
                for (var controller in _animationControllers) {
                  controller.forward();
                }
              }
              setState(() {
                _expanded = !_expanded;
              });
            },
            child: AnimatedBuilder(
              animation: _animationControllers[0], // Usamos el primer controlador como referencia
              builder: (context, child) {
                return LayoutBuilder(
                  builder: (context, constraints) {
                    return Padding(
                      padding: const EdgeInsets.symmetric( vertical: 25
                      ),
                      child: SizedBox(
                        height: 520, // de la imagen
                        width: 370, // Ajusta el tamaño según tus necesidades
                        child: Stack(
                          children: [
                            ListView.builder(
                              controller: _listController, // Agrega el controlador al ListView
                              scrollDirection: Axis.horizontal,
                              itemCount: imageGroups.length,
                              itemBuilder: (context, index) {
                                return GestureDetector(
                                  onTap: () {
                    
                                    setState(() {
                                        _showButton = false;
                                      });
                    
                                    if (_expanded) {
                                          _animationControllers[index].reverse().then((_) {
                                            setState(() {
                                              _expanded = !_expanded;
                                            });
                                          });
                                    } else {
                                    _animationControllers[index].forward().then((_) {
                                          setState(() {
                                            _expanded = !_expanded;
                                          });
                                        });
                                      }
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 5),
                                    child: Row(
                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                       
                                        const SizedBox(width: 60,),//ancho con size
                                        if (index == 0)
                                          Card3DEffect(
                                            value: _animationControllers[index]
                                                .value,
                                            lista: true,
                                            index: 0,
                                            child: BackImage(
                                              imagePath: imageGroups[index][0],
                                            ),
                                          ),
                                          //SizedBox(width: 5,),
                                        if (index == 1)
                                          Card3DEffect(
                                            value: _animationControllers[index]
                                                .value,
                                            lista: false,
                                            index: 1,
                                            child: BackImage(
                                              imagePath: imageGroups[index][0],
                                            ),
                                          ),
                                          //SizedBox(width: 5,),
                                        if (index == 2)
                                          Card3DEffect(
                                            value: _animationControllers[index]
                                                .value,
                                            lista: false,
                                            index: 2,
                                            child: BackImage(
                                              imagePath: imageGroups[index][0],
                                            ),
                                          ),
                                          const SizedBox(width: 50,),
                                        // Agrega más condiciones if (index == X) para más listas
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                            Positioned(
                              left: 4,
                              top: 200,
                              child: IconButton(
                                icon: const Icon(
                                  Icons.arrow_back_ios_new_sharp,
                                  color: Colors.black,
                                  size: 50,
                                ),
                                onPressed: () {
                                  _listController.animateTo(
                                    _listController.offset - 522, // Desplaza hacia la izquierda
                                    duration: const Duration(milliseconds: 200),
                                    curve: Curves.easeInOut,
                                  );
                                },
                              ),
                            ),
                            Positioned(
                              right: 10,
                              top: 200,
                              child: IconButton(
                                icon: const Icon(
                                  Icons.arrow_forward_ios_sharp,
                                  color: Colors.black,
                                  size: 50,
                                ),
                                onPressed: () {
                                  _listController.animateTo(
                                    _listController.offset + 522, // Desplaza hacia la derecha
                                    duration: const Duration(milliseconds: 200),
                                    curve: Curves.easeInOut,
                                  );
                                },
                              ),
                            ),
                    
                        Positioned(
                           right: 98,
                           top: 210,
                          child: AnimatedSize(
                            duration: const Duration(milliseconds: 500),
                            curve: Curves.easeInOut,
                            child: _showButton
                                ? ElevatedButton(
                                    onPressed: () {
                                      setState(() {
                                        _showButton = false;
                                      });
                                    
                                      _animationControllers[0].forward();
                                      
                                    },
                                    child: const Center(
                                      child: Text('Start animation', 
                                      style: TextStyle(color: Color.fromARGB(255, 6, 50, 86), fontSize: 18),),
                                    ),
                                    
                                  )
                                    : const SizedBox.shrink(), // Un tamaño cero cuando _showButton es false
                                 
                                  ),
                        ),

                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}



final borderRadius = BorderRadius.circular(5);

class Card3DEffect extends StatelessWidget {
  const Card3DEffect({
    required this.value,
    required this.child,
    Key? key,
    required this.lista,
    required this.index,
  }) : super(key: key);

  final double value;
  final Widget child;
  final bool lista;
  final int index;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final frontTranslation = (value / 0.5) * 0.25;
    final clampedOpacity = value.clamp(0.0, 1.0);
    return SizedBox(
      width: size.width / 1.5,
      child: AspectRatio(
        aspectRatio: 9 / 14,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.002)
                ..rotateX(-value),
              child: child,
            ),
            Opacity(
              opacity: clampedOpacity,
              child: Transform.scale(
                alignment: Alignment.bottomCenter,
                scale: 0.65 + frontTranslation,
                child: lista ? const FrontImage() : (index == 1 ? const FrontImage2() : const FrontImage3()),
              ),
            ),
            Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.002)
                ..rotateX(-value),
              child: lista ? const TextImage() : (index == 1 ? const TextImage2() : const TextImage3()),
            ),
          ],
        ),
      ),
    );
  }
}

class BackImage extends StatelessWidget {
  const BackImage({Key? key, required this.imagePath}) : super(key: key);

  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        border: Border.all(
          color: Colors.white,
          width: 2,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(2.0),
        child: CachedNetworkImage(
          imageUrl:imagePath,
          fit: BoxFit.cover,
          progressIndicatorBuilder: (context, url, downloadProgress) => Center(
          child: CircularProgressIndicator(value: downloadProgress.progress),
        ),
        errorWidget: (context, url, error) => const Icon(Icons.error),
        ),
      ),
    );
  }
}

class FrontImage extends StatelessWidget {
  const FrontImage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl:'https://firebasestorage.googleapis.com/v0/b/newproyectofotosyaudios.appspot.com/o/TuCinema%2F2.png?alt=media&token=cabb47a5-055c-4910-918d-683149d098f5',//imagen 2
      fit: BoxFit.cover,
      progressIndicatorBuilder: (context, url, downloadProgress) => Center(
          child: CircularProgressIndicator(value: downloadProgress.progress),
        ),
        errorWidget: (context, url, error) => const Icon(Icons.error),
    );
  }
}

class TextImage extends StatelessWidget {
  const TextImage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl:'https://firebasestorage.googleapis.com/v0/b/newproyectofotosyaudios.appspot.com/o/TuCinema%2F3.png?alt=media&token=2e3b96ba-1ce9-4198-ad30-00007d7997c2',//Imagen 3
      fit: BoxFit.cover,
      progressIndicatorBuilder: (context, url, downloadProgress) => Center(
          child: CircularProgressIndicator(value: downloadProgress.progress),
        ),
        errorWidget: (context, url, error) => const Icon(Icons.error),
    );
  }
}

class FrontImage2 extends StatelessWidget {
  const FrontImage2({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl:'https://firebasestorage.googleapis.com/v0/b/newproyectofotosyaudios.appspot.com/o/TuCinema%2F5.png?alt=media&token=758e703b-090c-4cce-990a-61a5085217e9',//Imagen 5
      fit: BoxFit.cover,
      progressIndicatorBuilder: (context, url, downloadProgress) => Center(
          child: CircularProgressIndicator(value: downloadProgress.progress),
        ),
        errorWidget: (context, url, error) => const Icon(Icons.error),
    );
  }
}

class TextImage2 extends StatelessWidget {
  const TextImage2({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl:'https://firebasestorage.googleapis.com/v0/b/newproyectofotosyaudios.appspot.com/o/TuCinema%2F6.png?alt=media&token=db86ccbe-e910-473d-976f-9d7284754c2b',//Imagen 6
      fit: BoxFit.cover,
      progressIndicatorBuilder: (context, url, downloadProgress) => Center(
          child: CircularProgressIndicator(value: downloadProgress.progress),
        ),
        errorWidget: (context, url, error) => const Icon(Icons.error),
    );
  }
}

class FrontImage3 extends StatelessWidget {
  const FrontImage3({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
          imageUrl:'https://firebasestorage.googleapis.com/v0/b/newproyectofotosyaudios.appspot.com/o/TuCinema%2F8.png?alt=media&token=8a6335c5-67b5-4851-a555-3e850019fda4',//Imagen 8
      fit: BoxFit.cover,
      progressIndicatorBuilder: (context, url, downloadProgress) => Center(
          child: CircularProgressIndicator(value: downloadProgress.progress),
        ),
        errorWidget: (context, url, error) => const Icon(Icons.error),
    );
  }
}

class TextImage3 extends StatelessWidget {
  const TextImage3({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl:'https://firebasestorage.googleapis.com/v0/b/newproyectofotosyaudios.appspot.com/o/TuCinema%2F9.png?alt=media&token=06a2d9dc-6fcd-446e-9026-c9e86dbad0d5',//Imagen 9
      fit: BoxFit.cover,
      progressIndicatorBuilder: (context, url, downloadProgress) => Center(
          child: CircularProgressIndicator(value: downloadProgress.progress),
        ),
        errorWidget: (context, url, error) => const Icon(Icons.error),
    );
  }
}

