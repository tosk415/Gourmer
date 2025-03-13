import 'dart:convert' as convert;
import 'package:http/http.dart' as http;
import 'package:gourmer/constants.dart';

class ApiService {
  // ホットペッパーグルメAPIを使用してレストラン情報を取得するメソッド
  static Future<List<dynamic>> fetchRestaurants(double lat, double lng, int range) async {
    // エミュレーター用
    // double lat = 34.7626560;
    // double lng = 135.4215581;

    // APIのエンドポイントURLを作成
    var url = Uri.https(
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

    // APIにgetリクエストを送信
    var response = await http.get(url);

    if (response.statusCode == 200) {
      // HTTPステータスコード200(成功)の場合、レスポンスをjsonとしてデコード
      var jsonResponse = convert.jsonDecode(response.body) as Map<String, dynamic>;
      var restaurants = jsonResponse['results']?['shop'] ?? []; // レストラン情報を取得(なければ空リスト)
      return restaurants;
    } else {
      // ステータスコードが200以外の場合、エラーメッセージを表示して例外を投げる
      var errorMessage = 'APIリクエストに失敗しました。ステータスコード: ${response.statusCode}';
      throw Exception(errorMessage);
    }
  }
}