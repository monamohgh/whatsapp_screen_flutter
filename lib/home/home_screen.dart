import 'package:flutter/material.dart';
import 'package:whats_app_screen/core/constants/app_colors.dart';
import 'package:whats_app_screen/core/constants/app_images.dart';
import 'package:whats_app_screen/home/widgets/custom_app_bar.dart';
import 'package:whats_app_screen/home/widgets/input_field_widget.dart';
import 'package:whats_app_screen/home/widgets/message_widget.dart';
import 'package:whats_app_screen/models/message_model.dart';

/// AppBar
/// leading (left), title , actions(right)
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),
      body: Stack(
        children: [
          SizedBox.expand(
            child: Image.asset(AppImages.backgroundImage, fit: BoxFit.cover),
          ),
          Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 16, vertical: 16),
            child: Column(
              spacing: 20,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      spacing: 20,
                      children: [
                        MessageWidget(
                          message: MessageModel(
                            isSender: false,
                            message: 'Hello!',
                          ),
                        ),
                        MessageWidget(
                          message: MessageModel(
                            isSender: true,
                            message: 'Hello!',
                          ),
                        ),
                        MessageWidget(
                          message: MessageModel(
                            isSender: false,
                            message:
                                'Hey! Have you ever thought about how random moments can sometimes turn into the best memories? It’s like the universe loves to surprise us when we least expect it!',
                          ),
                        ),
                        MessageWidget(
                          message: MessageModel(
                            isSender: false,
                            image: AppImages.routeImage,
                          ),
                        ),
                        MessageWidget(
                          message: MessageModel(
                            isSender: true,
                            message: 'what a Great Content Tap learn Flutter',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                InputFieldWidget(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Align(
//   alignment: Alignment.centerLeft,
//   child: Container(
//     // width: 80,
//     // height: 50,
//     decoration: BoxDecoration(
//       color: AppColors.primaryGreen,                          borderRadius: BorderRadius.only(
//         bottomLeft: Radius.circular(16),
//         bottomRight: Radius.circular(16),
//         topRight: Radius.circular(16),
//       ),
//     ),
//
//     child: Padding(
//       padding: EdgeInsetsGeometry.all(12),
//       child: Text(
//         'Hello!',
//         style: TextStyle(color: AppColors.primaryWhite,fontSize: 16),
//       ),
//     ),
//
//   ),
// ),
// ,Align(
//   alignment: Alignment.centerRight,
//   child: Container(
//     // width: 80,
//     // height: 50,
//     decoration: BoxDecoration(
//       color: AppColors.primaryGrey,
//       borderRadius: BorderRadius.only(
//         bottomLeft: Radius.circular(16),
//         bottomRight: Radius.circular(16),
//         topLeft: Radius.circular(16),
//       ),
//     ),
//
//     child: Padding(
//       padding: EdgeInsetsGeometry.all(12),
//       child: Text(
//         'Hello!',
//         style: TextStyle(color: AppColors.primaryWhite,fontSize: 16),
//       ),
//     ),
//
//   ),
// ),
// Align(
//   alignment: Alignment.centerLeft,
//   child: Container(
//     // width: 250,
//     // height: 130,
//     decoration: BoxDecoration(
//       color: AppColors.primaryGreen,
//       borderRadius: BorderRadius.only(
//         bottomLeft: Radius.circular(16),
//         bottomRight: Radius.circular(16),
//         topRight: Radius.circular(16),
//       ),
//     ),
//     child: Padding(
//       padding: EdgeInsetsGeometry.all(12),
//       child: Text(
//         'Hey! Have you ever thought about how random moments can sometimes turn into the best memories? It’s like the universe loves to surprise us when we least expect it!',
//         style: TextStyle(color: AppColors.primaryWhite,fontSize: 16),
//       ),
//     ),
//   ),
// ),
// Align(
//   alignment: Alignment.centerLeft,
//   child: Container(
//     // width: 250,
//     // height: 130,
//     decoration: BoxDecoration(
//       color: AppColors.primaryGreen,
//       borderRadius: BorderRadius.only(
//         bottomLeft: Radius.circular(16),
//         bottomRight: Radius.circular(16),
//         topRight: Radius.circular(16),
//       ),
//     ),
//     child: Padding(
//         padding: EdgeInsetsGeometry.all(12),
//         child:Image(image: AssetImage('assets/images/route.png'),height: 250,)
//     ),
//   ),
// ),
// Align(
//   alignment: Alignment.centerRight,
//   child: Container(
//     // width: 200,
//     // height: 60,
//     decoration: BoxDecoration(
//       color: AppColors.primaryGrey,
//       borderRadius: BorderRadius.only(
//         bottomLeft: Radius.circular(16),
//         bottomRight: Radius.circular(16),
//         topLeft: Radius.circular(16),
//       ),
//     ),
//     child: Padding(
//       padding: EdgeInsetsGeometry.all(12),
//       child: Text(
//         'what a Great Content Tap learn Flutter ',
//         style: TextStyle(color: AppColors.primaryWhite,fontSize: 16),
//       ),
//     ),
//   ),
// ),
