import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weatherapp1/Cubits/Weathers%20States%20Cubites.dart';
import 'package:weatherapp1/Modles/Weather%20Modle.dart';
import 'package:weatherapp1/Viwes/WeatherInfoBody.dart';
import 'package:weatherapp1/Viwes/NoWeatherBody.dart';
import 'package:weatherapp1/Viwes/SearchBody.dart';
import 'package:weatherapp1/Cubits/Get Weather State.dart';
import 'package:bloc/bloc.dart';
class homepage extends StatefulWidget{

  @override
  State<homepage> createState() => _homepageState();
}

class _homepageState extends State<homepage> {
  @override
  Widget build(BuildContext context) {

    return Scaffold(

  appBar: AppBar(
actions: [
  IconButton(onPressed: (){
    Navigator.of(context).push(MaterialPageRoute(builder:(context){
      return SearchBody();



    }));


  },

     icon: Icon(Icons.search,
     size: 30,
       color: Colors.white,
     ),

  ),

],
    title:const Text("Weather App",
    style: TextStyle(
      fontSize: 30,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    ),
    ),
    backgroundColor: Colors.lightBlueAccent,


  ),

body:BlocBuilder<GetWeatherCubit,WeathersState>(builder:(context,State){
  if (State is WeatherinitialState) {
    return NoWeatherBody();
  }
    else if(State is weatherloadedState){


      return Weatherinfobody();

  }

  else {

    return Text("Oops there was an error, plase try later");
  }

  }

),
    );
    throw UnimplementedError();
  }
}