import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weather_app/controllers/weatherController.dart';

class LoadingBar extends StatelessWidget {
  const LoadingBar({super.key});

  @override
  Widget build(BuildContext context) {
    final WeatherController weatherController = Get.find();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 25),
        child: Stack(
          children: [
            Container(
              height: 20,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: LinearGradient(
                  colors: [Colors.green.shade100, Colors.green.shade400],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
            ),
            Positioned.fill(
              child: Obx(() {
                return FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: weatherController.progress.value,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.green[900],
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                );
              }),
            ),
            Positioned.fill(
              child: Center(
                child: Obx(() {
                  return Text(
                    '${(weatherController.progress.value * 100).toInt()} %',
                    style: const TextStyle(color: Colors.white),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
