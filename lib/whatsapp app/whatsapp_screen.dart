import 'package:flutter/material.dart';

class WhatsAppScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF181818),
      appBar: AppBar(
        toolbarHeight: 68,
        backgroundColor: Color(0xFF168C4B),
        leading: Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
        title: Row(
          children: [
            ClipRRect(
              child: Image.asset(
                "assets/images/hotel3.jpg",
                width: 36,
                height: 36,
                fit: BoxFit.cover,
              ),
              borderRadius: BorderRadiusGeometry.circular(50),
            ),
            SizedBox(width: 10),
            Text(
              "Ahmed Ali",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
        actions: [
          Icon(Icons.call_outlined, color: Colors.white, size: 20),
          SizedBox(width: 20),
          Icon(Icons.videocam_rounded, color: Colors.white, size: 20),
          SizedBox(width: 20),
          Icon(Icons.more_vert, color: Colors.white, size: 20),
        ],
      ),
      body: Stack(
        children: [
          Image.asset(
            "assets/images/background_pattern.png",
            fit: BoxFit.cover,
            height: double.infinity,
          ),
          Padding(
            padding: const EdgeInsets.only(
              top: 33,
              bottom: 20,
              left: 15,
              right: 15,
            ),
            child: Column(
              children: [
                Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Color(0xFF168C4B),
                    borderRadius: BorderRadiusGeometry.only(
                      bottomRight: Radius.circular(16),
                      bottomLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                    ),
                  ),
                  width: 79,
                  height: 51,
                  child: Text(
                    "Hello !",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
