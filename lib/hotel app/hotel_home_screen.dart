import 'package:flutter/material.dart';
import 'package:flutter_first_app_oct/hotel%20app/rusable_Widget/hotel_card.dart';


class Hotel {
  final String image; //"assets/images/hotel.png",
  final String title; //hotel title

  Hotel({required this.image, required this.title});
}

class HomeScreen extends StatelessWidget {
  final List<Hotel> hotels = [
    Hotel(image: "assets/images/hotel.png", title: "Sharm El Shikh"),
    Hotel(image: "assets/images/hotel2.png", title: "Alexandria"),
    Hotel(image: "assets/images/hotel3.jpg", title: "Cairo"),
    Hotel(image: "assets/images/hotel4.png", title: "ALEAN ELSO5Na"),
    Hotel(image: "assets/images/hotel.png", title: "Dahab"),
    Hotel(image: "assets/images/hotel2.png", title: "Sahel"),
    Hotel(image: "assets/images/hotel4.png", title: "marsa matroh"),
    Hotel(image: "assets/images/hotel3.jpg", title: "Elalamen"),
    Hotel(image: "assets/images/hotel3.jpg", title: "Elalamen"),
    Hotel(image: "assets/images/hotel3.jpg", title: "Elalamen"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Header
              Container(
                width: 393,
                height: 51,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Color(0xFF024383),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  "Available Hotels",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),

              SizedBox(height: 8),

              Expanded(
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 194 / 231,
                  ),
                  itemCount: hotels.length,
                  itemBuilder: (context, index) {
                    return HotelCard(
                      image: hotels[index].image,
                      title: hotels[index].title,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
