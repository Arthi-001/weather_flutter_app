import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {

  TextEditingController controller = TextEditingController();

  List<String> cities = [
    "Thiruvananthapuram",
    "Chennai",
    "Mumbai",
    "Delhi",
    "Bangalore",
    "Kochi",
    "Hyderabad",
    "Kolkata",
  ];

  List<String> filteredCities = [];

  @override
  void initState() {
    super.initState();
    filteredCities = cities;
  }

  void searchCity(String query) {
    query = query.trim();
    final results = cities.where((city) {
      return city.toLowerCase().contains(query.toLowerCase());
    }).toList();

    setState(() {
      filteredCities = results;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("Search City")),
      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(15),
            child: TextField(
              controller: controller,
              onChanged: searchCity,
              decoration: const InputDecoration(
                hintText: "Search city...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: filteredCities.length,
              itemBuilder: (context, index) {

                final city = filteredCities[index];

                return ListTile(
                  title: Text(city),
                  onTap: () {
                    Navigator.pop(context, city);
                  },
                );
              },
            ),
          )

        ],
      ),
    );
  }
}