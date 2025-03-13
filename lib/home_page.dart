import 'package:flutter/material.dart';
import 'package:gourmer/api_service.dart';
import 'package:gourmer/location_service.dart';
import 'package:gourmer/restaurant_card.dart';
import 'package:gourmer/constants.dart';
import 'package:geolocator/geolocator.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<dynamic> restaurants = []; // レストランのデータを格納するリスト
  int selectedRange = 3; // 検索範囲の初期値(3: 1km)

  @override
  void initState() {
    super.initState();
    fetchRestaurants(); // 初期化時にレストランデータを取得
  }

  // 現在地周辺のレストランのデータを取得する関数
  Future<void> fetchRestaurants() async {
    try {
      // 現在地を取得(location_service.dartから)
      Position position = await LocationService.determinPosition();
      print("取得した緯度経度: ${position.latitude}, ${position.longitude}");

      // APIを使ってレストランのデータを取得(api_service.dartから)
      var data = await ApiService.fetchRestaurants(
          position.latitude,
          position.longitude,
          selectedRange,
      );

      // レストランのデータをステートにセットし、UIを更新
      setState(() {
        restaurants = data;
      });
    } catch (e) {
      print('例外が発生しました: $e');
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: ColorStyle.white,
          title: const Text(
              'Gourmer',
              style: TextStyle(color: ColorStyle.gourmer, fontWeight: FontWeight.bold)
          ),
          actions: [
            // お気に入り画面への遷移ボタン
            IconButton(
              onPressed: () {
                Navigator.of(context).pushNamed('/favorite');
              },
              icon: Icon(Icons.bookmark),
            ),
            // 検索条件入力画面への遷移ボタン
            IconButton(
                onPressed: () async{
                  // 検索条件入力画面から新しい検索範囲を受け取る
                  final int? newRange = await Navigator.of(context).pushNamed('/setting') as int?;
                  if (newRange != null) {
                    setState(() {
                      selectedRange = newRange; // 検索範囲を更新
                    });
                    fetchRestaurants(); // レストランのデータを再取得
                  }
                },
                icon: const Icon(Icons.tune)
            )
          ],
          // appbarとbodyの境界線
          bottom: PreferredSize(
              preferredSize: Size.fromHeight(1),
              child: Container(
                height: 1,
                color: ColorStyle.border,
              )
          ),
        ),
        body: Container(
          color: ColorStyle.background,
          child: Column(
            children: [
              // 現在の検索範囲を表示
              Container(
                color: ColorStyle.white,
                height: 45,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                        '現在地周辺のお店',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)
                    ),
                    Text('検索範囲：半径${rangeList[selectedRange]}'),
                  ],
                ),
              ),
              // レストランのリストを表示
              Expanded(
                  child: restaurants.isEmpty
                      ? const Center(child: CircularProgressIndicator()) // データ取得中に表示
                      : ListView.builder(
                          itemCount: restaurants.length,
                          itemBuilder: (BuildContext context, int index) {
                            // 複数のレストラン情報から１つのレストラン情報を取得(順に)
                            var restaurant = restaurants[index];
                            // レストランカードを表示(restaurant_card.dartへ)
                            return RestaurantCard(restaurant: restaurant);
                          }
                        ),
              ),
            ],
          )
        )
    );
  }
}