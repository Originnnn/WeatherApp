/// Model class để lưu trữ dữ liệu thời tiết
class WeatherModel {
  final String cityName;
  final double temperature;
  final String description;
  final String icon;
  final double feelsLike;
  final int humidity;
  final double windSpeed;

  WeatherModel({
    required this.cityName,
    required this.temperature,
    required this.description,
    required this.icon,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
  });

  /// Factory constructor để tạo object từ JSON
  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json['name'] ?? 'Unknown',
      temperature: (json['main']['temp'] as num).toDouble(),
      description: json['weather'][0]['description'] ?? '',
      icon: json['weather'][0]['icon'] ?? '01d',
      feelsLike: (json['main']['feels_like'] as num).toDouble(),
      humidity: json['main']['humidity'] ?? 0,
      windSpeed: (json['wind']['speed'] as num).toDouble(),
    );
  }

  /// Chuyển nhiệt độ từ Kelvin sang Celsius
  double get temperatureCelsius => temperature - 273.15;
  double get feelsLikeCelsius => feelsLike - 273.15;

  /// Lấy URL icon từ OpenWeatherMap
  String get iconUrl => 'https://openweathermap.org/img/wn/$icon@4x.png';
}
