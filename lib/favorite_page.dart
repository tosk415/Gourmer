import 'package:flutter/material.dart';
import 'package:gourmer/constants.dart';
import 'package:gourmer/restaurant_card.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  List<Map<String, dynamic>> favoriteRestaurants = []; // お気に入りのレストランのデータを格納するリスト(json形式)

  @override
  void initState() {
    super.initState();
    _loadFavorite();
  }

  // SharedPreferences(端末内データ)からお気に入りレストランのデータを取得する
  Future<void> _loadFavorite() async {
    final prefs = await SharedPreferences.getInstance(); // SharedPreferencesのインスタンスを取得
    final keys = prefs.getKeys(); // 保存されている全てのキーを取得

    List<Map<String, dynamic>> tempList = []; // 一時的なリスト
    for (String key in keys) {
      final jsonString = prefs.getString('restaurant_$key'); // キーに対応するjsonデータを取得
      if (jsonString != null) {
        tempList.add(jsonDecode(jsonString)); // json文字列をデコードしてリストに追加
      }
    }

    setState(() {
      favoriteRestaurants = tempList; // お気に入りリストを更新
    });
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              alignment: Alignment.centerLeft,
              color: ColorStyle.white,
              padding: EdgeInsets.all(10),
              height: 45,
              width: double.infinity,
              child: const Text(
                  'お気に入り',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)
              ),
            ),

            // お気に入りのレストランを一覧表示
            Expanded(
                child: favoriteRestaurants.isEmpty
                    ? const Center(child: Text('お気に入りがありません')) // お気に入りのレストランがない場合の処理
                    : ListView.builder(
                        itemCount: favoriteRestaurants.length,
                        itemBuilder: (BuildContext context, int index) {
                          // 複数のお気に入りレストランから１つのレストラン情報を取得(順に)
                          var favoriteRestaurant = favoriteRestaurants[index];
                          // レストランカードを表示(restaurant_card.dartへ)
                          return RestaurantCard(restaurant: favoriteRestaurant);
                        }
                      )
            )
          ],
        ),
      ),
    );
  }
}
