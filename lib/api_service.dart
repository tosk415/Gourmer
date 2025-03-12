import 'dart:convert' as convert;
import 'package:http/http.dart' as http;
import 'package:gourmer/constants.dart';

class ApiService {
  static Future<List<dynamic>> fetchRestaurants(double lat, double lng, int range) async {
    // 自宅周辺
    double lat = 34.7626560;
    double lng = 135.4215581;

    var url =
    Uri.https(
        'webservice.recruit.co.jp',
        'hotpepper/gourmet/v1/',
        {
          'key': apikey,
          'lat': lat.toString(),
          'lng': lng.toString(),
          'range': range.toString(),
          'format': 'json'
        }
    );

    var response = await http.get(url);
    if (response.statusCode == 200) {
      var jsonResponse = convert.jsonDecode(response.body) as Map<String, dynamic>;
      var restaurants = jsonResponse['results']?['shop'] ?? [];
      return restaurants;
    } else {
      var errorMessage = 'APIリクエストに失敗しました。ステータスコード: ${response.statusCode}';
      throw Exception(errorMessage);
    }
  }
}