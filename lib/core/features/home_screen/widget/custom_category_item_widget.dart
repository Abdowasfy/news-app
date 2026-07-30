import 'package:flutter/material.dart';
import 'package:news_app/core/styles/app_test_styles.dart';

class CustomCategoryItemWidget extends StatelessWidget {
  final String title;
  final Function() onTap;
  const CustomCategoryItemWidget({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        alignment: Alignment.center,
        margin: EdgeInsets.only(right: 15),
        decoration: BoxDecoration(
          border: Border.all(color: Color(0XFFE9EEFA), width: 1),
          borderRadius: BorderRadius.circular(53),
          color: Colors.transparent,
        ),
        child: Text(title, style: AppTextStyles.black14SemiBold),
      ),
    );
  }
}
