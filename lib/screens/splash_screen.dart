import 'package:api_crude/screens/login_screen.dart';
import 'package:flutter/material.dart';

import '../widgets/hero_widget.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              HeroWidget(lottieName: 'assets/lotties/splash.json',height:  300.0),
              SizedBox(height: 10),
              FittedBox(
                child: Text(
                  'Welcome To My Store',
                  style: TextStyle(
                    fontSize: 48,
                    letterSpacing: 48,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 20,),
              SizedBox(
                width: double.infinity,
                child: Padding(
                  padding: EdgeInsets.all(8),
                  child: ElevatedButton(
                    onPressed: () {
                       Navigator.push(context, MaterialPageRoute(builder:(context) {
                        return LoginScreen();  
                      },));
                    },
                    child: Text('Let\'s Start'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
