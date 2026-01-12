import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
// Ensure this import matches your project structure
import 'package:weather_app/models/weather.dart';

void main() {
  group('Weather Model Tests', () {
    test('should create a valid Weather object from Manila JSON sample', () {
      // 1. Realistic JSON Sample for Manila from OpenWeatherMap (Units: Metric)
      final Map<String, dynamic> manilaJson = {
        "coord": {"lon": 120.9822, "lat": 14.5995},
        "weather": [
          {
            "id": 801,
            "main": "Clouds",
            "description": "few clouds",
            "icon": "02d"
          }
        ],
        "base": "stations",
        "main": {
          "temp": 31.02,
          "feels_like": 35.02,
          "temp_min": 30.00,
          "temp_max": 32.22,
          "pressure": 1010,
          "humidity": 65
        },
        "visibility": 10000,
        "wind": {"speed": 4.12, "deg": 80},
        "clouds": {"all": 75},
        "dt": 1705024800,
        "sys": {
          "type": 2,
          "id": 2017732,
          "country": "PH",
          "sunrise": 1704975850,
          "sunset": 1705016600
        },
        "timezone": 28800,
        "id": 1701668,
        "name": "Manila",
        "cod": 200
      };

      // 2. Act: Call the fromJson factory
      final weather = Weather.fromJson(manilaJson);

      // 3. Assert: Verify the data matches the expected fields
      expect(weather.city, 'Manila');
      expect(weather.temperature, 31.02);
      expect(weather.mainCondition, 'Clouds');
    });

    test('should handle integer temperatures as doubles', () {
      // OpenWeatherMap often returns an int (e.g., 30) instead of a double (30.0)
      final Map<String, dynamic> intTempJson = {
        "name": "Manila",
        "main": {"temp": 30, "humidity": 65
        },
        "wind": {"speed": 5          // Integer instead of double
        },
        "weather": [
          {"description": "clear sky", "main": "Clear"}
        ]
      };

      final weather = Weather.fromJson(intTempJson);

      // These should pass now because (30 as num).toDouble() is 30.0
      expect(weather.temperature, 30.0);
      expect(weather.windSpeed, 5.0);
    });

  });
}