import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../models/weather.dart';

part 'weather_service.g.dart';

@RestApi(baseUrl: "https://api.openweathermap.org/data/2.5/")
abstract class WeatherService {
  factory WeatherService(Dio dio, {String baseUrl}) = _WeatherService;

  @GET("/weather")
  Future<Weather> fetchWeather(
      @Query("q") String city,
      @Query("units") String units,
      @Query("appid") String apiKey,
      );
}
