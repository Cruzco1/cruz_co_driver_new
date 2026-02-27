// ignore_for_file: prefer_const_constructors, must_be_immutable

import 'package:flutter/material.dart';

class AppPaddings {
// Default Padding
  static const EdgeInsets defaultPadding = EdgeInsets.all(16);
  static const EdgeInsets defaultPadding10 = EdgeInsets.all(10);
  static const EdgeInsets defaultPadding8 = EdgeInsets.all(8);
  static const EdgeInsets defaultPadding4 = EdgeInsets.all(4);
  static const EdgeInsets defaultPadding20 = EdgeInsets.all(20);

// Only One Side
  static const EdgeInsets topOnly = EdgeInsets.only(top: 16);
  static const EdgeInsets bottomOnly = EdgeInsets.only(bottom: 16);
  static const EdgeInsets leftOnly = EdgeInsets.only(left: 16);
  static const EdgeInsets rightOnly = EdgeInsets.only(right: 16);

// Horizontal & Vertical
  static const EdgeInsets vertical = EdgeInsets.symmetric(vertical: 16);
  static const EdgeInsets horizontal = EdgeInsets.symmetric(horizontal: 16);
  static const EdgeInsets vertical8 = EdgeInsets.symmetric(vertical: 8);
  static const EdgeInsets horizontal8 = EdgeInsets.symmetric(horizontal: 8);
  static const EdgeInsets horizontal10 = EdgeInsets.symmetric(horizontal: 10);
  static const EdgeInsets horizontal12 = EdgeInsets.symmetric(horizontal: 12);
  static const EdgeInsets vertical4 = EdgeInsets.symmetric(vertical: 4);
  static const EdgeInsets horizontal4 = EdgeInsets.symmetric(horizontal: 4);

  static const EdgeInsets vertical20 = EdgeInsets.symmetric(vertical: 20);
  static const EdgeInsets horizontal20 = EdgeInsets.symmetric(horizontal: 20);

// Custom Combinations
  static const EdgeInsets topBottom10 = EdgeInsets.only(top: 10, bottom: 10);
  static const EdgeInsets leftRight20 = EdgeInsets.only(left: 20, right: 20);
  static const EdgeInsets topLeft = EdgeInsets.only(top: 16, left: 16);
  static const EdgeInsets topRight = EdgeInsets.only(top: 16, right: 16);
  static const EdgeInsets bottomLeft = EdgeInsets.only(bottom: 16, left: 16);
  static const EdgeInsets bottomRight = EdgeInsets.only(bottom: 16, right: 16);

// Zero Padding
  static const EdgeInsets noPadding = EdgeInsets.zero;

}
