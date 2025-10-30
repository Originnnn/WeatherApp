import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

/// Service để gọi API thời tiết
class WeatherService {
  // API Key từ OpenWeatherMap của bạn
  static const String _apiKey = '13da6bb86d54afd42e6405f275deac1c';
  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5';

  /// Lấy thông tin thời tiết theo tọa độ
  Future<WeatherModel> getWeatherByCoordinates({
    required double latitude,
    required double longitude,
  }) async {
    try {
      // Tạo URL với parameters
      final url = Uri.parse(
        '$_baseUrl/weather?lat=$latitude&lon=$longitude&appid=$_apiKey&lang=vi',
      );

      // Gọi API
      final response = await http.get(url);

      // Kiểm tra status code
      if (response.statusCode == 200) {
        // Parse JSON và tạo WeatherModel
        final data = json.decode(response.body);
        return WeatherModel.fromJson(data);
      } else if (response.statusCode == 401) {
        throw Exception('API Key không hợp lệ. Vui lòng kiểm tra lại.');
      } else {
        throw Exception('Không thể lấy dữ liệu thời tiết. Code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Lỗi kết nối: ${e.toString()}');
    }
  }

  /// Lấy thông tin thời tiết theo tên thành phố
  Future<WeatherModel> getWeatherByCity(String cityName) async {
    try {
      // Tạo URL với tên thành phố
      final url = Uri.parse(
        '$_baseUrl/weather?q=$cityName&appid=$_apiKey&lang=vi',
      );

      // Gọi API
      final response = await http.get(url);

      // Kiểm tra status code
      if (response.statusCode == 200) {
        // Parse JSON và tạo WeatherModel
        final data = json.decode(response.body);
        return WeatherModel.fromJson(data);
      } else if (response.statusCode == 404) {
        throw Exception('Không tìm thấy thành phố "$cityName".');
      } else if (response.statusCode == 401) {
        throw Exception('API Key không hợp lệ. Vui lòng kiểm tra lại.');
      } else {
        throw Exception('Không thể lấy dữ liệu thời tiết. Code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Lỗi kết nối: ${e.toString()}');
    }
  }

  /// Mock data để test khi không có API key thật
  /// Dùng hàm này để test ứng dụng mà không cần API key
  Future<WeatherModel> getMockWeather() async {
    // Giả lập delay khi gọi API
    await Future.delayed(const Duration(seconds: 2));

    // Trả về dữ liệu mẫu
    return WeatherModel(
      cityName: 'Hà Nội',
      temperature: 298.15, // ~25°C
      description: 'trời quang đãng',
      icon: '01d',
      feelsLike: 300.15, // ~27°C
      humidity: 65,
      windSpeed: 3.5,
    );
  }
}
