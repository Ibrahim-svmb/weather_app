import 'dart:async';
import 'package:get/get.dart';
import 'package:weather_app/models/weather.dart';
import 'package:weather_app/service/weather_service.dart';

class WeatherController extends GetxController {
  final WeatherService weatherService;
  final String apiKey = 'c9197acade7815a67ea37bca82847a9b';
  final List<String> cities = ['Berlin', 'Milan', 'Tokyo', 'Moscow', 'Dakar'];

  var weatherList = <Weather>[].obs;
  var progress = 0.0.obs;
  var messageIndex = 0.obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  final List<String> messages = [
    'Nous téléchargeons les données…',
    'C’est presque fini…',
    'Plus que quelques secondes avant d’avoir le résultat…'
  ];

  Timer? messageTimer;
  Timer? progressTimer;
  Timer? weatherTimer;

  WeatherController(this.weatherService);

  void startProgress() {
    reset();
    isLoading(true);
    rotateMessages();
    updateProgress();
    updateWeather();
  }

  void reset() {
    progress(0.0);
    messageIndex(0);
    errorMessage('');
    isLoading(false);
    weatherList.clear();
    messageTimer?.cancel();
    progressTimer?.cancel();
    weatherTimer?.cancel();
  }

  void resetOnquit() {
    isLoading(false);
    weatherList.clear();
    messageTimer?.cancel();
    progressTimer?.cancel();
    weatherTimer?.cancel();
  }

  void rotateMessages() {
    messageTimer = Timer.periodic(const Duration(seconds: 6), (timer) {
      if (!isLoading.value) {
        timer.cancel();
      }
      messageIndex((messageIndex.value + 1) % messages.length);
    });
  }

  void updateProgress() {
    progressTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!isLoading.value) {
        timer.cancel();
      }
      progress.value += 1 / 60;
      if (progress.value >= 1.0) {
        timer.cancel();
        isLoading(false);
      }
    });
  }

  void updateWeather() {
    int cityIndex = 0;
    weatherTimer = Timer.periodic(const Duration(seconds: 10), (timer) async {
      if (cityIndex >= cities.length) {
        timer.cancel();
        isLoading(false);
        return;
      }

      try {
        Weather weather = await weatherService.fetchWeather(cities[cityIndex], "metric", apiKey);
        weatherList.add(weather);
        print('Weather for ${cities[cityIndex]} added: $weather');
      } catch (e) {
        errorMessage(e.toString());
        isLoading(false);
        print('Error fetching weather for ${cities[cityIndex]}: $e');
        timer.cancel();
      }
      cityIndex++;
    });
  }
}
