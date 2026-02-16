import 'package:flutter/material.dart';
import 'dart:async';
import 'first_screen.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}


class _SplashScreenState extends State<SplashScreen> {
  @override
void initState() {
  super.initState();
  Timer(const Duration(seconds: 3), (){
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const FirstScreen()),
    );
  }
  );
}



  Widget build(BuildContext context) {
    return Scaffold(
    body: Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xffF13A21),
            Color(0xffBE0127),
        ]
        ),
      ),
      child: Center(
        child: SvgPicture.asset('images/logo.svg'),
      ),
    ),
    );
  }
}