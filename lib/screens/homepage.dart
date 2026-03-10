import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/screens/searchscreen.dart';
import 'package:weather_app/weather_service/weather_service.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:weather_app/widgets/bottomclipper.dart';
import 'package:weather_app/widgets/weatherRow.dart';
import 'package:weather_app/widgets/weatheritem.dart';

Future<String> getCurrentCity() async {

  await Geolocator.requestPermission();

  Position position = await Geolocator.getCurrentPosition(
    desiredAccuracy: LocationAccuracy.high,
  );

  List<Placemark> placemarks = await placemarkFromCoordinates(
    position.latitude,
    position.longitude,
  );

  return placemarks[0].locality ?? "";
}


class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
 int selectedIndex = 0;
 int selectedDayIndex = 0; 
 bool isExpanded = false;
  WeatherModel? weather; 
 WeatherService weatherService = WeatherService();


List<WeatherModel> weatherList = [];
bool isLoading = true;
bool isForecastLoading = true;
String getDay(String date) {
  DateTime parsedDate = DateTime.parse(date);
  return DateFormat('EEEE').format(parsedDate);
}




@override
void initState() {
  super.initState();
 loadLocationWeather();
  
}
void loadLocationWeather() async {
  try {
    String city = "Thiruvananthapuram";
    weather = await WeatherService().fetchWeather(city);

    setState(() {
      weatherList = [weather!]; 
      isLoading = false;       
    });

  } catch (e) {
    print(e);
    setState(() {
      isLoading = false;
    });
  }
}


String getWeatherIcon(String condition) {
  switch (condition) {
    case "Clouds":
      return "☁";
    case "Rain":
      return "🌧";
    case "Clear":
      return "☀";
    case "Snow":
      return "❄";
    case "Mist":
      return "🌫";
    case "Thunderstorm":
      return "⛈";
    default:
      return "☀";
  }
}


List<String> cities = [
  "Thiruvananthapuram",
  "Chennai",
  "Mumbai",
  "Delhi",
  "Bangalore",
];

List<Color> getBackgroundGradient(String? condition, int? isDay) {

  if (condition == null) {
    return [
      Colors.blue.shade200,
      Colors.blue.shade400,
    ];
  }

  condition = condition.toLowerCase();

  
  if (condition.contains("sunny") || condition.contains("clear")) {
    return [
      const Color.fromARGB(255, 233, 154, 35),
      Colors.redAccent
    ];
  }

  
  if (condition.contains("cloud")|| condition.contains("partly cloudy")) {
    return [
      Colors.grey.shade400,
      Colors.grey.shade600,
    ];
  }

 
  if (condition.contains("rain")) {
    return [
      Colors.blueGrey.shade400,
      Colors.blueGrey.shade700,
    ];
  }

  
  if (condition.contains("snow")) {
    return [
      Colors.blue.shade100,
      Colors.blue.shade300,
    ];
  }

  
  if (isDay == 0) {
    return [
      Colors.indigo.shade700,
      Colors.black,
    ];
  }

  
  return [
    Colors.blue.shade200,
    Colors.blue.shade400,
  ];
}
Color getThemeColor(String? condition, int? isDay) {
  if (condition == null) {
    return Colors.blue;
  }

  condition = condition.toLowerCase();

  if (condition.contains("sunny") || condition.contains("clear")) {
    return Colors.orange;
  }

  if (condition.contains("cloud")) {
    return Colors.grey;
  }

  if (condition.contains("rain")) {
    return Colors.blueGrey;
  }

  if (condition.contains("snow")) {
    return Colors.blue;
  }

  if (isDay == 0) {
    return Colors.indigo;
  }

  return Colors.blue;
}

String getWeatherImage(String? condition, int? isDay) {

  if (condition == null) {
    return "assets/icons/sun.svg";
  }

  condition = condition.toLowerCase();

  
  if (condition.contains("cloud")|| condition.contains("partly cloudy")) {
    return "assets/icons/clouds.svg";
  }

 
  if (condition.contains("rain")) {
    return "assets/icons/rain.svg";
  }

 
  if (condition.contains("snow")) {
    return "assets/icons/snowy.svg";
  }

 
  if (condition.contains("clear") || condition.contains("sunny")) {
    return isDay == 0
        ? "assets/icons/full-moon.svg"
        : "assets/icons/sun.svg";
  }

  // Default
  return isDay == 0
      ? "assets/icons/full-moon.svg"
      : "assets/icons/sun.svg";
}



Future<void> loadWeather() async {
  try {
    List<WeatherModel> tempList = [];

    for (String city in cities) {
      final data = await weatherService.fetchWeather(city);
      tempList.add(data);
    }

    setState(() {
      weatherList = tempList;
      isLoading = false;
    });

  } catch (e) {
    print("Error: $e");
    setState(() {
      isLoading = false;
    });
  }
}



  @override
  Widget build(BuildContext context) {
    final Size size =  MediaQuery.of(context).size;
    
    final cityWeather = weatherList.length > selectedIndex
    ? weatherList[selectedIndex]
    : null;
    if(weatherList.isNotEmpty){print(weatherList[0].city);}
    final hourlyList =
    (cityWeather != null && cityWeather.forecastDays.length > selectedDayIndex)
        ? cityWeather.forecastDays[selectedDayIndex].hours
        : [];
    
    final forecastDays = cityWeather?.forecastDays ?? [];
    final condition = cityWeather?.condition;
final isDay = cityWeather?.isDay;
    
      
    return Scaffold(backgroundColor: Colors.white,
      body: isLoading
    ? const Center(child: CircularProgressIndicator())
    :  Stack(
  children: [
    Container(
      height: size.height ,
      width: size.width,
      decoration:  BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: getBackgroundGradient(condition, isDay),
        ),
      ),),
     
          
        SafeArea(
          child: Column(
            children: [
            SizedBox(height: size.height * 0.06), 
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: size.width * 0.05),
              child: GestureDetector(
                        onTap: () async {
                          print("Search tapped");
                         final city=await Navigator.push(
                            context,
                            MaterialPageRoute(
              builder: (context) => const SearchScreen(),
                            ),
                          );
                          if(city==null)return;
                          try {
                          final newWeather = await weatherService.fetchWeather(city.trim());
                        
                          setState(() {
                            
                            weatherList.add(newWeather);
                            selectedIndex =  weatherList.length - 1;
                          });
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("City not found")),
                          );
                        }
                        
                        
                        },
                        
                        child: Container(
                          height: size.height * 0.06,
                          width: size.width * 0.9,
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(35),
                          ),
                          child: const Row(
                            children: [
              Icon(Icons.search, color: Colors.grey),
              SizedBox(width: 10),
              Text(
                "Search Cities",
                style: TextStyle(color: Colors.grey),
              ),
                            ],
                          ),
                        ),
              ),
            ),               
                     
            SizedBox(height: size.height * 0.04),
            Text(
           cityWeather?.condition ?? "",
            style: const TextStyle(
              fontSize: 23,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
            SizedBox(height: size.height * 0.03),
           Text(
            "${cityWeather?.temp ?? ""}°",
            style: const TextStyle(
              fontSize: 40,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
                 
              
          
              
              Positioned(top: size.height * 0.3,
              left: size.width* 0.25,
                child: Center(
          child: AnimatedSwitcher(
            duration: Duration(milliseconds: 600),
            child: SvgPicture.asset(
             getWeatherImage(condition ?? "", isDay),
             key: ValueKey(getWeatherImage(condition, isDay)),
              height: size.height * 0.25,
            ),
          ),
                ),
              ),],),
        ),

    
    
   SizedBox(height: size.height*0.1,),
   DraggableScrollableSheet(
  initialChildSize: 0.372,
  minChildSize: 0.37,
  maxChildSize: 0.9,
  builder: (context, scrollController) {
    return ClipPath(
      clipper: BottomWaveClipper(),
      child: Container(
        padding: const EdgeInsets.all(25),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(40),
            topRight: Radius.circular(40),
          ),
        ),
        child: ListView(
          controller: scrollController,
          children: [

            

            Text(
              cityWeather?.city ??"",
              textAlign: TextAlign.center,
              style:  TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
               color: getThemeColor(condition ?? "", isDay),
              ),
            ),

            SizedBox(height: size.height * 0.02),

            /// HOURLY LIST
            SizedBox(
              height: size.height * 0.09,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: hourlyList.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(width: 20),
                itemBuilder: (context, index) {

                  final hour = hourlyList[index];

                  DateTime parsedTime = DateTime.parse(hour.time);
                  String formattedTime =
                      DateFormat('h a').format(parsedTime).toLowerCase();

                  return weatherItem(
                    formattedTime,
                    Image.network(
                      "https:${hour.icon}",
                      height: size.height * 0.04,
                    ),
                     getThemeColor(condition, isDay),
                  );
                },
              ),
            ),

            SizedBox(height: size.height * 0.07),

            /// TODAY / TOMORROW
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedDayIndex = 0;
                      });
                    },
                    child: Column(
                      children: [
                        Text(
                          "Today",
                          style: TextStyle(
                            color: selectedDayIndex == 0
                                ?  getThemeColor(condition ?? "", isDay)
                                : Colors.grey,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 5),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          height: 3,
                          color: selectedDayIndex == 0
                              ? getThemeColor(condition ?? "", isDay)
                              : Colors.grey.shade300,
                        ),
                      ],
                    ),
                  ),
                ),

                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedDayIndex = 1;
                      });
                    },
                    child: Column(
                      children: [
                        Text(
                          "Tomorrow",
                          style: TextStyle(
                            color: selectedDayIndex == 1
                                ? getThemeColor(condition ?? "", isDay)
                                : Colors.grey,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 5),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          height: 3,
                          color: selectedDayIndex == 1
                              ? getThemeColor(condition ?? "", isDay)
                              : Colors.grey.shade300,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            /// TITLE
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children:  [
                  Expanded(
                    flex: 3,
                    child: Text(
                      "Days",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: getThemeColor(condition ?? "", isDay),
                      ),
                    ),
                  ),
                  Expanded(flex: 4, child: SizedBox()),
                  Expanded(
                    flex: 2,
                    child: Text(
                      "Min - Max",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: getThemeColor(condition ?? "", isDay),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            /// FORECAST LIST
            ...forecastDays.take(10).map((day) {
              return weatherRow(
                getDay(day.date),
                day.icon,
                day.minTemp.round().toString(),
                day.maxTemp.round().toString(),
              );
            }).toList(),

          ],
        ),
      ),
    );
  },
) 
  ]))
  ;

         
   
        }
        
       
    
}



   

 
    
