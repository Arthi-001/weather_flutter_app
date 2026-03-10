
import 'forecast_model.dart';
class WeatherModel {
  final String city;
  final double temp;
  final String condition;
  final String icon;
   final List<ForecastDayModel> forecastDays;
   final int isDay;

  WeatherModel({
    required this.city,
    required this.temp,
    required this.condition,
    required this.icon,
    required this.forecastDays,
    required this.isDay
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
     List forecastList = json["forecast"]["forecastday"] ?? [];

    List<ForecastDayModel> forecastDays =
        forecastList.map((e) => ForecastDayModel.fromJson(e)).toList();
    return WeatherModel(
      city: json["location"]["name"],
      temp: (json["current"]["temp_c"] as num).toDouble(),
      condition:json["current"]["condition"]["text"],
      icon: json["current"]["condition"]["icon"],
      isDay: json["current"]["is_day"],  
      forecastDays: forecastDays,
    );
  }
}