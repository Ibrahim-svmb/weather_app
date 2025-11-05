import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weather_app/components/reload_button.dart';
import 'package:weather_app/controllers/weatherController.dart';
import 'package:weather_app/components/loading_bar.dart';
import 'package:weather_app/screens/meteo_screen.dart';
import 'package:weather_app/utils/constants.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final WeatherController weatherController = Get.find();

    return Stack(
      children:[ Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(meteoBg),
              fit: BoxFit.cover,
            ),
          ),
          child: Center(
            child: Obx(() {
              if (weatherController.isLoading.value) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      weatherController.messages[weatherController.messageIndex.value],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.lightGreenAccent,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const LoadingBar(),
                  ],
                );
              } else if (weatherController.errorMessage.isNotEmpty) {
                return Text('Erreur: ${weatherController.errorMessage}');
              } else {
                // return const MeteoScreen();
                return const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    MeteoScreen(),
                    ReloadButton(),
                    SizedBox(height: 15),
                  ],
                );
              }
            }),
          ),
        ),
      ),
        SafeArea(
          child: Opacity(
            opacity: 0.6,
            child: Container(
              margin: const EdgeInsets.only(left: 25),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: const Icon(Icons.arrow_back_ios_rounded),
                onPressed: () {
                  Navigator.pop(context);
                  weatherController.resetOnquit();
                }
              ),
            ),
          ),
        ),
      ]
    );
    
  }
}

