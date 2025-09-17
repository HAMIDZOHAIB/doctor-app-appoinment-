import 'package:doctor/app/MVVM/VIEW/Homescreen.dart';
import 'package:doctor/app/config/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}
class _SplashscreenState extends State<Splashscreen> {
  void initState()
  {
    super.initState();
    Future.delayed(
        const Duration(seconds: 3),
            ()=>Navigator.pushReplacement(context,
            MaterialPageRoute(
              builder: (context)=> const Homescreen(),))
    );

  }
  @override

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Center(
          child: Container(
            height: 150,
            width: 180,
            child:Image.asset(AppAssets.splashlogo),
          ),
        ),
        SizedBox(
          height: 20,
        ),
        Text('DOCTOR APPOINMENT',style: GoogleFonts.roboto(fontSize: 20,color: Colors.blue,fontWeight: FontWeight.bold)),
        ],
        )
    );
  }
}
