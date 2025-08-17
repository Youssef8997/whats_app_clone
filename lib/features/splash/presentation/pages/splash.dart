import 'dart:async';

import 'package:flutter/material.dart';
import 'package:whats_app_clone/core/helper/extensions/context_extensions.dart';
import 'package:whats_app_clone/core/helper/manger/fonts_manger.dart';
import 'package:whats_app_clone/features/home_layout/presentation/pages/home_layout.dart';

import '../../../../core/helper/manger/image_manger.dart';
import '../../../../core/helper/service/navigator.dart';
import '../../../../core/helper/service/theme_service.dart';
import '../../../../core/widget/svg_widget.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late Timer timer;
  @override
  void initState() {
    timer=Timer(const Duration(seconds: 1), (){
      AnimationNav.navigatorWid(page: const HomeLayout(), context: context,returnPage: false);
    });
    super.initState();
  }
  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.max,
      children: [
        const Expanded(child: SizedBox()),

        Center(child: SvgWidget(imagePath: Images.whatsApp,height: context.height*.12,color:ThemeService.isDarkTheme? null:context.pColor,)),
        const Expanded(child: SizedBox()),
        Text("From",style: FontsManger.mediumFont(context).copyWith(color: context.boldGray,fontSize: context.fontLarge),),
        SizedBox(height: context.height*.01,),
        Text("Youssef ahmed",style: FontsManger.mediumFont(context).copyWith(color: context.pColor,fontSize: context.fontOverLarge),),
        SizedBox(height: context.height*.1,),

      ],
      ),
    );
  }
}
