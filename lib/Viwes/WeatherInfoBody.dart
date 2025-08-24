import 'package:flutter/cupertino.dart';
import 'package:weatherapp1/Cubits/Get%20Weather%20State.dart';
import 'package:weatherapp1/Modles/Weather Modle.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weatherapp1/main.dart';
class Weatherinfobody extends StatelessWidget {


  @override
  Widget build(BuildContext context) {

    WeatherModles weatherModles = BlocProvider.of<GetWeatherCubit>(context).weatherModles!;

    return  Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [
        getThemeColor(weatherModles.weathercondition),
          getThemeColor(weatherModles.weathercondition)[300]!,
          getThemeColor(weatherModles.weathercondition)[50]!,
        ],begin:Alignment.topCenter,end: Alignment.bottomCenter,
        ),

      ),
   child:  Padding(


      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
           Text(
           weatherModles.cityname,
            style: TextStyle(
              fontSize: 35,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text(
            "updated at :",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
           Text(
            weatherModles.date,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(
            height: 32,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: EdgeInsets.only(left: 20),
                child: Image.network("https:${weatherModles.image}"),
              ),
               Text(
                 weatherModles.temp.round().toString(),
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(right: 15),
                    child:  Text(
                  "max tump:${weatherModles.maxtemp.round().toString()} ",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: 15),
                    child:  Text(
                    " maintemp:${weatherModles.maintemp.round().toString()}",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
         const SizedBox(
            height: 32,
          ),
           Text(
           weatherModles.weathercondition,
            style: TextStyle(
              fontSize: 35,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    ),
    );

    throw UnimplementedError();
  }
}
