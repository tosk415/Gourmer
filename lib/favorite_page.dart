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
  List<Map<String, dynamic>> favoriteRestaurants = [];

  @override
  void initState() {
    super.initState();
    _loadFavorite();
  }

  Future<void> _loadFavorite() async {
    final prefs = await SharedPreferences.getInstance();
    final keys = prefs.getKeys();

    List<Map<String, dynamic>> tempList = [];
    for (String key in keys) {
      final jsonString = prefs.getString('restaurant_$key');
      if (jsonString != null) {
        tempList.add(jsonDecode(jsonString));
      }
    }

    setState(() {
      favoriteRestaurants = tempList;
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
              child: const Text('お気に入り', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            Expanded(
                child: favoriteRestaurants.isEmpty
                    ? const Center(child: Text('お気に入りがありません'))
                    : ListView.builder(
                        itemCount: favoriteRestaurants.length,
                        itemBuilder: (BuildContext context, int index) {
                          var favoriteRestaurant = favoriteRestaurants[index];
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
