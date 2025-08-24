import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weatherapp1/Cubits/Get%20Weather%20State.dart';
import 'package:weatherapp1/Modles/Weather Modle.dart';
import 'package:weatherapp1/Services/Weather%20Services.dart';
import 'package:weatherapp1/Viwes/HomePage.dart';

class SearchBody extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Search City"),
      ),
      body: Center(
        child: TextField(
          onSubmitted: (value) async {
          var Getwather =  BlocProvider.of <GetWeatherCubit> (context) ;
         Getwather.getcreantweathercubit(cityname: value);

            Navigator.of(context).pop();
          },
          decoration: InputDecoration(
            hintText: "Enter city name",
            hintStyle: TextStyle(
              color: Colors.grey,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
            labelText: "Search",
            contentPadding: EdgeInsets.symmetric(horizontal: 32, vertical: 32),
            prefixIcon: Icon(CupertinoIcons.search),
            border: OutlineInputBorder(
              borderSide: BorderSide(
                color: Colors.lightBlueAccent,
              ),
            ),
          ),
        ),
      ),
    );
  }
}


