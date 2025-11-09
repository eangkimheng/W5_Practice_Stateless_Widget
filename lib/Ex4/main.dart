import 'package:flutter/material.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text('Weather Forecast'),
          backgroundColor: Colors.blueAccent,
          centerTitle: true,
        ),
        body: const WeatherList(),
      ),
    );
  }
}

class WeatherList extends StatelessWidget {
  const WeatherList({super.key});

  @override
  Widget build(BuildContext context) {
    final cities = [
      CityWeather('Phnom Penh', 12.2, 30, 40, 'assets/ex4/cloudy.png', [Colors.blueAccent, Colors.purpleAccent]),
      CityWeather('Paris', 22.2, 10, 40, 'assets/ex4/sunny.png', [Colors.greenAccent, Colors.teal]),
      CityWeather('Rome', 45.2, 10, 40, 'assets/ex4/sunnyCloudy.png', [Colors.pinkAccent, Colors.redAccent]),
      CityWeather('Toulouse', 45.2, 10, 40, 'assets/ex4/veryCloudy.png', [Colors.orangeAccent, Colors.amber]),
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: cities.length,
      itemBuilder: (context, index) {
        return WeatherCard(city: cities[index]);
      },
    );
  }
}

class CityWeather {
  final String name;
  final double temp;
  final double min;
  final double max;
  final String image;
  final List<Color> gradient;

  CityWeather(this.name, this.temp, this.min, this.max, this.image, this.gradient);
}

class WeatherCard extends StatelessWidget {
  final CityWeather city;
  const WeatherCard({super.key, required this.city});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: PhysicalModel(
        color: Colors.white,
        elevation: 8,
        shadowColor: Colors.grey[400]!,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: city.gradient,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundImage: AssetImage(city.image),
                      radius: 25,
                      backgroundColor: Colors.white,
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          city.name,
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        Text('Min: ${city.min}°C', style: const TextStyle(color: Colors.white70)),
                        Text('Max: ${city.max}°C', style: const TextStyle(color: Colors.white70)),
                      ],
                    ),
                  ],
                ),
                Text(
                  '${city.temp}°C',
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
