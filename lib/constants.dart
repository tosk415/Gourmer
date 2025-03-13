import 'package:flutter/material.dart';

// APIキー
const String apikey = "59290ee026dbc332";

// 色スタイル
class ColorStyle {
  static const Color gourmer = Color(0xFFD0111B); // 'Gourmer'のテーマカラー
  static const Color background = Color(0xFFF7F7F7); // bodyの背景色
  static const Color white = Color(0xFFFFFFFF);
  static const Color graylight = Color(0xFFD6D6D6);
  static const Color graymedium = Color(0xFFA1A1A1);
  static const Color black = Color(0xFF000000);
  static const Color border = Color(0xFFC7C7C7); // appbarとbodyの境界線
  static const Color bookmark = Color(0xFFFFC107); // ブックマーク時の色
}

// 検索範囲の選択肢(ドロップダウンメニュー用)
const Map<int, String> rangeList = {
  1: '300m', 2: '500m', 3: '1km', 4: '2km', 5: '3km'
};