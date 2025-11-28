import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tax/helper/colors.dart';
import 'package:tax/widgets/custom_widgets.dart';

class DisclaimerScreen extends StatelessWidget {
  DisclaimerScreen({key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldBgColor,
      appBar: getAppBar(
        context,
        '',
      ),
      body: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            textView('Disclaimer',
                fontSize: 25,
                color: primary,
                fontWeight: FontWeight.bold,
                alignment: Alignment.center),
            vSpace(10),
            textView(
              'This app is not affiliated with, endorsed by, or authorized by any government entity. The information provided in the app is for general informational purposes only. We do not claim to represent any official government policies or provide certified government services. Users should verify any information related to official government regulations or services from authorized sources. This app is intended to help users by providing accessible information, but it should not be relied upon as an official or legally binding resource.'
                  .tr,
              maxLines: 30,
              textAlign: TextAlign.left,
              fontSize: 17,
            )
          ],
        ),
      ),
    );
  }
}
