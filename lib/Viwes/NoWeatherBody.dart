import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class NoWeatherBody extends StatelessWidget{

  @override
  Widget build(BuildContext context) {

      return Padding(padding:EdgeInsets.symmetric(horizontal: 16),
      child: Center(
        child:Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Text("theres is no weather 😞",
            style: TextStyle(
              fontSize: 30,

            ),
            ),
            Text("start seacrching 🔍",
            style: TextStyle(
              fontSize: 30,

            ),

            ),


          ],

        ),


      ),



    );
    throw UnimplementedError();
  }



}
