import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:whats_app_clone/core/helper/extensions/context_extensions.dart';
import 'package:whats_app_clone/core/helper/manger/dimensions_manger.dart';
import 'package:whats_app_clone/core/helper/manger/fonts_manger.dart';
import 'package:whats_app_clone/core/helper/manger/image_manger.dart';
import 'package:whats_app_clone/features/home/domain/model/chat_model.dart';

import '../../../../core/widget/svg_widget.dart';
import '../../domain/model/message_model.dart';
import '../widget/message_widget.dart';

class ConversionScreen extends StatefulWidget {
  final List <MessageModel>messages;
  final ChatModel chat;
  const ConversionScreen({super.key, required this.messages, required this.chat});

  @override
  State<ConversionScreen> createState() => _ConversionScreenState();
}

class _ConversionScreenState extends State<ConversionScreen> {

  TextEditingController controller=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(

        title: Row(
          spacing: 5,
          children: [
            const  CircleAvatar(radius:25,backgroundColor: Color(0xffe7e0ff),child: Icon(Icons.group,color: Color(0xff5e46dd),),),

            Text(widget.chat.name,style: FontsManger.mediumFont(context).copyWith(color: context.baseColor,fontSize: context.fontDefault),),
          ],
        ),
leading:  BackButton(color: context.baseColor,),
        actions: [
          // SvgWidget(imagePath: Images.video,color: context.baseColor,fit: BoxFit.fill,height: 50,width: 20,)
           Icon(CupertinoIcons.video_camera,color: context.baseColor,size: 35,),
          const SizedBox(width: 10,),
           Icon(CupertinoIcons.phone,color: context.baseColor,size: 25,),
          const SizedBox(width: 10,),
          Icon(
            Icons.more_vert,
            color: context.baseColor,

          ),        ],
        leadingWidth: 25,
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(image: AssetImage(Images.backGround,),fit: BoxFit.fill)
        ),
child: Column(
  children: [
    Expanded(
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault,vertical: Dimensions.paddingSizeDefault),
        itemBuilder: (context,i){
          return  ChatMessageCard(isSentByMe: !widget.messages[i].isSender,message: widget.messages[i].message,time:widget.messages[i].time,);
        },
        separatorBuilder: (context,i){
          return const SizedBox(height: 10,);
        },
        itemCount: widget.messages.length,
      ),
    ),
    Row(
      children: [
        const SizedBox(width: 10,),
        Expanded(
          child: TextFormField(
            onChanged: (value){
              if(controller.text.isEmpty){
                setState(() {

                });
              }else{
                setState(() {

                });

              }
            },
controller: controller,
            decoration: InputDecoration(
              fillColor: context.inverterColor,
            filled: true,
              hintText: "  Type a message",
              hintStyle: FontsManger.mediumFont(context).copyWith(color: context.gray,fontSize: context.fontDefault),
              border: OutlineInputBorder(
                borderRadius:BorderRadius.circular( Dimensions.radiusLarge),
                borderSide: BorderSide(color: context.inverterColor,style: BorderStyle.none)

              ),
              prefixIcon:  const SizedBox(
                  height: 10,
                  width: 10,
                  child: SvgWidget(imagePath: Images.sticker,width: 10,height: 10,fit: BoxFit.fill,color: Colors.black,)),
              prefixIconConstraints: const BoxConstraints(
                maxHeight: 50,
                minWidth: 30,
                minHeight: 30
              ),
              focusedBorder: OutlineInputBorder(
                  borderRadius:BorderRadius.circular( Dimensions.radiusLarge),
                  borderSide: BorderSide(color: context.inverterColor,style: BorderStyle.none)

              ),
              enabledBorder: OutlineInputBorder(
                  borderRadius:BorderRadius.circular( Dimensions.radiusLarge),
                  borderSide: BorderSide(color: context.inverterColor,style: BorderStyle.none)

              ),
              disabledBorder: OutlineInputBorder(
                  borderRadius:BorderRadius.circular( Dimensions.radiusLarge),
                  borderSide: BorderSide(color: context.inverterColor,style: BorderStyle.none)

              ),
              focusedErrorBorder: OutlineInputBorder(
                  borderRadius:BorderRadius.circular( Dimensions.radiusLarge),
                  borderSide: BorderSide(color: context.inverterColor,style: BorderStyle.none)

              )
            ),
          ),
        ),
        const SizedBox(width: 5,),
        Container(
padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color:context.pColor
          ),

          child: Icon(
            controller.text.isEmpty? Icons.keyboard_voice:Icons.send,
            color: context.inverterColor,
    ),
        )
      ],
    ),
    const SizedBox(height: 5,),
  ],
),
      ),
    );
  }
}
