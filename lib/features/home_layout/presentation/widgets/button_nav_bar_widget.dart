import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:whats_app_clone/core/helper/extensions/context_extensions.dart';
import 'package:whats_app_clone/core/helper/extensions/cuibt_extensions.dart';
import 'package:whats_app_clone/core/helper/manger/fonts_manger.dart';
import 'package:whats_app_clone/features/home_layout/presentation/cuibt/home_layout_cubit.dart';

import '../../../../core/helper/manger/dimensions_manger.dart';

class ButtonNavBarWidget extends StatefulWidget {
  final String text;
  final String iconPath;
  final int index;

  const ButtonNavBarWidget(
      {super.key, required this.text, required this.iconPath, required this.index});

  @override
  State<ButtonNavBarWidget> createState() => _ButtonNavBarWidgetState();
}

class _ButtonNavBarWidgetState extends State<ButtonNavBarWidget> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeLayoutCubit, HomeLayoutState>(
      builder: (context, state) {
        return InkWell(
          onTap: (){
            if(widget.index<=1){
              context.homeLayoutCubit.toggleScreenIndex(widget.index);

            }
          },
          child: Column(
            children: [
              Container(
                width: 60,
                padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeExtraSmall),
                decoration: BoxDecoration(
                  color: isActive()?const Color(0xffd8fdd2):Colors.transparent,
                  borderRadius: BorderRadius.circular(30),

                ),
                child:SvgPicture.asset(widget.iconPath, color:isActive()?context.pColor:context.baseColor,),
              ),
              const SizedBox(height: Dimensions.paddingSizeSmall,),
              Text(widget.text,style: FontsManger.semiBoldFont(context).copyWith(color: isActive()?context.baseColor:context.gray,fontSize: context.fontDefault),)
            ],
          ),
        );
      },
    );
  }
  bool isActive(){
    return widget.index==context.homeLayoutCubit.screenIndex;
  }
}
