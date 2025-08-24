import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:weatherapp1/Modles/Weather Modle.dart';
import 'package:weatherapp1/Viwes/HomePage.dart';
class WeatherServices{
  final Dio dio;
  WeatherServices(this.dio);
 Future<WeatherModles>getCurrentWeather({required String Cityname})  async {
try {
  String basurl = "http://api.weatherapi.com/v1";
  String ApiKey = "46858898c10441d2a85173546241810";
  Response response = await dio.get(
      "$basurl/forecast.json?key=$ApiKey&q=$Cityname&days=1&aqi=no&alerts=no");
  WeatherModles weatherModles = WeatherModles.fromjson(response.data);

  return weatherModles;
}
on DioException catch(e){
  String errmassge = e.response?.data["error"]["message"]??"Oop there was an error";
throw Exception(errmassge);
}
catch(e){
log(e.toString());
throw Exception("there was an error, try again later");
}
}





}