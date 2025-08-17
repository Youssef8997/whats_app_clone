import '../../../../core/helper/enums/message_status.dart';

class ChatModel{
  final String name;
  final String userPhoto;
  final String lastMessage;
  final String timeLastMessage;
  final MessageStatus status;
  final int countMessagesNotRead;

  const ChatModel({required this.name, required this.userPhoto, required this.lastMessage, required this.timeLastMessage, required this.status, required this.countMessagesNotRead});

}