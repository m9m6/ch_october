import 'package:flutter/material.dart';

// Reusable Hotel Card
class HotelCard extends StatelessWidget {
  final String image; //"assets/images/hotel.png",
  final String title; //hotel title

  HotelCard({super.key, required this.image, required this.title});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 231,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              image,
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          // Hotel Name
          Positioned(
            bottom: 8,
            left: 8,
            right: 8,
            child: Container(
              height: 35,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFF024383),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
