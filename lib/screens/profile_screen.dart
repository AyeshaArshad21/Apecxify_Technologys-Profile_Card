// 🔸 profile_screen.dart

import 'package:flutter/material.dart';
import 'package:profile_card/util/top_design.dart';
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: Colors.grey[300],
      body: Center(
        child: ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(20),
          child: Container(
            height: 500,
            width: 350,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              //borderRadius: BorderRadius.circular(12),
            ),
            child: Stack(
              children: [
                /// 👇 Use custom background class here
                const TopDesign(),
          
                Column(
                  children: [
                    const SizedBox(height: 70),
                    CircleAvatar(
                      radius: 60,
                      backgroundColor: Colors.white,
                      child: CircleAvatar(
                        radius: 56,
                        backgroundImage: AssetImage('assets/images/user.png'),
                        backgroundColor: Colors.transparent,
                      ),
                    ),
                    SizedBox(height: 10),
          
                    // text
                    Text(
                      "AYESHA ARSHAD",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      " ------ Flutter Developer",
                      style: TextStyle(
                        color: Colors.grey[800]
                        ),
                    ),
                    const SizedBox(height: 20),
          
                    // Info Section
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 40),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          InfoRow(label: "ID", value: "2124"),
                          InfoRow(label: "Phone", value: "92 31144889900"),
                          InfoRow(label: "Email", value: "aishaarshad11@gmail.com"),
                        ],
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(
            "$label: ",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          Flexible(child: Text(value)),
        ],
      ),
    );
  }
}
