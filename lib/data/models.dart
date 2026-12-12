import 'package:flutter/material.dart';

class Category {
  const Category(this.name, this.icon, this.color);
  final String name;
  final IconData icon;
  final Color color;
}

const kCategories = <Category>[
  Category('Sayuran', Icons.eco, Color(0xFF4CAF50)),
  Category('Buah-buahan', Icons.apple, Color(0xFFEF6C00)),
  Category('Beras & Palawija', Icons.grass, Color(0xFFB8860B)),
  Category('Perkebunan', Icons.park, Color(0xFF2E7D32)),
  Category('Rempah', Icons.spa, Color(0xFFD84315)),
  Category('Peternakan', Icons.pets, Color(0xFF8D6E63)),
  Category('Daging, Telur & Susu', Icons.egg, Color(0xFFF9A825)),
  Category('Perikanan', Icons.set_meal, Color(0xFF0288D1)),
  Category('Produk Olahan', Icons.inventory_2, Color(0xFF6D4C41)),
  Category('Bibit & Pupuk', Icons.agriculture, Color(0xFF558B2F)),
];

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.unit,
    required this.seller,
    required this.location,
    required this.categoryIndex,
    required this.rating,
    required this.sold,
    required this.distanceKm,
    this.isNew = false,
    this.isFeatured = false,
  });

  final String id;
  final String name;
  final int price; // Rupiah
  final String unit;
  final String seller;
  final String location;
  final int categoryIndex;
  final double rating;
  final int sold;
  final int distanceKm;
  final bool isNew;
  final bool isFeatured;

  Category get category => kCategories[categoryIndex];
}
