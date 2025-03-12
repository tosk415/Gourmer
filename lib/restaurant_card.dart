import 'package:flutter/material.dart';
import 'package:gourmer/constants.dart';

class RestaurantCard extends StatelessWidget {
  final restaurant;

  const RestaurantCard({
    super.key,
    required this.restaurant
  });

  @override
  Widget build(BuildContext context) {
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
              children: <Widget>[
                Expanded(child: Image.network(restaurant["photo"]["mobile"]["l"])),
                const SizedBox(width: 5),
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
                      Expanded(child:Text(restaurant['access'])),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.bookmark_border)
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