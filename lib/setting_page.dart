import 'package:flutter/material.dart';
import 'package:gourmer/constants.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  int selectedRange = 3;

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
              child: Text(
                  '検索条件',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                          '検索範囲',
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)
                      ),
                      const SizedBox(width: 10),
                      DropdownButton<int>(
                        value: selectedRange,
                        icon: const Icon(Icons.keyboard_arrow_down, color: ColorStyle.gourmer),
                        elevation: 16,
                        items: rangeList.keys.map<DropdownMenuItem<int>>((int key) {
                          return DropdownMenuItem<int>(value: key,child: Text(rangeList[key]!));
                        }).toList(),
                        onChanged: (int? value) {
                          setState(() {
                            selectedRange = value!;
                          });
                        },
                      )
                    ],
                  ),
                  ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop(selectedRange);
                      },
                      child: const Text('完了')
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
