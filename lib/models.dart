import 'package:flutter/material.dart';

class Cat {
  final String id, label;
  final IconData icon;
  final Color color;
  const Cat(this.id, this.label, this.icon, this.color);
}

const cats = <Cat>[
  Cat('tags', 'Asset tags and beacons', Icons.sell_rounded, Color(0xFF0369A1)),
  Cat('people', 'Personnel and safety', Icons.health_and_safety_rounded, Color(0xFFB91C1C)),
  Cat('nav', 'Navigation and location', Icons.explore_rounded, Color(0xFF047857)),
  Cat('sensors', 'Sensors', Icons.sensors_rounded, Color(0xFF7C3AED)),
  Cat('gateways', 'Gateways', Icons.router_rounded, Color(0xFFB45309)),
];

Cat catOf(String id) => cats.firstWhere((c) => c.id == id);

class Product {
  final String code, name, cat, tagline, overview, scenario;
  final IconData icon;
  final List<String> highlights, uses, badges;
  final Map<String, String> specs;
  const Product({
    required this.code,
    required this.name,
    required this.cat,
    required this.icon,
    required this.tagline,
    required this.overview,
    required this.scenario,
    this.highlights = const [],
    this.uses = const [],
    this.badges = const [],
    this.specs = const {},
  });

  /// assets/products/<code in lower case>.png
  String get image => 'assets/products/${code.toLowerCase()}.png';
}