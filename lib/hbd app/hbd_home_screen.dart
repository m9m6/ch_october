import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFC98CFF),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 120,),
            HbdTextReusable("HBD"),
            HbdTextReusable("Abdrahman"),
            SizedBox(height: 22,),
            Image.asset("assets/images/hbd.png"),
          ],
        ),
      ),
    );
  }
}

class HbdTextReusable extends StatelessWidget{
  String? text;

  HbdTextReusable(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text! ,style: TextStyle(color: Colors.white,fontWeight: FontWeight.w400,fontSize: 55),textAlign: TextAlign.center,);

  }

}