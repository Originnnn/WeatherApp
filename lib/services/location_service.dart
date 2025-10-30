import 'dart:async';
import 'package:geolocator/geolocator.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

/// Service để xử lý việc lấy vị trí GPS
class LocationService {
  /// Kiểm tra và yêu cầu quyền truy cập vị trí
  Future<bool> handleLocationPermission() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Trên web, không cần kiểm tra service enabled
    if (!kIsWeb) {
      // Kiểm tra xem dịch vụ location có được bật không
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw Exception('Dịch vụ định vị bị tắt. Vui lòng bật GPS.');
      }
    }

    // Kiểm tra quyền truy cập location
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Quyền truy cập vị trí bị từ chối.');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception(
          'Quyền truy cập vị trí bị từ chối vĩnh viễn. Vui lòng bật trong cài đặt.');
    }

    return true;
  }

  /// Lấy vị trí hiện tại của người dùng
  Future<Position> getCurrentPosition() async {
    try {
      // Kiểm tra quyền trước
      await handleLocationPermission();

      // Lấy vị trí hiện tại với timeout
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 10),
      ).timeout(
        const Duration(seconds: 15),
        onTimeout: () {
          throw Exception('Timeout khi lấy vị trí');
        },
      );

      return position;
    } on TimeoutException {
      throw Exception('Không thể lấy vị trí: Timeout. Vui lòng thử lại.');
    } catch (e) {
      throw Exception('Không thể lấy vị trí: ${e.toString()}');
    }
  }
}
