import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class HeroWidget extends StatelessWidget {
  const HeroWidget({super.key, required this.lottieName, required this.height});

  final String lottieName;
  final double height;


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
    
      child: Hero(
        tag: 'hero01',
        child: Lottie.asset(
          lottieName,
          width: double.infinity,
          height: height,
          fit: BoxFit.fill,
        ),
      ),
    );
  }
}
