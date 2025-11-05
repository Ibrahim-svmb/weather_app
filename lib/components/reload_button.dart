import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weather_app/controllers/weatherController.dart';

class ReloadButton extends StatelessWidget {
  const ReloadButton({super.key});

  @override
  Widget build(BuildContext context) {
    final WeatherController weatherController = Get.find();
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ElevatedButton(
        onPressed: weatherController.startProgress,
        child: Text(
          'Recommencer',
          style: TextStyle(fontSize: 18,color: Colors.green[900],),
        ),
      ),
    )
    ;
  }
}
