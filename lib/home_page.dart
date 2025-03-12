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
  List<dynamic> restaurants = [];
  int selectedRange = 3;

  @override
  void initState() {
    super.initState();
    fetchRestaurants();
  }

  Future<void> fetchRestaurants() async {
    try {
      Position position = await LocationService.determinPosition();
      print("取得した緯度経度: ${position.latitude}, ${position.longitude}");

      var data = await ApiService.fetchRestaurants(
          position.latitude,
          position.longitude,
          selectedRange,
      );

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
          actions: <Widget>[
            IconButton(
              onPressed: () {
                Navigator.of(context).pushNamed('/favorite');
              },
              icon: Icon(Icons.bookmark),
            ),
            IconButton(
                onPressed: () async{
                  final int? newRange = await Navigator.of(context).pushNamed('/setting') as int?;
                  if (newRange != null) {
                    setState(() {
                      selectedRange = newRange;
                    });
                    fetchRestaurants();
                  }
                },
                icon: const Icon(Icons.tune)
            )
          ],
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
              Expanded(
                  child: restaurants.isEmpty
                      ? const Center(child: CircularProgressIndicator())
                      : ListView.builder(
                          itemCount: restaurants.length,
                          itemBuilder: (BuildContext context, int index) {
                            var restaurant = restaurants[index];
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