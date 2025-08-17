import 'package:flutter/material.dart';
import 'package:whats_app_clone/core/helper/extensions/context_extensions.dart';
import 'package:whats_app_clone/core/helper/manger/fonts_manger.dart';

import '../../../../core/helper/manger/dimensions_manger.dart';

class ShowStatus extends StatefulWidget {
  final String name;
  const ShowStatus({super.key, required this.name});

  @override
  State<ShowStatus> createState() => _ShowStatusState();
}

class _ShowStatusState extends State<ShowStatus> with SingleTickerProviderStateMixin  {
  late AnimationController _controller;
  TextEditingController controller=TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5), // story duration
    )..forward();

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        // Story finished -> go to next or close
        Navigator.pop(context);
      }
    });
  }
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        leading: BackButton(color: context.baseColor,),
        actions: [
          Row(
            children: [
              Text(widget.name,style: FontsManger.largeFont(context).copyWith(color: context.baseColor,fontSize: context.fontDefault),),

              const SizedBox(width: 5,),

              const Hero(

                tag:"https://picsum.photos/200/300",
                child: CircleAvatar(
                  radius: 25,

                  backgroundImage: NetworkImage("https://picsum.photos/200/300"),
                ),
              ),
            ],
          )

        ],

      ),
body: Stack(
  children: [
    SizedBox(
        height: context.height,
      width: context.width,
        child: Image.network("https://picsum.photos/200/300",fit: BoxFit.fill,)),
    SafeArea(
    child: Padding(
    padding: const EdgeInsets.all(8.0),
    child: AnimatedBuilder(
    animation: _controller,
    builder: (context, child) {
    return LinearProgressIndicator(
    value: _controller.value,
    backgroundColor: Colors.white24,
    color: Colors.white,
    );
    },
    ),)),
    Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            const SizedBox(width: 10,),
            Expanded(
              child: TextFormField(

                controller: controller,
                decoration: InputDecoration(
                    fillColor: context.inverterColor,
                    filled: true,
                    hintText: "Type a message",
                    hintStyle: FontsManger.mediumFont(context).copyWith(color: context.gray,fontSize: context.fontDefault),
                    border: OutlineInputBorder(
                        borderRadius:BorderRadius.circular( Dimensions.radiusLarge),
                        borderSide: BorderSide(color: context.inverterColor,style: BorderStyle.none)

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
                Icons.send,
                color: context.inverterColor,
              ),
            )
          ],
        ),
      ),
    ),
  ],
),
    );
  }
}
