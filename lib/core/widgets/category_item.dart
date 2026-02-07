import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class CategoryItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool isSelected;

  const CategoryItem({
    super.key,
    required this.icon,
    required this.title,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50),
            side: BorderSide(color: isSelected ? AppColors.primary : AppColors.white,)
          ),
          color: isSelected ? AppColors.white : AppColors.lightGrey,
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Icon(
              icon,
              color: isSelected ? Colors.black: AppColors.black54, size: 28,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(title, style: TextStyle(fontSize: 12, color: isSelected ? AppColors.primary : Colors.black,)),
      ],
    );
  }
}
