import 'Weathers States Cubites.dart';
import 'package:weatherapp1/Cubits/Get Weather State.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weatherapp1/Modles/Weather%20Modle.dart';
import 'package:weatherapp1/Viwes/WeatherInfoBody.dart';
import 'package:weatherapp1/Viwes/NoWeatherBody.dart';
import 'package:weatherapp1/Viwes/SearchBody.dart';
import 'package:weatherapp1/Services/Weather Services.dart';
import 'package:weatherapp1/Modles/Weather Modle.dart';
import 'package:dio/dio.dart';

class GetWeatherCubit extends Cubit <WeathersState>{
  GetWeatherCubit () : super(WeatherinitialState());
 WeatherModles? weatherModles;
 Future getcreantweathercubit ({required String cityname }) async{
try{
  weatherModles = await WeatherServices(Dio()).getCurrentWeather(Cityname:cityname );
emit(weatherloadedState(weatherModles: weatherModles!));

  }

catch (e){
emit(WeatherfailerState());

}
}

}