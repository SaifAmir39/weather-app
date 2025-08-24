import 'package:weatherapp1/Modles/Weather Modle.dart';
class WeathersState {}
class WeatherinitialState extends WeathersState {}
class weatherloadedState extends WeathersState  {
  weatherloadedState({required this.weatherModles});
  final WeatherModles weatherModles ;
}
class WeatherfailerState extends WeathersState {}

