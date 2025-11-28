import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive/hive.dart';
import 'package:tax/helper/alert_dialog.dart';
import 'package:tax/helper/colors.dart';
import 'package:tax/widgets/custom_widgets.dart';

import '../../helper/global.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../modal/notifications.dart';

class NotificationScreen extends StatelessWidget {
  NotificationScreen({Key? key}) : super(key: key);

  Box<NotificationModel> notifyBox =
      Hive.box<NotificationModel>(NOTIFICATION_DB);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: getAppBar(context, 'Notifications'),
      body: ValueListenableBuilder(
        valueListenable: notifyBox.listenable(),
        builder: (context, Box box, widget) {
          if (box.isEmpty) {
            return Center(
              child: textView('No New Notification...',
                  alignment: Alignment.center, fontSize: 16),
            );
          } else {
            return ListView.separated(
              padding: const EdgeInsets.all(10),
              itemCount: box.length,
              itemBuilder: (context, index) {
                var currentBox = box;
                var notifyData = currentBox.getAt(index)!;

                print(notifyData.data.toString());
                return InkWell(
                  onTap: () {},
                  child: myCard(
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Column(
                        children: [
                          Stack(
                            children: [
                              CachedNetworkImage(
                                imageUrl: notifyData.data['img'],
                                fit: BoxFit.fill,
                              ),
                              Align(
                                alignment: Alignment.topRight,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: CircleAvatar(
                                    backgroundColor: primary,
                                    child: IconButton(
                                        onPressed: () {
                                          notifyBox.deleteAt(index);
                                        },
                                        icon: const Icon(
                                          Icons.delete,
                                          color: Colors.white,
                                        )),
                                  ),
                                ),
                              )
                            ],
                          ),
                          vSpace(10),
                          textView(notifyData.data['title'],
                              fontSize: 16, fontWeight: FontWeight.bold),
                          vSpace(5),
                          textView(notifyData.data['body'],
                              fontSize: 15, maxLines: 20),
                          vSpace(10),
                          textView(notifyData.stamp,
                              fontSize: 11, color: Colors.black54),
                          vSpace(10),
                        ],
                      ),
                    ),
                    radius: 10.0,
                  ),
                );
              },
              separatorBuilder: (BuildContext context, int index) {
                return vSpace(5.sp);
              },
            );
          }
        },
      ),
    );
  }
}
