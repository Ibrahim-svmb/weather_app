import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:weather_app/utils/constants.dart';
import 'package:qweather_icons/qweather_icons.dart';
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
        return QWeatherIcons.tag_100.iconData;
      case 'few clouds':
        return QWeatherIcons.tag_102.iconData;
      case 'mostly cloudy':
        return QWeatherIcons.tag_103.iconData;
      case 'partly cloudy':
        return QWeatherIcons.tag_103.iconData;
      case 'overcast clouds':
        return QWeatherIcons.tag_104.iconData;
      case 'clear':
        return QWeatherIcons.tag_100.iconData;
      case 'scattered clouds':
        return QWeatherIcons.tag_102.iconData;
      case 'broken clouds':
        return QWeatherIcons.tag_101.iconData;
      case 'shower rain':
        return QWeatherIcons.tag_300.iconData;
      case 'rain':
        return QWeatherIcons.tag_399.iconData;
      case 'moderate rain':
        return QWeatherIcons.tag_306.iconData;
      case 'thunderstorm':
        return QWeatherIcons.tag_302.iconData;
      case 'snow':
        return QWeatherIcons.tag_499.iconData;
      case 'mist':
        return QWeatherIcons.tag_500.iconData;
      case 'light rain':
        return QWeatherIcons.tag_305.iconData;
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

