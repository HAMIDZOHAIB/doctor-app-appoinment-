import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../config/app_assets.dart' show AppAssets;


class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.qr_code), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 50),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                CircleAvatar(
                  radius: 20,
                  backgroundImage: AssetImage(AppAssets.profile),
                ),
                Icon(Icons.notifications, color: Colors.white, size: 28),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // ✅ Balance Section
          Text("Available Balance",
              style: GoogleFonts.poppins(
                  fontSize: 16, color: Colors.white70)),
          const SizedBox(height: 8),
          Text("\$2000.54",
              style: GoogleFonts.poppins(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white)),

          const SizedBox(height: 20),

          // ✅ White Rounded Container
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Quick Actions
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildAction(Icons.add, "Top Up"),
                        _buildAction(Icons.send, "Send"),
                        _buildAction(Icons.request_page, "Request"),
                        _buildAction(Icons.history, "History"),
                      ],
                    ),
                    const SizedBox(height: 25),

                    // Payment List
                    Text("Payment List",
                        style: GoogleFonts.poppins(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 15),
                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 4,
                      children: [
                        _buildPayment(Icons.wifi, "Internet"),
                        _buildPayment(Icons.bolt, "Electricity"),
                        _buildPayment(Icons.card_giftcard, "Voucher"),
                        _buildPayment(Icons.verified_user, "Assurance"),
                        _buildPayment(Icons.phone_android, "Mobile Credit"),
                        _buildPayment(Icons.receipt, "Bill"),
                        _buildPayment(Icons.store, "Merchant"),
                        _buildPayment(Icons.more_horiz, "More"),
                      ],
                    ),

                    const SizedBox(height: 25),
                    // Promo Section
                    Text("Promo & Discount",
                        style: GoogleFonts.poppins(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 15),
                    Container(
                      height: 120,
                      decoration: BoxDecoration(
                        color: Colors.deepPurple.shade100,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text("Special Offer for Today's Top Up 🎉",
                            style: GoogleFonts.poppins(
                                fontSize: 16, fontWeight: FontWeight.w600)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAction(IconData icon, String title) {
    return Column(
      children: [
        CircleAvatar(
          radius: 25,
          backgroundColor: Colors.deepPurple.shade50,
          child: Icon(icon, color: Colors.deepPurple, size: 28),
        ),
        const SizedBox(height: 8),
        Text(title,
            style: GoogleFonts.poppins(fontSize: 12, color: Colors.black)),
      ],
    );
  }

  Widget _buildPayment(IconData icon, String title) {
    return Column(
      children: [
        CircleAvatar(
          radius: 22,
          backgroundColor: Colors.deepPurple.shade50,
          child: Icon(icon, color: Colors.deepPurple, size: 24),
        ),
        const SizedBox(height: 6),
        Text(title,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(fontSize: 11, color: Colors.black)),
      ],
    );
  }
}
