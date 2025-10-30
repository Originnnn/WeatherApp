# 🌐 Hướng dẫn chạy Weather App trên Brave Browser

## Cách 1: Chạy Web Server và mở thủ công trong Brave

```bash
# Bước 1: Chạy web server
flutter run -d web-server

# Bước 2: Mở Brave và truy cập
# http://localhost:XXXX (port sẽ hiện trong terminal)
```

## Cách 2: Chạy trên Windows Desktop (Khuyến nghị!)

```bash
flutter run -d windows
```

✅ **Lợi ích của Windows Desktop:**
- Không cần browser
- Chạy nhanh hơn
- Không bị giới hạn web permissions
- GPS/Location hoạt động tốt hơn

## Cách 3: Build và chạy web

```bash
# Build web
flutter build web

# Sau đó dùng Brave mở file:
# WeatherApp\build\web\index.html
```

## Cách 4: Chạy Edge (đã hỗ trợ sẵn)

```bash
flutter run -d edge
```

---

**Hiện tại**: Ứng dụng đang build cho Windows Desktop! 🚀
