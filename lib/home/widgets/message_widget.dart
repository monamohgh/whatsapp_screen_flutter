import 'package:flutter/material.dart';
import 'package:whats_app_screen/models/message_model.dart';
import '../../core/constants/app_colors.dart';
class MessageWidget extends StatelessWidget {
   final MessageModel message;// بيستقبل أوبجكت الرسالة هنا
  const MessageWidget({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    //// 1. بنعرّف المتغيرات اللي قيمتها رح تتغير حسب المرسل
    Alignment alignment;
    Color bubbleColor;
    BorderRadius borderRadius;
    if(message.isSender==true){
    alignment=Alignment.centerRight;
    bubbleColor=AppColors.primaryGrey;
    borderRadius=BorderRadius.only(
      topLeft: Radius.circular(16),
      bottomLeft: Radius.circular(16),
      bottomRight: Radius.circular(16),
    );
  }else{
      alignment= Alignment.centerLeft;
      bubbleColor=AppColors.primaryGreen;
      borderRadius = const BorderRadius.only(
        bottomLeft: Radius.circular(16),
        bottomRight: Radius.circular(16),
        topRight: Radius.circular(16),
      );

  }
    return Align(
      alignment: alignment,
        child: ConstrainedBox( // 1. بنضيف هاد الـ Widget فوق الكنتينر
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.75, // 2. بنحدد الحد الأقصى للعرض (75% من الشاشة)
          ),
      child: Container(
        decoration: BoxDecoration(
          color: bubbleColor,
          borderRadius: borderRadius,
        ),
        child: Padding(
          padding: EdgeInsetsGeometry.all(12),
          child: message.image!=null
            ?Image.asset(message.image!)//if  message.image!=null (true) => show the image,  null اعرضي الصورة إذا الصورة مش
            :Text(message.message??'',style: TextStyle(color: AppColors.primaryWhite,fontSize: 16),),//وإلا اعرضي النص
      )
      ),
    ),
    );
  }
}
