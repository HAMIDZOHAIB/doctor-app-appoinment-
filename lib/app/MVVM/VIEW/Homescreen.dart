import 'package:doctor/app/MVVM/Model/features.dart';
import 'package:doctor/app/config/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          //mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                    Text('Hello', ),
                    SizedBox(
                      height: 7,
                    ),
                    Text('Hi Zohaib',style:
                    GoogleFonts.poppins(fontSize: 17,fontWeight: FontWeight.bold,color: Colors.black), ),

                  ],),
                  Container(
                    height: 70,
                    width: 70,
                    child: Image.asset(AppAssets.profile),
                  )
                ],
              ),
            ),
            SizedBox(
              height: 5,
            ),
            Container(
              height: 120,
              width: 280,
              decoration: BoxDecoration(
                color: Colors.blueAccent,
                borderRadius: BorderRadius.circular(20)
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 15.0,horizontal: 20.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundImage: AssetImage(AppAssets.profile)
                        ),
                        const SizedBox(width: 20),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Dr.Zohaib Radiologist',style: GoogleFonts.lato(color: Colors.white,fontWeight: FontWeight.bold),),
                            Text('Genral Doctor',style: GoogleFonts.poppins(color: Colors.grey[400],fontWeight: FontWeight.bold),),
                          ],
                        ),
                        const SizedBox(width: 10),
                        Icon(Icons.arrow_forward_ios,color: Colors.white,),

                      ],
                    ),

                  ),
                  SizedBox(
                      width: 200,
                  child: Divider(color: Colors.grey,thickness: 1,)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Icon(Icons.calendar_month_sharp,color: Colors.white,),
                      Text('Sunday ,16-SEP',style: GoogleFonts.poppins(color: Colors.white,fontSize: 10,)),
                      SizedBox(width: 10,),
                      Icon(Icons.access_time_filled_outlined,color: Colors.white),
                      Text('04:03 PM-10:00 PM',style: GoogleFonts.poppins(color: Colors.white,fontSize: 10,)),
                    ],
                  )
                ],

              ),

            ),
            SizedBox(height: 10,),
            Container(
              height: 45,
              width: 280,
              decoration: BoxDecoration(
                color:Colors.grey[200],
                borderRadius: BorderRadius.circular(15)
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Icon(Icons.search,color: Colors.grey,),
                  Text('Search doctor or health Issue',style: GoogleFonts.poppins(color: Colors.grey,fontSize: 13,),)
                ],
              ),
            ),
           SingleChildScrollView(
             scrollDirection: Axis.horizontal,
             child: Center(
               child: Row(
                 children: [
                   Features(title:'Covid 19', icon: Icons.severe_cold),
                   Features(title:'Doctor', icon: Icons.person),
                   Features(title:'Hospital', icon: Icons.vaccines),
                   Features(title:'Medicine', icon: Icons.medical_services),],
               ),
             ),
           ),
            Text('Near Doctor',
              style: GoogleFonts.poppins(color:
              Colors.black,fontSize: 15,
                  fontWeight: FontWeight.bold),),
            SizedBox(height: 10,),
            Container(
              height: 70,
              width: 280,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundImage: AssetImage(AppAssets.profile),
                    ),
                    SizedBox(width: 10,),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Dr Muzamil khan',style: GoogleFonts.poppins(color:
                        Colors.black,fontSize: 15,
                            fontWeight: FontWeight.bold)),
                        Text('Dental Specialist',style: GoogleFonts.poppins(color:
                        Colors.grey,fontSize: 12,
                            fontWeight: FontWeight.bold)),

                      ],
                    ),
                    SizedBox(width: 5,),
                    Row(
                      children: [
                        Icon(Icons.location_on,color: Colors.black12,),
                        SizedBox(width: 5,),
                        Text('1.2 KM')
                      ],
                    ),
                    SizedBox(height: 5,),


                  ],

                ),
              ),
            ),
            SizedBox(
              height: 5,
            ),
            Row(
              children: [
                Icon(Icons.access_time_filled_outlined,color: Colors.orangeAccent,),
                SizedBox(
                  width: 3,
                ),
                Text('4.8 (120 reviews)',style: GoogleFonts.poppins(color: Colors.orangeAccent,fontSize: 12)),
                SizedBox(
                  width: 9,
                ),
                Icon(Icons.access_time_filled_outlined,color: Colors.blue,),
                SizedBox(
                  width: 3,
                ),
                Text('open at 7:00 PM',style: GoogleFonts.poppins(color: Colors.blueAccent,fontSize: 12),),
              ],
            ),


          ],
        ),
      )
    );
  }
}
