import 'package:flutter/material.dart';
import 'package:status_view/status_view.dart';
import 'package:whats_app_clone/core/constant/constant.dart';
import 'package:whats_app_clone/core/helper/extensions/context_extensions.dart';
import 'package:whats_app_clone/features/status/presentation/pages/show_status.dart';

import '../../../../core/helper/manger/dimensions_manger.dart';
import '../../../../core/helper/manger/fonts_manger.dart';
import '../../../../core/helper/service/navigator.dart';

class StatusScreen extends StatefulWidget {
  const StatusScreen({super.key});

  @override
  State<StatusScreen> createState() => _StatusScreenState();
}

class _StatusScreenState extends State<StatusScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text("Updates",style: FontsManger.largeFont(context).copyWith(color: context.gray,fontSize: context.fontOverLarge),),
          actions:[
            Icon(
              Icons.search,
              color: context.baseColor,

              size: Dimensions.paddingSizeExtraLarge,
            ),
            const SizedBox(width: 20,),
            Icon(
              Icons.more_vert,
              color: context.baseColor,
              size: Dimensions.paddingSizeExtraLarge,

            ),

          ]

      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status Section
            const Padding(
              padding: EdgeInsets.all(12.0),
              child: Text("Status", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            SizedBox(
              height: 110,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount:  Constant.statuses.length + 1,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return Column(
                      children: [
                        CircleAvatar(
                          radius: 40,
                          backgroundColor: Colors.grey[300],
                          child: const Icon(Icons.add, color: Colors.green, size: 30),
                        ),
                        const SizedBox(height: 5),
                         Text("Add status",style: FontsManger.mediumFont(context).copyWith(color: context.gray),),
                      ],
                    ).padding();
                  }
                  final status =  Constant.statuses[index - 1];
                  return InkWell(
                    onTap: (){
                      AnimationNav.navigatorWid(page: ShowStatus(name: status["name"]!,), context: context,returnPage: true);
                    },
                    child: Column(
                      children: [
                      Hero(
                        tag:"https://picsum.photos/200/300",
                        child: StatusView(

                        radius: 40,
                        spacing: 15,
                        strokeWidth: 2,
                        indexOfSeenStatus: 2,
                        numberOfStatus: 5,
                        padding: 4,
                        centerImageUrl: "https://picsum.photos/200/300",
                        seenColor: Colors.grey,
                        unSeenColor: Colors.red,

                                            ),
                      ),
                        const SizedBox(height: 5),
                        Text(status["name"]!,style: FontsManger.mediumFont(context).copyWith(color: context.baseColor),),
                      ],
                    ).padding(),
                  );
                },
              ),
            ),

            // Channels Section
             Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                   Text("Channels", style: FontsManger.mediumFont(context).copyWith(color: context.baseColor,fontSize: context.fontLarge)),
Container(
  padding: const EdgeInsets.all(10),
  decoration: BoxDecoration(
    color: Colors.grey.shade300,
    borderRadius: BorderRadius.circular(12),
    
  ),
  child: Text("Explore",style: FontsManger.mediumFont(context).copyWith(color: context.black,fontSize: context.fontDefault),),
)
                ],
              ),
            ),
            Column(
              children:  Constant.channels.map((ch) {
                return ListTile(
                  leading: const CircleAvatar(backgroundColor: Colors.teal, child: Icon(Icons.group, color: Colors.white)),
                  title: Text(ch["title"]!, style: FontsManger.largeFont(context).copyWith(color: context.baseColor)),
                  subtitle: Text(ch["subtitle"]!,style: FontsManger.mediumFont(context).copyWith(color: context.gray),),
                  trailing: const Text("Yesterday", style: TextStyle(fontSize: 12, color: Colors.grey)),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
class UpdatesScreen extends StatelessWidget {
  const UpdatesScreen({super.key});



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status Section
            const Padding(
              padding: EdgeInsets.all(12.0),
              child: Text("Status", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: Constant.statuses.length + 1,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return Column(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.grey[300],
                          child: const Icon(Icons.add, color: Colors.green, size: 30),
                        ),
                        const SizedBox(height: 5),
                        const Text("Add status"),
                      ],
                    ).padding();
                  }
                  final status =  Constant.statuses[index - 1];
                  return Column(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundImage: NetworkImage(status["image"]!),
                      ),
                      const SizedBox(height: 5),
                      Text(status["name"]!),
                    ],
                  ).padding();
                },
              ),
            ),

            // Channels Section
            const Padding(
              padding: EdgeInsets.all(12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Channels", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text("Explore", style: TextStyle(color: Colors.blue)),
                ],
              ),
            ),
            Column(
              children:  Constant.channels.map((ch) {
                return ListTile(
                  leading: const CircleAvatar(backgroundColor: Colors.teal, child: Icon(Icons.group, color: Colors.white)),
                  title: Text(ch["title"]!, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(ch["subtitle"]!),
                  trailing: const Text("Yesterday", style: TextStyle(fontSize: 12, color: Colors.grey)),
                );
              }).toList(),
            ),
          ],
        ),
      ),

      // Floating Button
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        onPressed: () {},
        child: const Icon(Icons.camera_alt),
      ),

      // Bottom Navigation
    );
  }
}

extension WidgetPadding on Widget {
  Widget padding() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 10),
    child: this,
  );
}
