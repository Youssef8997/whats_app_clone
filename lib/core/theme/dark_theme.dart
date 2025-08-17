import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../constant/keys.dart';
import '../helper/manger/dimensions_manger.dart';
import '../helper/manger/fonts_manger.dart';

ThemeData darkTheme() => ThemeData(
  scaffoldBackgroundColor:const Color(0xff0b1014),

  useMaterial3: false,

  appBarTheme: const AppBarTheme(
    color: Colors.transparent,
    centerTitle: false,
    elevation: 0,
    actionsPadding:  EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault),

    systemOverlayStyle: SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.black,
        systemNavigationBarIconBrightness: Brightness.light,
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.light),

  ),
  elevatedButtonTheme: const ElevatedButtonThemeData(
      style: ButtonStyle(
          alignment: Alignment.center,
          backgroundColor:
          WidgetStatePropertyAll(Color(0xff35A85B)),
          textStyle: WidgetStatePropertyAll(TextStyle(
              color: Colors.white,
              fontWeight: WeightManger.semiBold,
              fontSize: 16,
              fontFamily: Keys.fontFamily)),
          foregroundColor: WidgetStatePropertyAll(Colors.white),
          fixedSize: WidgetStatePropertyAll(
            Size(351, 200),
          ),
          elevation: WidgetStatePropertyAll(0),
          shape: WidgetStatePropertyAll(StadiumBorder()),
          enableFeedback: true,
          // backgroundColor: const MaterialStatePropertyAll(ColorsManger.primaryColors),
          padding: WidgetStatePropertyAll(EdgeInsets.symmetric(
              vertical: 10, horizontal: 24)))),
  primaryColor: const Color(0xff1daa61),
  textTheme: const TextTheme(

      displaySmall: TextStyle(
          color: Color(0xfff2f6f9),
          fontWeight: WeightManger.regular,
          fontSize: 12,
          fontFamily: Keys.fontFamily),
      displayLarge: TextStyle(
        color: Color(0xff1a1b1d),
        fontSize: 16,
        fontWeight: WeightManger.bold,
        fontFamily: Keys.fontFamily,
      ),
      displayMedium: TextStyle(
          color: Color(0xff565a5d),
          fontSize: 14,
          fontFamily: Keys.fontFamily,
          fontWeight: WeightManger.medium),
      bodyLarge:TextStyle(
          color: Color(0xff1a1b1d),
          fontSize: 32,
          fontFamily: Keys.fontFamily,
          fontWeight: WeightManger.black),
      titleLarge: TextStyle(
        color: Color(0xff1a1b1d),
        fontSize: 12,
        fontFamily: Keys.fontFamily,
        fontWeight: WeightManger.semiBold,
      )),
  iconTheme: const IconThemeData(
      color: Color(0xff191a1e)
  ),
  progressIndicatorTheme:
  const ProgressIndicatorThemeData(color: Colors.black),
);