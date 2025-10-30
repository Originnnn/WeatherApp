# 🔑 Hướng dẫn cài đặt OpenWeatherMap API Key

## ⚠️ Vấn đề hiện tại

Nếu bạn thấy thông báo **"Đang hiển thị dữ liệu mẫu - API key chưa kích hoạt"**, có nghĩa là:

1. ✅ API key đã được thêm vào code
2. ⏳ Nhưng API key chưa được kích hoạt bởi OpenWeatherMap
3. 🔄 Ứng dụng tự động chuyển sang mock data để bạn vẫn test được

## 📝 API Key hiện tại của bạn

```
13a4b8b6b5a6f4f24e62d57d3eac1
```

## ⏰ Thời gian kích hoạt

OpenWeatherMap thường mất **5-10 phút** để kích hoạt API key mới sau khi đăng ký.

### Kiểm tra trạng thái API Key:

1. Đăng nhập vào: https://home.openweathermap.org/api_keys
2. Kiểm tra xem key có status **"Active"** chưa
3. Nếu chưa active, đợi thêm vài phút

## 🧪 Test API Key thủ công

Mở trình duyệt và thử URL này (thay YOUR_LAT và YOUR_LON bằng tọa độ thực):

```
https://api.openweathermap.org/data/2.5/weather?lat=21.0285&lon=105.8542&appid=13a4b8b6b5a6f4f24e62d57d3eac1&lang=vi
```

### Kết quả mong đợi:

- ✅ **Thành công**: Bạn sẽ thấy JSON với dữ liệu thời tiết
- ❌ **Lỗi 401**: API key chưa được kích hoạt, đợi thêm
- ❌ **Lỗi 429**: Quá nhiều request, thử lại sau

## 🔄 Sau khi API key được kích hoạt

1. Không cần thay đổi gì trong code
2. Nhấn nút **"Làm mới"** trong ứng dụng
3. Hoặc reload lại app (Hot Reload: `r` trong terminal)
4. Banner cảnh báo sẽ biến mất và hiển thị dữ liệu thật

## 🆓 Giới hạn miễn phí

OpenWeatherMap Free Plan:
- 60 calls/minute
- 1,000,000 calls/month
- Đủ cho development và testing

## 🔐 Bảo mật API Key

⚠️ **Quan trọng**: Không push API key lên GitHub public repository!

Nếu dự án công khai, nên:
1. Tạo file `.env` để lưu API key
2. Thêm `.env` vào `.gitignore`
3. Dùng package `flutter_dotenv` để load API key

## 💡 Tips

- Mock data đủ tốt để test UI và flow
- API key thật cần thiết khi test với vị trí thực
- Có thể switch giữa mock và real data bằng cách comment/uncomment code

## 🆘 Cần trợ giúp?

Nếu sau 15-20 phút mà vẫn không hoạt động:
1. Kiểm tra email xác nhận từ OpenWeatherMap
2. Tạo API key mới trong dashboard
3. Thay API key mới vào file `weather_service.dart`
4. Hot restart app: `R` trong terminal

---

**Hiện tại**: Ứng dụng đang chạy tốt với mock data! 🎉
