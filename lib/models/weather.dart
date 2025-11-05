import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:weather_app/utils/constants.dart';
import 'package:weather_icons/weather_icons.dart';
part 'weather.g.dart';

@JsonSerializable()
class Weather {
  @JsonKey(name: 'name')
  final String cityName;

  @JsonKey(name: 'main')
  final Main main;

  @JsonKey(name: 'weather')
  final List<WeatherDescription> weather;

  Weather({required this.cityName, required this.main, required this.weather});

  factory Weather.fromJson(Map<String, dynamic> json) =>
      _$WeatherFromJson(json);

  Map<String, dynamic> toJson() => _$WeatherToJson(json as Weather);

  IconData getIcon() {
    switch (weather[0].description.toLowerCase()) {
      case 'clear sky':
        return WeatherIcons.day_sunny;
      case 'few clouds':
        return WeatherIcons.day_sunny_overcast;
      case'mostly cloudy':
        return WeatherIcons.day_cloudy;
      case 'partly cloudy':
        return WeatherIcons.day_cloudy_high;
      case 'overcast clouds':
        return WeatherIcons.day_sunny_overcast;
      case 'clear':
        return WeatherIcons.day_sunny;
      case 'scattered clouds':
        return WeatherIcons.day_sunny_overcast;
      case 'broken clouds':
        return WeatherIcons.day_cloudy;
      case 'shower rain':
        return WeatherIcons.day_rain_mix;
      case 'rain':
        return WeatherIcons.day_rain;
      case 'moderate rain':
        return WeatherIcons.rain_mix;
      case 'thunderstorm':
        return WeatherIcons.day_thunderstorm;
      case'snow':
        return WeatherIcons.day_snow;
      case'mist':
        return WeatherIcons.day_fog;
      case 'light rain':
        return WeatherIcons.day_rain_mix;
      default:
        return Icons.help_outline;
    }
  }
  String getBackgroundImage() {
    switch (weather[0].description.toLowerCase()) {
      case 'clear sky':
        return clearSky;
      case 'few clouds':
        return partlyCloudy;
      case'mostly cloudy':
        return mostlyCloudy;
      case 'partly cloudy':
        return partlyCloudy;
      case 'overcast clouds':
        return manyCloud;
      case 'clear':
        return clearSky;
      case 'scattered clouds':
        return scatteredCloud;
      case 'broken clouds':
        return brokenClouds;
      case 'shower rain':
        return showerRain;
      case 'rain':
        return rainy;
      case 'moderate rain':
        return showerRain;
      case 'thunderstorm':
        return thunderstorm;
      case'snow':
        return '';
      case'mist':
        return mist;
      case 'light rain':
        return rainy;
      default:
        return clearSky;
    }
  }
}

@JsonSerializable()
class Main {
  @JsonKey(name: 'temp')
  final double temperature;

  Main({required this.temperature});

  factory Main.fromJson(Map<String, dynamic> json) => _$MainFromJson(json);

  Map<String, dynamic> toJson() => _$MainToJson(json as Main);
}

@JsonSerializable()
class WeatherDescription {
  @JsonKey(name: 'description')
  final String description;

  WeatherDescription({required this.description});

  factory WeatherDescription.fromJson(Map<String, dynamic> json) =>
      _$WeatherDescriptionFromJson(json);

  Map<String, dynamic> toJson() => _$WeatherDescriptionToJson(json as WeatherDescription);
}

