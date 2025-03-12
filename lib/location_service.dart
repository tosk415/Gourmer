import 'package:geolocator/geolocator.dart';

class LocationService {
  static Future<Position> determinPosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('位置情報サービスは無効です。');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('位置情報許可は拒否されます。');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error('位置情報許可は永久に拒否されます。');
    }

    return await Geolocator.getCurrentPosition();
  }
}