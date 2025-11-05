import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weather_app/controllers/weatherController.dart';
import 'package:weather_app/utils/constants.dart';
import 'progress_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final WeatherController weatherController = Get.find();

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(homeBg),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Center(
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Opacity(
                      opacity: 0.8,
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Colors.blue[100],
                        ),
                        child: Text(
                          'Bienvenue \nsur l\'application météo!',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.green[900],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () {
                  weatherController.startProgress();
                  Get.to(() => const ProgressScreen());
                },
                child: Text('Commencer',style: TextStyle(color: Colors.green[900],fontSize: 18),),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
