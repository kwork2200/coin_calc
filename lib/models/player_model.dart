import 'package:flutter/material.dart';

class PlayerModel {
  final String name;
  final String flag;
  final List<Color> imageGradient;
  final String imageUrl;

  final String role;
  final int rating;
  final int heightCm;
  final int weightKg;
  final int age;
  final String foot;

  const PlayerModel({
    required this.name,
    required this.flag,
    required this.imageGradient,
    required this.imageUrl,
    this.role = '',
    this.rating = 0,
    this.heightCm = 0,
    this.weightKg = 0,
    this.age = 0,
    this.foot = '',
  });
}
