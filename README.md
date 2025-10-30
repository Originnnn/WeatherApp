# Weather App 🌤️

Ứng dụng thời tiết hiển thị thông tin thời tiết hiện tại dựa trên vị trí GPS của người dùng.

## ✨ Tính năng

- 📍 Tự động lấy vị trí người dùng bằng GPS
- 🌡️ Hiển thị nhiệt độ hiện tại và cảm giác như
- 💧 Hiển thị độ ẩm không khí
- 🌬️ Hiển thị tốc độ gió
- 🎨 UI đẹp mắt với gradient và animations
- 🔄 Làm mới dữ liệu bằng Pull-to-refresh
- ⚠️ Xử lý lỗi khi không có mạng hoặc không lấy được vị trí

## 🛠️ Công nghệ sử dụng

- **Flutter**: Framework chính
- **Geolocator**: Lấy vị trí GPS
- **HTTP**: Gọi REST API
- **OpenWeatherMap API**: Nguồn dữ liệu thời tiết

## 📦 Cài đặt

### 1. Clone project

```bash
git clone <repository-url>
cd WeatherApp
```

### 2. Cài đặt dependencies

```bash
flutter pub get
```

### 3. Cấu hình API Key

Mở file `lib/services/weather_service.dart` và thay thế `YOUR_API_KEY_HERE` bằng API key của bạn từ [OpenWeatherMap](https://openweathermap.org/api):

```dart
static const String _apiKey = 'your_actual_api_key_here';
```

**Lưu ý:** Nếu không có API key, ứng dụng sẽ tự động sử dụng mock data để demo.

### 4. Chạy ứng dụng

```bash
flutter run
```

## 📱 Cấu trúc project

```
lib/
├── main.dart                    # Entry point của ứng dụng
├── models/
│   └── weather_model.dart      # Data model cho thông tin thời tiết
├── services/
│   ├── location_service.dart   # Service xử lý GPS
│   └── weather_service.dart    # Service gọi API thời tiết
└── screens/
    └── weather_screen.dart     # Màn hình chính hiển thị thời tiết
```

## 🔑 Lấy API Key miễn phí

1. Truy cập [OpenWeatherMap](https://openweathermap.org/)
2. Đăng ký tài khoản miễn phí
3. Vào phần **API Keys** trong dashboard
4. Copy API key và paste vào file `weather_service.dart`

## 📝 Permissions

### Android
Permissions đã được cấu hình trong `android/app/src/main/AndroidManifest.xml`:
- `INTERNET`: Truy cập mạng
- `ACCESS_FINE_LOCATION`: Lấy vị trí chính xác
- `ACCESS_COARSE_LOCATION`: Lấy vị trí gần đúng

### iOS (nếu cần)
Thêm vào `ios/Runner/Info.plist`:
```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>Ứng dụng cần truy cập vị trí để hiển thị thông tin thời tiết của bạn</string>
```

## 🎯 Cách sử dụng

1. Mở ứng dụng
2. Cho phép quyền truy cập vị trí khi được yêu cầu
3. Ứng dụng sẽ tự động lấy và hiển thị thông tin thời tiết
4. Kéo xuống để làm mới dữ liệu
5. Nhấn nút "Làm mới" để cập nhật thông tin

## 🐛 Xử lý lỗi

Ứng dụng xử lý các trường hợp lỗi:
- Không có kết nối mạng
- GPS bị tắt
- Từ chối quyền truy cập vị trí
- API key không hợp lệ (tự động chuyển sang mock data)
- Lỗi server

## 📸 Screenshots

*(Thêm screenshots của ứng dụng ở đây)*

## 🤝 Đóng góp

Mọi đóng góp đều được chào đón! Hãy tạo issue hoặc pull request.

## 📄 License

MIT License

## 👨‍💻 Tác giả

Được tạo bởi GitHub Copilot
