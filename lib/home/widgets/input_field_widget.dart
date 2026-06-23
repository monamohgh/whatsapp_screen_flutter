import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

class InputFieldWidget extends StatelessWidget {
  const InputFieldWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(//to take space just for the text field
          child: TextField(
            decoration: InputDecoration(
                prefixIcon: Icon(Icons.camera_alt_outlined,color: AppColors.primaryWhite,),
                suffixIcon: Icon(Icons.send_rounded,color: AppColors.primaryWhite,),
                hintText: 'Type a Message...',
                hintStyle: TextStyle(color: AppColors.primaryWhite,fontSize: 12),
                enabledBorder:OutlineInputBorder(
                    borderRadius: BorderRadius.circular(50),
                    borderSide: BorderSide(color:AppColors.primaryGreen )
                ) ,
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(50),
                    borderSide: BorderSide(color:AppColors.primaryGreen )
                )
            ),
          ),
        ),
        ElevatedButton(onPressed: (){},
            style: ElevatedButton.styleFrom(backgroundColor:AppColors.primaryGreen,shape: CircleBorder()),
            child:Icon(Icons.mic_outlined,color: AppColors.primaryWhite,size: 30,) )
      ],
    );
  }
}
