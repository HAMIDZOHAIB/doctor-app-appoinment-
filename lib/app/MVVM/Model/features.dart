import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Features extends StatelessWidget {
  final String title;
  final IconData icon;
  const Features({super.key,required this.title,required this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 13.0),
      child: Column(
        children: [
          Container(
            height: 50,
            width: 50,

            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius:BorderRadius.circular(100),
            ),
            child: Center(child: Icon(icon,color: Colors.blue),)
          ),
          Text(title,style: GoogleFonts.poppins(color:Colors.grey,fontSize: 10),),
        ],
      ),
    );
  }
}
