import 'package:flutter/material.dart';
import 'package:gourmer/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class RestaurantCard extends StatefulWidget {
  final restaurant;

  const RestaurantCard({
    super.key,
    required this.restaurant,
  });

  @override
  State<RestaurantCard> createState() => _RestaurantCardState();
}

class _RestaurantCardState extends State<RestaurantCard> {
  bool isBookmark = false;

  @override
  void initState() {
    super.initState();
    _loadBookmarkState();
  }

  Future<void> _loadBookmarkState() async{
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      isBookmark = prefs.getBool(widget.restaurant['id']) ?? false;
    });
  }

  Future<void> _toggleBookmark() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      isBookmark = !isBookmark;
      if (isBookmark) {
        prefs.setBool(widget.restaurant['id'], true);
        prefs.setString('restaurant_${widget.restaurant['id']}', jsonEncode(widget.restaurant));
      } else {
        prefs.remove(widget.restaurant['id']);
        prefs.remove('restaurant_${widget.restaurant['id']}');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final restaurant = widget.restaurant;

    return GestureDetector(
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
                  Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.only(topLeft: Radius.circular(10)),
                        child: Image.network(
                          restaurant["photo"]["mobile"]["l"],
                          height: 180,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      )
                  ),
                  const SizedBox(width: 10),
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
                        Expanded(child:Text(restaurant['mobile_access'])),
                        IconButton(
                            onPressed: _toggleBookmark,
                            icon: Icon(
                                isBookmark ? Icons.bookmark : Icons.bookmark_border,
                                color: isBookmark ? ColorStyle.bookmark : ColorStyle.black,
                            )
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(Icons.sell),
                        Text(restaurant['genre']['name']),
                        const SizedBox(width: 5),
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