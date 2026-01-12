import 'package:flutter/material.dart';
import '../models/weather.dart';
import '../services/weather_service.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({Key? key}) : super(key: key);

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final TextEditingController _cityController = TextEditingController();
  late Future<Weather> weatherFuture;

  @override
  void initState() {
    super.initState();
    // Default city
    weatherFuture = WeatherService.getWeather('Caloocan');
  }

  void _searchWeather() {
    final String city = _cityController.text.trim();
    if (city.isEmpty) return;
    setState(() {
      weatherFuture = WeatherService.getWeather(city);
    });
  }

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Changed color from 0xFF00BCD4 to Purple
    const Color brandPurple = Colors.purple;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.wb_sunny, color: Colors.yellow, size: 20),
            SizedBox(width: 8),
            Text(
                'Weather App',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)
            ),
          ],
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: brandPurple, // Applied Purple here
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // SEARCH SECTION
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: TextField(
                      controller: _cityController,
                      decoration: const InputDecoration(
                        hintText: 'Enter city...',
                        prefixIcon: Icon(Icons.location_city, color: Colors.grey),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 10),
                      ),
                      onSubmitted: (_) => _searchWeather(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton.icon(
                  onPressed: _searchWeather,
                  icon: const Icon(Icons.search, size: 18),
                  label: const Text('Search'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: brandPurple, // Applied Purple here
                    foregroundColor: Colors.white,
                    minimumSize: const Size(100, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // WEATHER DISPLAY
            FutureBuilder<Weather>(
              future: weatherFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  // Changed spinner to purple so it's visible on white
                  return const Center(child: CircularProgressIndicator(color: brandPurple));
                }
                if (snapshot.hasError) {
                  return Text(
                      "Error: ${snapshot.error}",
                      style: const TextStyle(color: brandPurple)
                  );
                }
                if (snapshot.hasData) {
                  final weather = snapshot.data!;
                  return Stack(
                    alignment: Alignment.centerLeft,
                    children: [
                      // Main Weather Card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
                        decoration: BoxDecoration(
                          color: brandPurple, // Applied Purple here
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          children: [
                            Text(
                              weather.city,
                              style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              '${weather.temperature.toStringAsFixed(1)}°C',
                              style: const TextStyle(
                                  fontSize: 60,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white
                              ),
                            ),
                            Text(
                              weather.description,
                              style: const TextStyle(
                                  fontSize: 20,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w400
                              ),
                            ),
                            const SizedBox(height: 30),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                WeatherInfoColumn(
                                  icon: Icons.opacity,
                                  label: 'Humidity',
                                  value: '${weather.humidity}%',
                                ),
                                WeatherInfoColumn(
                                  icon: Icons.air,
                                  label: 'Wind Speed',
                                  value: '${weather.windSpeed.toStringAsFixed(1)} m/s',
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      // Decorative menu circle
                      Positioned(
                        left: -10,
                        child: CircleAvatar(
                          backgroundColor: Colors.white.withOpacity(0.9),
                          radius: 25,
                          child: const Icon(Icons.menu, color: Colors.black54),
                        ),
                      ),
                    ],
                  );
                }
                return const SizedBox();
              },
            ),
          ],
        ),
      ),
    );
  }
}

class WeatherInfoColumn extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const WeatherInfoColumn({
    super.key,
    required this.icon,
    required this.label,
    required this.value
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 28),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
      ],
    );
  }
}