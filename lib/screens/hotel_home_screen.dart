import 'package:flutter/material.dart';
import 'package:flutter_first_app_oct/hotel%20app/rusable_Widget/hotel_card.dart';
import '../hotel app/data_model/data_model.dart';


class HomeScreen extends StatelessWidget {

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
