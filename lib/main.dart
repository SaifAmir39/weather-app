import 'dart:developer';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:weatherapp1/Viwes/HomePage.dart';
import 'package:weatherapp1/Cubits/Weathers States Cubites.dart';
import 'package:weatherapp1/Cubits/Get Weather State.dart';
import 'package:weatherapp1/Modles/Weather Modle.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetWeatherCubit(),
      child: Builder(builder: (context) =>
          BlocBuilder<GetWeatherCubit,WeathersState  >(
            builder: (context, state) {
              return MaterialApp(
                theme: ThemeData(
                  primarySwatch: getThemeColor(BlocProvider.of<GetWeatherCubit>(context).weatherModles?.weathercondition),

                ),
                debugShowCheckedModeBanner: false,
                home: homepage(),


              );
            },
          ),
      ),
    );
    throw UnimplementedError();
  }



}

MaterialColor getThemeColor(String? condition) {
  if (condition == null) {
    return Colors.deepPurple;
  }

  // Grouped color mapping for similar weather conditions
  if (condition.contains("sunny") || condition.contains("clear")) {
    return Colors.orange;
  } else if (condition.contains("partly cloudy")) {
    return Colors.blueGrey;
  } else if (condition.contains("cloudy") || condition.contains("overcast")) {
    return Colors.grey;
  } else if (condition.contains("mist") || condition.contains("fog")) {
    return Colors.blueGrey;
  } else if (condition.contains("rain") && condition.contains("freezing")) {
    return Colors.lightBlue;
  } else if (condition.contains("rain")) {
    return Colors.blue;
  } else if (condition.contains("sleet")) {
    return Colors.lightBlue;
  } else if (condition.contains("snow")) {
    return Colors.cyan;
  } else if (condition.contains("ice pellets")) {
    return Colors.blueGrey;
  } else if (condition.contains("thunder")) {
    return Colors.deepPurple;
  }

  // Default color for undefined conditions
  return Colors.blue;
}



