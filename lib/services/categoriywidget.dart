import 'package:flutter/material.dart';

class Category{
  final IconData icon;
  final String title;
  final String subtitle;
  const Category(this.icon,this.title,this.subtitle);
}

const List<Category> demoCategories = [
  Category(Icons.local_police,'Police and FIR', 'Offences, procedures, penalties'),
  Category(Icons.home_work, 'Property law ', 'Ownership, transfer, disputes'),
  Category(Icons.security, 'Cyber Crime', 'Contracts, compliance, Penalties'),
  Category(Icons.favorite_border, 'Family law', 'Marriage, custody, inheritance'),
  Category(Icons.balance,'Fundamental Rights', 'Offences, procedures, penalties'),
  Category(Icons.flag_outlined, 'Fundamental duties', 'Ownership, transfer, disputes'),
  Category(Icons.shopping_bag_outlined, 'Consumer Act', 'Contracts, compliance, Penalties'),
  Category(Icons.visibility, 'Right to information', 'Marriage, custody, inheritance'),
  Category(Icons.directions_car_filled_outlined,'Traffic Rules', 'Offences, procedures, penalties'),
  Category(Icons.woman_2_outlined, 'Women and child law', 'Ownership, transfer, disputes'),
  Category(Icons.work_outlined, 'Workspace and labour law', 'Contracts, compliance, Penalties'),

  // add more if you want
];