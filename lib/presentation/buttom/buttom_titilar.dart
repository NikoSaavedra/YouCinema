import 'package:flutter/material.dart';
import 'dart:async';



class TitilatingButton extends StatefulWidget {

  final String textoPeliculas;

  const TitilatingButton({
    super.key,
    required this.textoPeliculas});

  @override
  TitilatingButtonState createState() => TitilatingButtonState();
}

class TitilatingButtonState extends State<TitilatingButton> {
  Color _buttonColor = Colors.blue; // Color inicial
  Timer? _timer;
  

  @override
  void initState() {
    super.initState();
    startTitling(); // Comienza el titilante al iniciar el widget
  }

  void startTitling() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      // Cambia el color cada segundo
      setState(() {
        _buttonColor = _buttonColor == Colors.transparent ? Colors.red : Colors.transparent;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); // Cancela el temporizador al destruir el widget
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

   final titleStyle = Theme.of(context).textTheme.bodyLarge;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 500), // Duración de la animación
      color: _buttonColor, // Color del botón
      child: Stack(
        children: [ 
           FilledButton(
                  onPressed: () {
                    
                  },
          
          child:   Text(widget.textoPeliculas, style: titleStyle?.copyWith( color: Colors.white, fontWeight: FontWeight.bold) ),
        ),
         
        ]
      ),
      
    );
  }
}