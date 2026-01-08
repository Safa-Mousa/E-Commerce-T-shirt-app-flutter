import 'package:flutter/material.dart';

class CategoryItem extends StatelessWidget {
  final String title;
  final bool isSelected;
  const CategoryItem({super.key,required this.title, required this.isSelected, });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:  EdgeInsets.only(right: 10),
      padding:  EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ?  Color(0xFF3F72AF) : Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isSelected ? Color(0xFF3F72AF) :Color(0xff808080),
          width: 1,
        ),
      ),
      child: Text(
        title,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}