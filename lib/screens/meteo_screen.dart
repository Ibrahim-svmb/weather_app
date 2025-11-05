import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weather_app/controllers/weatherController.dart';
import 'package:weather_app/models/weather.dart';

class MeteoScreen extends StatelessWidget {
  const MeteoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final WeatherController weatherController = Get.find();
    return Expanded(
      child: ListView.builder(
        itemCount: weatherController.weatherList.length,
        itemBuilder: (context, index) {
          Weather weather = weatherController.weatherList[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  image: DecorationImage(
                      image: AssetImage(weather.getBackgroundImage()),
                      fit: BoxFit.cover,
                  ),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),
                  leading:
                      Icon(weather.getIcon(), color: Colors.white60, size: 40),
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 8.0),
                        child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            weather.cityName,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            weather.weather[0].description,
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                                            ),
                      ),
                      const SizedBox(width: 10),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            '${weather.main.temperature}°C',
                            style: const TextStyle(
                              fontSize: 26,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
