import 'package:flutter/material.dart';
import 'package:gourmer/constants.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    // 選択されたレストラン情報を取得
    final restaurant = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorStyle.white,
        title: const Text(
            'Gourmer',
            style: TextStyle(color: ColorStyle.gourmer, fontWeight: FontWeight.bold)
        ),
      ),
      body: ListView(
        children: [
          Container(
            color: ColorStyle.background,
            child: Column(
              children: [
                // レストランの画像を表示
                Container(
                  height: 275,
                  width: double.infinity,
                  child: Image.network(
                    restaurant['photo']['pc']['l'],
                    fit: BoxFit.contain, // アスペクト比を保ったまま拡大
                  ),
                ),
                const SizedBox(height: 10),
                // レストランの店舗情報を表示
                Container(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        restaurant['name'],
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        '店舗情報',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      _RestaurantInfo('住所', restaurant['address']),
                      _Divider(),
                      // 携帯用交通アクセスを表示
                      _RestaurantInfo('アクセス', restaurant['mobile_access']),
                      _Divider(),
                      _RestaurantInfo('営業時間', restaurant['open']),
                      _Divider(),
                      _RestaurantInfo('定休日', restaurant['close']),
                      _Divider(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      )
    );
  }

  // レストランの各情報を表示するカスタムウィジェット
  Widget _RestaurantInfo(String title, String context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 70,
          child: Text(
              title,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(
            child: Text(
              context,
              style: TextStyle(fontSize: 13),
            )
        )
      ],
    );
  }

  // 情報の区切り線を表示するカスタムウィジェット
  Widget _Divider() {
    return const Divider(
      color: ColorStyle.graylight,
    );
  }
}