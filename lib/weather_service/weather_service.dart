import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:weather_app/models/weather_model.dart';

class WeatherService {
  final String apiKey = "a59ff34141cd4199bb465915260503";

  Future<WeatherModel> fetchWeather(String city) async {
   print("City received: $city");
   print("Fetching weather for $city");
    final url = Uri.parse(
  "https://api.weatherapi.com/v1/forecast.json?key=$apiKey&q=$city&days=10&aqi=no&alerts=no");

   final response = await http.get(url);
    print("Status Code: ${response.statusCode}");
  print("Response Body: ${response.body}");

    if (response.statusCode == 200) {
    return WeatherModel.fromJson(jsonDecode(response.body));
  } else {
    throw Exception("City not found");
  }
}
  } 
