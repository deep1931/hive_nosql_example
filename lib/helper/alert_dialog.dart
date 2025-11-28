import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_icons/flutter_icons.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../widgets/custom_widgets.dart';
import 'colors.dart';
import 'custom_alert.dart';
import 'global.dart';

Future<void> showAlert(BuildContext context, String title, String message) {
  return showDialog<void>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: <Widget>[
          ElevatedButton(
            child: Text('Ok'),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      );
    },
  );
}

enum ConfirmAction { CANCEL, OK }

Future<ConfirmAction?> showConfirmDialog(
    BuildContext context,
    String title,
    String message,
    String image,
    String yesText,
    String noText,
    IconData yesIcon,
    {IconData noIcon = Icons.close}) async {
  return showDialog<ConfirmAction>(
    context: context,
    barrierDismissible: false, // user must tap button for close dialog!
    builder: (BuildContext context) {
      return CustomAlert(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              height: 150,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(10.0),
                  topRight: Radius.circular(10.0),
                ),
                image: DecorationImage(
                  image: AssetImage(image),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            vSpace(20.sp),
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
              child: Column(
                children: <Widget>[
                  textView(
                    title,
                    color: accentColor,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    maxLines: 2,
                  ),
                  vSpace(20.sp),
                  textView(
                    message,
                    fontSize: 15.sp,
                  ),
                  vSpace(40.sp),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    mainAxisSize: MainAxisSize.max,
                    children: <Widget>[
                      Expanded(
                        child: SizedBox(
                          height: 50,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                  side: const BorderSide(color: Colors.red)),
                            ),
                            icon: Icon(
                              noIcon,
                              color: Colors.red,
                            ),
                            label: textView(
                              noText,
                              color: Colors.red,
                            ),
                            onPressed: () {
                              Navigator.of(context).pop(ConfirmAction.CANCEL);
                            },
                          ),
                        ),
                      ),
                      hSpace(10.sp),
                      Expanded(
                        child: SizedBox(
                          height: 50,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                  side: BorderSide(color: accentColor)),
                              backgroundColor: accentColor,
                            ),
                            icon: Icon(
                              yesIcon,
                              color: Colors.white,
                            ),
                            label: textView(
                              yesText,
                              color: Colors.white,
                            ),
                            onPressed: () {
                              Navigator.of(context).pop(ConfirmAction.OK);
                            },
                          ),
                        ),
                      )
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      );
    },
  );
}

Future<ConfirmAction?> showOkDialog(BuildContext context, String title,
    String message, String image, IconData yesIcon,
    {btnText = 'OK'}) async {
  return showDialog<ConfirmAction>(
    context: context,
    barrierDismissible: false, // user must tap button for close dialog!
    builder: (BuildContext context) {
      return CustomAlert(
          child: Container(
        color: Colors.white,
        height: 230.sp,
        child: ListView(
          children: <Widget>[
            vSpace(30.sp),
            Padding(
              padding: EdgeInsets.only(left: 10.sp, right: 10.sp),
              child: Column(
                children: <Widget>[
                  textView(
                    title,
                    color: primary,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),
                  vSpace(15.sp),
                  textView(
                    message,
                    fontSize: 17.sp,
                  ),
                  SizedBox(
                    height: 20,
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              mainAxisSize: MainAxisSize.max,
              children: <Widget>[
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(30),
                    height: 50,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        shape: new RoundedRectangleBorder(
                            borderRadius:
                                new BorderRadius.all(Radius.circular(10)),
                            side: BorderSide(color: primary)),
                        backgroundColor: primary,
                      ),
                      icon: Icon(
                        yesIcon,
                        color: Colors.white,
                      ),
                      label: Text(
                        btnText,
                        style: TextStyle(color: Colors.white),
                      ),
                      onPressed: () {
                        Navigator.of(context).pop(ConfirmAction.OK);
                      },
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      ));
    },
  );
}

Future<ConfirmAction?> showPrivacyDialog(BuildContext context, String title,
    String message, String image, IconData yesIcon) async {
  return showDialog<ConfirmAction>(
    context: context,
    barrierDismissible: false, // user must tap button for close dialog!
    builder: (BuildContext context) {
      return CustomAlert(
          child: Container(
              height: 500,
              child: ListView(children: <Widget>[
                Container(
                  height: 150,
                  decoration: BoxDecoration(
                    borderRadius: new BorderRadius.only(
                      topLeft: const Radius.circular(10.0),
                      topRight: const Radius.circular(10.0),
                    ),
                    image: DecorationImage(
                      image: AssetImage(image),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: EdgeInsets.only(left: 10, right: 10),
                  child: Column(
                    children: <Widget>[
                      Text(
                        title,
                        style: TextStyle(
                          color: primary,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      textView(message),
                      SizedBox(
                        height: 20,
                      ),
                      SizedBox(
                        height: 45,
                      ),
                    ],
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  mainAxisSize: MainAxisSize.max,
                  children: <Widget>[
                    Expanded(
                      child: Container(
                        height: 50,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            shape: new RoundedRectangleBorder(
                                borderRadius: new BorderRadius.only(
                                    bottomLeft: Radius.circular(10),
                                    bottomRight: Radius.circular(10)),
                                side: BorderSide(color: accentColor)),
                            backgroundColor: accentColor,
                          ),
                          icon: Icon(
                            yesIcon,
                            color: Colors.white,
                          ),
                          label: Text(
                            'Close',
                            style: TextStyle(color: Colors.white),
                          ),
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                        ),
                      ),
                    )
                  ],
                ),
              ])));
    },
  );
}

Future<ConfirmAction?> showImageDialog(
    BuildContext context, String url, String launchUrl, String heroTag) async {
  return showDialog<ConfirmAction>(
    context: context,
    barrierDismissible: false, // user must tap button for close dialog!
    builder: (BuildContext context) {
      return CustomAlert(
        child: Stack(
          children: <Widget>[
            Container(
              height: 500,
              child: InkWell(
                onTap: () {
                  //launchURL(launchUrl);
                },
                child: Hero(
                  tag: heroTag,
                  child: CachedNetworkImage(
                    imageBuilder: (context, imageProvider) => Container(
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: imageProvider,
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                    placeholderFadeInDuration: Duration(milliseconds: 500),
                    imageUrl: url,
                    placeholder: (context, url) => Stack(
                      children: <Widget>[
                        Center(
                          child: CircularProgressIndicator(),
                        ),
                        Center(
                            child: Image.asset(
                          LOGO,
                          height: 300,
                        ))
                      ],
                    ),
                    errorWidget: (context, url, error) => Image.asset(
                      LOGO,
                      fit: BoxFit.cover,
                      height: 100,
                    ),
                    fit: BoxFit.cover,
                    height: 100,
                  ),
                ),
              ),
            ),
            Positioned(
              top: 0.0,
              right: 0.0,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: new IconButton(
                    icon: Icon(
                      Icons.cancel,
                      color: Colors.red,
                    ),
                    onPressed: () {
                      Navigator.of(context).pop(ConfirmAction.OK);
                    }),
              ),
            ),
            Positioned(
              bottom: 20.0,
              right: 0.0,
              left: 0,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 80),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      elevation: 0, backgroundColor: Colors.white),
                  onPressed: () {
                    Navigator.of(context).pop(ConfirmAction.OK);
                  },
                  child: textView('Select', alignment: Alignment.center),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}

Future<ConfirmAction?> showProgressDialog(
    BuildContext context, String title, String message) async {
  return showDialog<ConfirmAction>(
    context: context,
    barrierDismissible: false, // user must tap button for close dialog!
    builder: (BuildContext context) {
      return CustomAlert(
          child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          CircularProgressIndicator(),
          Text(message),
        ],
      ));
    },
  );
}

Future<String?> _asyncInputDialog(BuildContext context) async {
  String teamName = '';
  return showDialog<String>(
    context: context,
    barrierDismissible: false,
    // dialog is dismissible with a tap on the barrier
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text('Enter current team'),
        content: new Row(
          children: <Widget>[
            new Expanded(
                child: new TextField(
              autofocus: true,
              decoration: new InputDecoration(
                  labelText: 'Team Name', hintText: 'eg. Juventus F.C.'),
              onChanged: (value) {
                teamName = value;
              },
            ))
          ],
        ),
        actions: <Widget>[
          ElevatedButton(
            child: Text('Ok'),
            onPressed: () {
              Navigator.of(context).pop(teamName);
            },
          ),
        ],
      );
    },
  );
}

enum Departments { Production, Research, Purchasing, Marketing, Accounting }

Future<Departments?> _asyncSimpleDialog(BuildContext context) async {
  return await showDialog<Departments>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return SimpleDialog(
          title: const Text('Select Departments '),
          children: <Widget>[
            SimpleDialogOption(
              onPressed: () {
                Navigator.pop(context, Departments.Production);
              },
              child: const Text('Production'),
            ),
            SimpleDialogOption(
              onPressed: () {
                Navigator.pop(context, Departments.Research);
              },
              child: const Text('Research'),
            ),
            SimpleDialogOption(
              onPressed: () {
                Navigator.pop(context, Departments.Purchasing);
              },
              child: const Text('Purchasing'),
            ),
            SimpleDialogOption(
              onPressed: () {
                Navigator.pop(context, Departments.Marketing);
              },
              child: const Text('Marketing'),
            ),
            SimpleDialogOption(
              onPressed: () {
                Navigator.pop(context, Departments.Accounting);
              },
              child: const Text('Accounting'),
            )
          ],
        );
      });
}

Future<ConfirmAction?> showReferDialog(
    BuildContext context, String url, String launchUrl, String heroTag) async {
  return showDialog<ConfirmAction>(
    context: context,
    barrierDismissible: false, // user must tap button for close dialog!
    builder: (BuildContext context) {
      return CustomAlert(
        child: Container(
          height: 500,
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Image.asset('assets/images/refer.jpeg'),
              optionWidget('₹30', 'Refer and Earn In your Wallet'.tr, 0),
              optionWidget('₹20 ', 'Your Friend earns Using your Code'.tr, 1),
              vSpace(30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  submitButton(context, 'Share', () {
                   /* if (Platform.isAndroid) {
                      Share.share(
                          'Join $APP_NAME using my referral code to get discount on your all ITR and Tax Services...\n\nReferral Code:$referralCode\n\nDownload our awesome app https://play.google.com/store/apps/details?id=$ANDROID_PACKAGE_NAME'.tr,
                          subject: 'Download $APP_NAME'.tr);
                    } else {
                      Share.share(
                          'Join $APP_NAME using my referral code to get discount on your all ITR and Tax Services...\n\nReferral Code:$referralCode\n\nDownload our awesome app  https://apps.apple.com/in/app/radio-haanji/id$IOS_APP_ID'.tr,
                          subject: 'Download $APP_NAME'.tr);
                    }*/
                    Get.back();

                  },width: 130),
                  submitButton(context, 'Close', () {

                    Get.back();
                  },width: 130),
                ],
              )
            ],
          ),
        ),
      );
    },
  );
}

optionWidget(label, desc, index) {
  return Padding(
    padding: const EdgeInsets.all(15),
    child: InkWell(
      onTap: () {
        if (index == 0) {
        } else if (index == 1) {}
      },
      child: myCard(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          color: optionsBgColor,
          width: Get.width,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                FlutterIcons.gift_ant,
                size: 30,
                color: primary,
              ),
              hSpace(10.sp),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  textView(label,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: primary),
                  textView(desc,
                      alignment: Alignment.centerLeft,
                      color: primary.withOpacity(
                        0.9,
                      ),
                      maxLines: 2,
                      fontSize: 12),
                ],
              ),
            ],
          ),
        ),
        radius: 5.sp,
      ),
    ),
  );
}
