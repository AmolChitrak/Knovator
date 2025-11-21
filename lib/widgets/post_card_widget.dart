import 'package:flutter/material.dart';
import '../model/post.dart';
import '../utils/appcolors.dart';

Widget postCardWidget({
  required Post post,
  required bool isRead,
  required VoidCallback onTap,
}) {
  return Builder(
    builder: (context) {
      final height = MediaQuery.of(context).size.height;
      final width = MediaQuery.of(context).size.width;

      return GestureDetector(
        onTap: onTap,
        child: Container(
          margin: EdgeInsets.only(bottom: height * 0.015),
          decoration: BoxDecoration(
            color: isRead ? AppColors.cardRead : AppColors.cardUnread,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowColor,
                blurRadius: height * 0.01,
                offset: Offset(0, height * 0.005),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.all(width * 0.04),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  post.title,
                  style: TextStyle(
                    fontSize: width * 0.045,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: height * 0.015),
                Row(
                  children: [
                    Icon(Icons.person,
                        size: width * 0.045, color: AppColors.iconColor),
                    SizedBox(width: width * 0.02),
                    Text(
                      "User: ${post.userId}",
                      style: TextStyle(fontSize: width * 0.04),
                    ),
                    SizedBox(width: width * 0.05),
                    Icon(Icons.label,
                        size: width * 0.045, color: AppColors.iconColor),
                    SizedBox(width: width * 0.02),
                    Text(
                      "ID: ${post.id}",
                      style: TextStyle(fontSize: width * 0.04),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
