import 'package:whats_app_clone/core/helper/enums/message_status.dart';

class MessageModel{
  final String message;
  final String time;
  final MessageStatus status ;
  final bool isSender ;

  MessageModel({required this.message, required this.time, required this.status, required this.isSender});
}