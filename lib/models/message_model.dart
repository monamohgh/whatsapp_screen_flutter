import 'package:flutter/material.dart';

class MessageModel{
  String? message;
  String? image;
   bool isSender;
MessageModel({ this.message,this.image, required this.isSender});
}