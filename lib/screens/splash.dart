import 'package:flutter/material.dart';
import 'package:weather_app/screens/homepage.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});
  

  @override
  State<Splash> createState() => _SplashState();
}


class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();   
    navigateToHome();
  }

  void navigateToHome() async {
    await Future.delayed(const Duration(seconds: 3));

    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const Homepage(),
        ),
      );
    }
  }
  @override
  Widget build(BuildContext context) {
     final Size size =  MediaQuery.of(context).size;
    return Scaffold(backgroundColor: Color(0xFFFFA76C),
    body: Center(child: Padding(
      padding: const EdgeInsets.all(50),
      child: Column(
        children: [SizedBox(height: size.height*0.2,),
          Image.asset("assets/icons/weather app icon.png"),
          Text("Weather Forecast",style: TextStyle(fontSize: 30,color: Colors.white,fontWeight: FontWeight.bold),)
        ],
      ),
      
    )),
    );
  }
}