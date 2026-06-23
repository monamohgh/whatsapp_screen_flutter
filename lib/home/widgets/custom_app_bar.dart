import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return  AppBar(
      iconTheme: IconThemeData(color: AppColors.primaryWhite),
      backgroundColor:AppColors.primaryGreen,
      leading: Icon(Icons.arrow_back_ios),
      title: Row(
        spacing: 10,
        children: [
          Image(image: AssetImage('assets/images/profile.png'), height: 50),
          Text(
            'John Safwat',
            style: TextStyle(
              color: AppColors.primaryWhite,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      actions: [
        Icon(Icons.phone_outlined),
        SizedBox(width: 8),
        Icon(Icons.videocam_outlined),
        SizedBox(width: 8),
        Icon(Icons.more_vert),
      ],
    );

  }
  // هاد السطر إجباري لما نستخدم PreferredSizeWidget عشان نحدد حجم الـ AppBar بالـ Toolbar الطبيعي
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
