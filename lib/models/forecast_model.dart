import 'package:weather_app/models/hourmodel.dart';

class ForecastDayModel {
  final String date;
  
  final double maxTemp;
  final double minTemp;
  final String icon;
  final List<HourModel> hours;   // ADD THIS


  ForecastDayModel({
    required this.date,
    
    required this.maxTemp,
    required this.minTemp,
    required this.icon,
    required this.hours
  });

   factory ForecastDayModel.fromJson(Map<String, dynamic> json) {
    List hourJson = json["hour"];

    List<HourModel> hours =
        hourJson.map((e) => HourModel.fromJson(e)).toList();
    return ForecastDayModel(
      date: json["date"],
      
      maxTemp: (json["day"]["maxtemp_c"] as num).toDouble(),
      minTemp: (json["day"]["mintemp_c"] as num).toDouble(),
      icon: json["day"]["condition"]["icon"], 
      hours: hours // ADD THIS
    );
  }
}