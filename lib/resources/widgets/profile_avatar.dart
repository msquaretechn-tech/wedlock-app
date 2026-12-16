import 'package:flutter/material.dart';
import '../../resources/colors/app_color.dart';

class ProfileAvatar extends StatelessWidget {
  final String imageUrl;
  final bool isOnline;
  final double radious;

  const ProfileAvatar({super.key, required this.imageUrl, required this.isOnline , this.radious = 20});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Profile avatar
        CircleAvatar(
          radius: radious,
          backgroundImage: imageUrl.startsWith('http')
              ? NetworkImage(imageUrl) as ImageProvider
              : AssetImage(
                  imageUrl.isNotEmpty ? imageUrl : 'assets/images/avatar.jpg',
                ),
        ),
        // Online indicator
        Positioned(
          bottom: 2,
          right: 1,
          child: Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: isOnline ? AppColor.secondaryColor : Colors.grey,
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white,
                width: 2,
              ),
            ),
          ),
        ),
      ],
    );
  }
}