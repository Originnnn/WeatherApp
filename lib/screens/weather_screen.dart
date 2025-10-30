import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../models/weather_model.dart';
import '../services/location_service.dart';
import '../services/weather_service.dart';

/// Màn hình chính hiển thị thông tin thời tiết
class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final LocationService _locationService = LocationService();
  final WeatherService _weatherService = WeatherService();
  bool _isUsingMockData = false;
  String _selectedCity = 'GPS'; // 'GPS', 'Da Nang', 'Hanoi', 'Ho Chi Minh'
  
  // Danh sách thành phố Việt Nam phổ biến
  final Map<String, String> _cities = {
    'GPS': 'Vị trí hiện tại',
    'Da Nang': 'Đà Nẵng',
    'Hanoi': 'Hà Nội',
    'Ho Chi Minh City': 'Hồ Chí Minh',
    'Hue': 'Huế',
    'Nha Trang': 'Nha Trang',
    'Vung Tau': 'Vũng Tàu',
    'Can Tho': 'Cần Thơ',
  };

  /// Lấy dữ liệu thời tiết
  Future<WeatherModel> _fetchWeather() async {
    _isUsingMockData = false;
    try {
      WeatherModel weather;
      
      if (_selectedCity == 'GPS') {
        // Lấy theo GPS
        debugPrint('🔍 Bắt đầu lấy vị trí GPS...');
        Position position = await _locationService.getCurrentPosition();
        
        debugPrint('📍 Vị trí nhận được:');
        debugPrint('   - Latitude: ${position.latitude}');
        debugPrint('   - Longitude: ${position.longitude}');
        debugPrint('   - Accuracy: ${position.accuracy} meters');

        debugPrint('🌤️ Đang gọi API thời tiết...');
        weather = await _weatherService.getWeatherByCoordinates(
          latitude: position.latitude,
          longitude: position.longitude,
        );
      } else {
        // Lấy theo tên thành phố
        debugPrint('🏙️ Lấy thời tiết cho: $_selectedCity');
        weather = await _weatherService.getWeatherByCity(_selectedCity);
      }
      
      debugPrint('✅ Thành công! Thành phố: ${weather.cityName}');
      debugPrint('   - Nhiệt độ: ${weather.temperatureCelsius.toStringAsFixed(1)}°C');
      debugPrint('   - Trạng thái: ${weather.description}');
      
      return weather;
    } catch (e) {
      debugPrint('❌ Lỗi: ${e.toString()}');
      
      // Nếu có lỗi, tự động chuyển sang mock data
      debugPrint('⚠️ Sử dụng dữ liệu mẫu do lỗi');
      _isUsingMockData = true;
      return await _weatherService.getMockWeather();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.blue.shade400,
              Colors.blue.shade800,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Dropdown chọn thành phố
              Container(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Icon(Icons.location_on, color: Colors.white, size: 24),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: DropdownButton<String>(
                          value: _selectedCity,
                          isExpanded: true,
                          dropdownColor: Colors.blue.shade700,
                          underline: const SizedBox(),
                          icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
                          style: const TextStyle(color: Colors.white, fontSize: 16),
                          items: _cities.entries.map((entry) {
                            return DropdownMenuItem<String>(
                              value: entry.key,
                              child: Text(entry.value),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            if (newValue != null) {
                              setState(() {
                                _selectedCity = newValue;
                              });
                            }
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Banner thông báo mock data
              if (_isUsingMockData)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  color: Colors.orange.shade700,
                  child: const Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.white, size: 20),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Đang hiển thị dữ liệu mẫu - Có lỗi khi lấy dữ liệu thật',
                          style: TextStyle(color: Colors.white, fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ),
              // Nội dung chính
              Expanded(
                child: FutureBuilder<WeatherModel>(
                  key: ValueKey(_selectedCity), // Rebuild khi đổi thành phố
                  future: _fetchWeather(),
                  builder: (context, snapshot) {
                    // Trạng thái loading
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return _buildLoadingState();
                    }

                    // Trạng thái lỗi
                    if (snapshot.hasError) {
                      return _buildErrorState(snapshot.error.toString());
                    }

                    // Trạng thái có dữ liệu
                    if (snapshot.hasData) {
                      return _buildWeatherContent(snapshot.data!);
                    }

                    // Trường hợp mặc định
                    return _buildLoadingState();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Widget hiển thị loading
  Widget _buildLoadingState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            color: Colors.white,
            strokeWidth: 3,
          ),
          SizedBox(height: 20),
          Text(
            'Đang lấy thông tin thời tiết...',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  /// Widget hiển thị lỗi
  Widget _buildErrorState(String error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              color: Colors.white,
              size: 80,
            ),
            const SizedBox(height: 20),
            Text(
              'Đã xảy ra lỗi',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              error,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                setState(() {});
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Thử lại'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 15,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Widget hiển thị nội dung thời tiết
  Widget _buildWeatherContent(WeatherModel weather) {
    return RefreshIndicator(
      onRefresh: () async {
        setState(() {});
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Container(
          height: MediaQuery.of(context).size.height,
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Tên thành phố
              Text(
                weather.cityName,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),

              // Ngày giờ hiện tại
              Text(
                _getCurrentDateTime(),
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 40),

              // Icon thời tiết
              Image.network(
                weather.iconUrl,
                width: 150,
                height: 150,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.wb_sunny,
                    size: 150,
                    color: Colors.white,
                  );
                },
              ),
              const SizedBox(height: 20),

              // Nhiệt độ
              Text(
                '${weather.temperatureCelsius.toStringAsFixed(1)}°C',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 70,
                  fontWeight: FontWeight.w300,
                ),
              ),
              const SizedBox(height: 10),

              // Mô tả thời tiết
              Text(
                weather.description.toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 50),

              // Thông tin chi tiết
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    _buildWeatherDetailRow(
                      icon: Icons.thermostat,
                      label: 'Cảm giác như',
                      value: '${weather.feelsLikeCelsius.toStringAsFixed(1)}°C',
                    ),
                    const Divider(color: Colors.white30, height: 30),
                    _buildWeatherDetailRow(
                      icon: Icons.water_drop,
                      label: 'Độ ẩm',
                      value: '${weather.humidity}%',
                    ),
                    const Divider(color: Colors.white30, height: 30),
                    _buildWeatherDetailRow(
                      icon: Icons.air,
                      label: 'Tốc độ gió',
                      value: '${weather.windSpeed.toStringAsFixed(1)} m/s',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // Nút refresh
              TextButton.icon(
                onPressed: () {
                  setState(() {});
                },
                icon: const Icon(Icons.refresh, color: Colors.white),
                label: const Text(
                  'Làm mới',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Widget hiển thị một hàng thông tin chi tiết
  Widget _buildWeatherDetailRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, color: Colors.white, size: 24),
            const SizedBox(width: 10),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
          ],
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  /// Lấy ngày giờ hiện tại dưới dạng chuỗi
  String _getCurrentDateTime() {
    final now = DateTime.now();
    final days = ['CN', 'T2', 'T3', 'T4', 'T5', 'T6', 'T7'];
    final months = [
      'Tháng 1',
      'Tháng 2',
      'Tháng 3',
      'Tháng 4',
      'Tháng 5',
      'Tháng 6',
      'Tháng 7',
      'Tháng 8',
      'Tháng 9',
      'Tháng 10',
      'Tháng 11',
      'Tháng 12'
    ];

    return '${days[now.weekday % 7]}, ${now.day} ${months[now.month - 1]} ${now.year}';
  }
}
