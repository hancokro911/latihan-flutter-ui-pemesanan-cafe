import 'package:flutter/material.dart';

class MenuItemModel {
  const MenuItemModel({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.description,
    required this.icon,
    required this.rating,
  });

  final int id;
  final String name;
  final int price;
  final String category;
  final String description;
  final IconData icon;
  final double rating;
}
