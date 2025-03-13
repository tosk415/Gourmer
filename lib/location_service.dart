import 'package:geolocator/geolocator.dart';

class LocationService {
  // 現在の位置情報を取得するメソッド
  static Future<Position> determinPosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    // 位置情報サービスが有効かチェック
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('位置情報サービスは無効です。');
    }

    // 位置情報のアクセス権限を確認
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      // 権限が拒否されている場合、ユーザーに許可をリクエスト
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('位置情報許可は拒否されます。');
      }
    }

    // 権限が永久に拒否されている場合、エラーを返す
    if (permission == LocationPermission.deniedForever) {
      return Future.error('位置情報許可は永久に拒否されます。');
    }

    // 位置情報を取得し返す
    return await Geolocator.getCurrentPosition();
  }
}