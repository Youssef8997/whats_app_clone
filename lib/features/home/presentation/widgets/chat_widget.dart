import 'package:flutter/material.dart';
import 'package:whats_app_clone/core/helper/extensions/context_extensions.dart';
import 'package:whats_app_clone/core/helper/manger/fonts_manger.dart';
import 'package:whats_app_clone/features/home/domain/model/chat_model.dart';

import '../../../../core/helper/enums/message_status.dart';
import '../../../../core/helper/service/navigator.dart';
import '../../../conversion/domain/model/message_model.dart';
import '../../../conversion/persentation/screen/conversion_screen.dart';

class ChatWidget extends StatefulWidget {
  final String name;
  final String userPhoto;
  final String lastMessage;
  final String timeLastMessage;
  final MessageStatus status;
  final int countMessagesNotRead;
  final int index;

  const ChatWidget({
    super.key,
    required this.name,
    required this.userPhoto,
    required this.lastMessage,
    required this.timeLastMessage,
    required this.status,
    required this.countMessagesNotRead,
    required this.index,
  });

  @override
  State<ChatWidget> createState() => _ChatWidgetState();
}

class _ChatWidgetState extends State<ChatWidget> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        AnimationNav.navigatorWid(
          page: ConversionScreen(
            chat: ChatModel(
              name: widget.name,
              userPhoto: widget.userPhoto,
              lastMessage: widget.lastMessage,
              timeLastMessage: widget.timeLastMessage,
              status: widget.status,
              countMessagesNotRead: widget.countMessagesNotRead,
            ),
            messages: [
              MessageModel(
              message: "Hi,how are you ?",
              isSender: true,
              status: MessageStatus.read,
              time: "10:00 pm"
            ),
              MessageModel(
              message: "Im good,wbu",
              isSender: false,
              status: MessageStatus.delivered,
              time: "10:04 pm"
            ),
            ],
          ),
          context: context,
          returnPage: true,
        );
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          const CircleAvatar(
            radius: 35,
            backgroundColor: Color(0xffe7e0ff),
            child: Icon(Icons.group, color: Color(0xff5e46dd)),
          ),
          Flexible(
            child: Column(
              spacing: 15,

              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.name,
                      style: FontsManger.mediumFont(context).copyWith(
                        color: context.black,
                        fontSize: context.fontLarge,
                      ),
                    ),
                    Text(
                      widget.timeLastMessage,
                      style: FontsManger.mediumFont(context).copyWith(
                        color:
                            widget.countMessagesNotRead > 0
                                ? context.pColor
                                : context.gray,
                        fontSize: context.fontDefault,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text.rich(
                      TextSpan(
                        children: [
                          WidgetSpan(child: getIcon(widget.status)),
                          const WidgetSpan(child: SizedBox(width: 10)),

                          TextSpan(text: widget.lastMessage),
                        ],
                      ),
                      style: FontsManger.mediumFont(context).copyWith(
                        color: context.gray,
                        fontSize: context.fontLarge,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (widget.countMessagesNotRead > 0)
                      Container(
                        padding: const EdgeInsetsDirectional.all(8),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: context.pColor,
                        ),
                        child: Center(
                          child: Text(
                            widget.countMessagesNotRead.toString(),
                            style: FontsManger.largeFont(context).copyWith(
                              color: context.inverterColor,
                              fontSize: context.fontLarge,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Icon getIcon(MessageStatus status) {
    switch (status) {
      case MessageStatus.notSent:
        return const Icon(Icons.access_time, color: Color(0xff8c8d8f));
      case MessageStatus.sent:
        return const Icon(Icons.done, color: Color(0xff8c8d8f));

      case MessageStatus.delivered:
        return const Icon(Icons.done_all, color: Color(0xff8c8d8f));
      case MessageStatus.read:
        return Icon(Icons.done_all, color: context.pColor);
    }
  }
}
