import 'package:flutter/material.dart';

class GreenScreen extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green,
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 120,),
            ReuseableText(),
            SizedBox(height: 22,),
            Image.asset("assets/images/hotel3.jpg"),
            ReuseableText(),
          ],
        ),
      ),
    );
  }
}

class ReuseableText extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Text("Hey11\n Screen2",style: TextStyle(color: Colors.white,fontWeight: FontWeight.w400,fontSize: 55),textAlign: TextAlign.center,);

  }

}

