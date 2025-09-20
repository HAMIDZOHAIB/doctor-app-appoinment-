import 'package:doctor/app/MVVM/VIEW/Cardlist.dart';
import 'package:doctor/app/MVVM/VIEW/mountaindetail.dart';
import 'package:flutter/material.dart';

class CustomCardCarousel extends StatelessWidget {
   CustomCardCarousel({super.key});

  @override
  final cardlist=Cardlist();
  Widget build(BuildContext context) {
    return Expanded(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: SizedBox(
            height: 400,
            child: PageView.builder(
              controller: PageController(viewportFraction: 0.8),
              itemCount: cardlist.cardDataList.length, // jitne cards chahiye
              itemBuilder: (context, index) {
                return _buildCard(context,index);
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCard(BuildContext context,int index) {
    final card= cardlist.cardDataList[index];


    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Card background
          InkWell(
            onTap: (){Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MountainDetailPage(
                  mountain: card.mountain,
                  city: card.City,
                  capital: card.Capital,
                  details: card.details,
                  picture: card.picture,
                ),
              ),
            );},
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              clipBehavior: Clip.antiAlias,
              child: Stack(
                children: [

                  Image.asset(
                    card.picture,
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.fill,
                  ),

                  // Dark overlay
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.1),
                    ),
                  ),

                  // Heart icon
                  const Positioned(
                    top: 10,
                    left: 10,
                    child: Icon(Icons.favorite, color: Colors.red, size: 28),
                  ),
                ],
              ),
            ),
          ),

          // Bottom floating container
          Positioned(
            bottom: 30,
            left: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  )
                ],
              ),
              child: Row(
                children: [
                  const Icon(Icons.location_on, color: Colors.red),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        card.City,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        card.mountain,
                        style: TextStyle(fontSize: 13, color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
