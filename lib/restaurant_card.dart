import 'package:flutter/material.dart';
import 'package:gourmer/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class RestaurantCard extends StatefulWidget {
  final restaurant; // レストラン情報を受け取る変数

  const RestaurantCard({
    super.key,
    required this.restaurant,
  });

  @override
  State<RestaurantCard> createState() => _RestaurantCardState();
}

class _RestaurantCardState extends State<RestaurantCard> {
  bool isBookmark = false; // ブックマーク状態を管理

  @override
  void initState() {
    super.initState();
    _loadBookmarkState(); // 初期化時にブックマークの状態を取得
  }

  // SharedPreferences(端末内データ)からブックマークの状態を取得
  Future<void> _loadBookmarkState() async{
    final prefs = await SharedPreferences.getInstance(); // SharedPreferencesのインスタンスを取得
    setState(() {
      isBookmark = prefs.getBool(widget.restaurant['id']) ?? false; // idに対応するブックマーク状態を取得
    });
  }

  // ブックマーク状態を切り替える関数
  Future<void> _toggleBookmark() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      isBookmark = !isBookmark;
      if (isBookmark) {
        // ブックマーク状態をONにし、お気に入りリストに情報を追加
        prefs.setBool(widget.restaurant['id'], true);
        prefs.setString('restaurant_${widget.restaurant['id']}', jsonEncode(widget.restaurant));
      } else {
        // ブックマーク状態をOFFにし、お気に入りリストからも削除
        prefs.remove(widget.restaurant['id']);
        prefs.remove('restaurant_${widget.restaurant['id']}');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final restaurant = widget.restaurant;

    return GestureDetector(
      // 選択したレストラン情報を詳細画面へ渡す
      onTap: () {
        Navigator.of(context).pushNamed('/detail', arguments: restaurant);
      },
      child: Card(
          color: ColorStyle.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          margin: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  // 店舗画像を表示(サムネイル画像)
                  Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.only(topLeft: Radius.circular(10)),
                        child: Image.network(
                          restaurant["photo"]["mobile"]["l"],
                          height: 180,
                          width: double.infinity,
                          fit: BoxFit.cover, // アスペクト比を保ったまま拡大
                        ),
                      )
                  ),
                  const SizedBox(width: 10),
                  // 店舗名を表示(店舗名称)
                  Expanded(
                      child: Text(
                          restaurant['name'],
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)
                      )
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(Icons.directions),
                        Expanded(child:Text(restaurant['mobile_access'])), // 携帯用交通アクセスを表示
                        // ブックマーク
                        IconButton(
                            onPressed: _toggleBookmark,
                            icon: Icon(
                                isBookmark ? Icons.bookmark : Icons.bookmark_border, // ON: 塗りつぶし, OFF: 枠線
                                color: isBookmark ? ColorStyle.bookmark : ColorStyle.black, // ON: 黄色, OFF: (なし)
                            )
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        // レストランのジャンルを表示
                        Icon(Icons.sell),
                        Text(restaurant['genre']['name']),
                        const SizedBox(width: 5),
                        // レストランのディナー予算を表示
                        Icon(Icons.dark_mode),
                        Text(restaurant['budget']['name']),
                      ],
                    )
                  ],
                ),
              )
            ],
          )
      ),
    );
  }
}