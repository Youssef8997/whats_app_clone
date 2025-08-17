import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:whats_app_clone/core/helper/extensions/cuibt_extensions.dart';

import 'package:whats_app_clone/features/home_layout/presentation/cuibt/home_layout_cubit.dart';

import '../../../../core/helper/manger/dimensions_manger.dart';
import '../../../../core/helper/manger/image_manger.dart';
import '../widgets/button_nav_bar_widget.dart';

class HomeLayout extends StatefulWidget {
  const HomeLayout({super.key});

  @override
  State<HomeLayout> createState() => _HomeLayoutState();
}

class _HomeLayoutState extends State<HomeLayout> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeLayoutCubit(),
      child: Scaffold(
        extendBody: false,
        body: BlocBuilder<HomeLayoutCubit, HomeLayoutState>(
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
              child:
                  context.homeLayoutCubit.screens[context
                      .homeLayoutCubit
                      .screenIndex],
            );
          },
        ),
        bottomNavigationBar: Container(
          padding: const EdgeInsetsDirectional.all(Dimensions.radiusDefault),
          decoration:  BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,

              border: const Border(top: BorderSide(width: 1,color: Colors.black12))
          ),
          height: 90,
          child:  const Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ButtonNavBarWidget(
                text: "Chats",
                index: 0,
                iconPath: Images.chat,
              ),
              ButtonNavBarWidget(
                text: "Update",
                index: 1,
                iconPath: Images.status,
              ),
              ButtonNavBarWidget(
                text: "Community",
                index: 2,
                iconPath: Images.community,
              ),
              ButtonNavBarWidget(
                text: "Call",
                index: 4,
                iconPath: Images.call,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
