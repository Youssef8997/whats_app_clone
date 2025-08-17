import 'package:flutter/material.dart';
import 'package:whats_app_clone/core/constant/constant.dart';
import 'package:whats_app_clone/core/helper/extensions/context_extensions.dart';

import '../../../../core/helper/manger/dimensions_manger.dart';
import '../../../../core/helper/manger/fonts_manger.dart';
import '../../../../core/helper/service/theme_service.dart';
import '../widgets/chat_widget.dart';
import '../widgets/theme_toggle_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "WhatsApp",
          style: FontsManger.largeFont(
            context,
          ).copyWith(color: context.green, fontSize: context.fontOverLarge),
        ),
        actions: [
          const ThemeToggleButton(),
          const SizedBox(width: 20),
          Icon(
            Icons.more_vert,
            color: context.baseColor,
            size: Dimensions.paddingSizeExtraLarge,
          ),
        ],
      ),
      body: SingleChildScrollView(

        child: Column(
          spacing: Dimensions.paddingSizeLarge,
          children: [
            Center(
              child: Container(
                height: context.height * .065,
                width: context.width * .9,
                padding: const EdgeInsetsDirectional.symmetric(
                  vertical: Dimensions.paddingSizeDefault,
                  horizontal: Dimensions.paddingSizeDefault,
                ),
                margin: const EdgeInsetsDirectional.symmetric(
                  vertical: Dimensions.paddingSizeDefault,
                  horizontal: Dimensions.paddingSizeDefault,
                ),
                decoration: BoxDecoration(
                  color: ThemeService.isDarkTheme? context.black:const Color(0xfff6f5f3),
                  borderRadius: BorderRadius.circular(
                    Dimensions.paddingSizeExtraLarge,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.search,
                      size: context.fontMaxLarge,
                      color: context.gray,
                    ),
                    const SizedBox(width: Dimensions.paddingSizeSmall),
                    Text(
                      "Ask Meta Ai or Search",
                      style: FontsManger.mediumFont(context).copyWith(
                        color: context.gray,
                        fontSize: context.fontExtraLarge,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, i) {
                return ChatWidget(
                  name: Constant.chatList[i].name,
                  countMessagesNotRead:
                      Constant.chatList[i].countMessagesNotRead,
                  lastMessage: Constant.chatList[i].lastMessage,
                  status: Constant.chatList[i].status,
                  timeLastMessage: Constant.chatList[i].timeLastMessage,
                  userPhoto: "",
                  index: i,
                );
              },
              separatorBuilder: (context, i) => const SizedBox(height: 15),
              itemCount: Constant.chatList.length,
            ),
          ],
        ),
      ),
    );
  }
}
