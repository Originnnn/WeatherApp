# 🚀 Hướng dẫn chạy Weather App

## ✅ Cài đặt nhanh

```bash
# 1. Cài dependencies
flutter pub get

# 2. Chạy trên Chrome (khuyến nghị cho web)
flutter run -d chrome

# 3. Hoặc chạy trên Edge
flutter run -d edge

# 4. Hoặc chạy trên thiết bị Android/iOS
flutter run
```

## 📱 Ứng dụng hiện tại

✅ **Đang chạy tốt với dữ liệu mẫu (mock data)**

### Khi ứng dụng mở:
1. Browser sẽ yêu cầu quyền vị trí → **Chấp nhận**
2. Nếu API key chưa active → Hiển thị mock data (Hà Nội, 25°C)
3. Khi API key active → Hiển thị thời tiết thật của bạn

## 🔑 API Key Status

API Key đã được cấu hình: `13a4b8b6b5a6f4f24e62d57d3eac1`

**Lưu ý:** OpenWeatherMap cần 5-10 phút để kích hoạt API key mới.

## 🎯 Tính năng

- ✅ Lấy vị trí GPS tự động
- ✅ Hiển thị thời tiết real-time
- ✅ Pull-to-refresh
- ✅ Xử lý lỗi tự động
- ✅ UI đẹp với gradient
- ✅ Mock data fallback

## 🌐 Platform hỗ trợ

- ✅ Web (Chrome, Edge)
- ✅ Android
- ✅ iOS
- ✅ Windows
- ✅ macOS
- ✅ Linux

## 📝 Troubleshooting

### Lỗi build web?
```bash
flutter clean
flutter pub get
flutter run -d chrome
```

### Không lấy được vị trí?
- Đảm bảo đã cho phép quyền location trong browser
- Thử reload lại trang

### API không hoạt động?
- Đợi 5-10 phút để key được kích hoạt
- Ứng dụng tự động dùng mock data trong lúc đợi
