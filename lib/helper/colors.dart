import 'package:flutter/material.dart';

/// WhatsApp's signature green color.
//final Color primary = const Color(0xffDE2C2C);
//final Color primaryDark = const Color(0xffE71111);

final Color primary = const Color(0xff143B77);
final Color primaryDark = primary;
final Color myColor = const Color(0xff143B77);


/// Secondary green color.
final Color secondary = const Color(0xffE3002B);
final Color highlightColor = const Color(0xffE3002B);

final Color accentColor = const Color(0xff3B5998);

/// White-ish background color.
final Color scaffoldBgColor = const Color(0xfffafafa);
var facebookColor = Color(0xff3B5998);
Color twitterColor = Color(0xff55acee);
Color instaColor = Color(0xff3f729b);
Color whatsappColor = Color(0xff25D366);
Color youtubeColor = Color(0xffcd201f);
Color googleColor = Color(0xffDB4437);
Color optionsBgColor = Color(0xffdaebff);


/// FloatingActionButton's background color
final Color fabBgColor = const Color(0xff20c659);
final Color fabBgSecondaryColor = const Color(0xff507578);

final Color lightGrey = const Color(0xffe2e8ea);

final Color profileDialogBgColor = const Color(0xff73bfb8);
final Color profileDialogIconColor = const Color(0xff8ac9c3);

final Color chatDetailScaffoldBgColor = const Color(0xffe7e2db);

final Color iconColor = const Color(0xff858b90);
final Color textFieldHintColor = const Color(0xffcdcdcd);

final Color messageBubbleColor = const Color(0xffe1ffc7);
final Color blueCheckColor = const Color(0xff3fbbec);

final Color statusThumbnailBorderColor = const Color(0xff21bfa6);

final Color notificationBadgeColor = const Color(0xff08d160);

final Color blueColor = Color(0xff2b9ed4);
final Color blackColor = Color(0xff19191b);
final Color greyColor = Color(0xff8f8f8f);
final Color userCircleBackground = Color(0xff2b2b33);
final Color onlineDotColor = Color(0xff46dc64);
final Color lightBlueColor = Color(0xff0077d7);
final Color separatorColor = Color(0xff272c35);

final Color gradientColorStart = Color(0xff00b6f3);
final Color gradientColorEnd = Color(0xff0184dc);

final Color senderColor = Color(0xff2b343b);
final Color receiverColor = Color(0xff1e2225);

final Gradient fabGradient = LinearGradient(
    colors: [gradientColorStart, gradientColorEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight);

TextStyle defaultStyle = TextStyle(color: Colors.grey, fontSize: 15);
TextStyle linkStyle = TextStyle(color: primaryDark);
Map<int, Color> primarySwatch = {
  50: Color.fromRGBO(241, 48, 77, .1),
  100: Color.fromRGBO(241, 48, 77, .2),
  200: Color.fromRGBO(241, 48, 77, .3),
  300: Color.fromRGBO(241, 48, 77, .4),
  400: Color.fromRGBO(241, 48, 77, .5),
  500: Color.fromRGBO(241, 48, 77, .6),
  600: Color.fromRGBO(241, 48, 77, .7),
  700: Color.fromRGBO(241, 48, 77, .8),
  800: Color.fromRGBO(241, 48, 77, .9),
  900: Color.fromRGBO(241, 48, 77, 1),
};
