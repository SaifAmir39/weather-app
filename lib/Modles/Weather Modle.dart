class WeatherModles {
  final String cityname;
  final String date;
  final double temp;
  final double maxtemp;
  final double maintemp;
  final String weathercondition;
  final String image;
  WeatherModles({
    required this.cityname,
    required this.date,
    required this.temp,
    required this.maxtemp,
    required this.maintemp,
    required this.weathercondition,
    required this.image,
  });
  factory WeatherModles.fromjson(json) {
    return WeatherModles(
      cityname: json["location"]["name"],
      date: json["current"]["last_updated"],
      temp: json["forecast"]["forecastday"][0]["day"]["avgtemp_c"],
      maxtemp: json["forecast"]["forecastday"][0]["day"]["maxtemp_c"],
      maintemp: json["forecast"]["forecastday"][0]["day"]["mintemp_c"],
      weathercondition: json["forecast"]["forecastday"][0]["day"]["condition"]
          ["text"],
      image: json["forecast"]["forecastday"][0]["day"]["condition"]["icon"],
    );
  }
}
