import 'dart:convert';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:liquid_progress_indicator_v2/liquid_progress_indicator.dart';
import 'package:tax/helper/helper.dart';
import 'package:tax/screens/appsetup/disclaimer_screen.dart';
import 'package:tax/screens/milestones/milestones_screen.dart';
import 'package:tax/screens/milestones/milestones_screen_type.dart';
import 'package:tax/screens/notification/notification_screen.dart';
import 'package:tax/screens/qr_scanning.dart';

import 'package:tax/widgets/custom_widgets.dart';
import 'package:tax/helper/colors.dart';
import 'package:tax/helper/global.dart';
import 'package:tax/helper/shared_preferences.dart';
import 'package:tax/screens/in_app_webview.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import 'appsetup/login_screen.dart';

import 'documents/documents_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

var listImg = [
  'assets/images/slider6.jpg',
  'assets/images/slider5.jpg',
  'assets/images/slider4.jpg',
  'assets/images/slider3.jpg',
  'assets/images/slider2.jpg',
  'assets/images/slider1.jpg'
];

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  var userBox = {};

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  late YoutubePlayerController _controller;

  late PlayerState _playerState;
  late YoutubeMetaData _videoMetaData;
  double _volume = 100;
  bool _muted = false;
  bool _isPlayerReady = false;

  final List<String> _ids = [
    'LTsGPhqqCuo',
  ];

  var option1Icon = 'assets/images/individual.png';

  var option2Icon = 'assets/images/business.png';

  var option3Icon = 'assets/images/business.png';

  var option4Icon = 'assets/images/business.png';

  List listIcon = [
    'assets/images/individual.png',
    'assets/images/business.png',
    'assets/images/business.png',
    'assets/images/business.png',
    'assets/images/business.png',
    'assets/images/business.png',
  ];

  List optionTitle = [
    'Projects',
    'Tasks',
    'Documents',
    'Contact',
    'About US',
    'Feedback'
  ];

  final CarouselSliderController controller = CarouselSliderController();
  late PageController pageController;
  var response;

  int per = 0;

  final PageController _pageController = PageController(viewportFraction: 0.7);
  late final AnimationController animationController = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 7),
  );

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    print('HomeScreen is resumed!');

    if (state == AppLifecycleState.resumed) {
      // App has resumed (onResume equivalent)
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    pageController = PageController(initialPage: 0);

    getUser();
  }

  getUser() async {
    var user = await sharedPref.readString(SharedPrefKeys.USER_BOX);

    if (user != null) {
      userBox = json.decode(user);

      userId = userBox[ID];
      emailId = userBox[EMAIL];
      name = userBox[NAME];
      // print('i am user id: ${mobileNo}');
      // print('i am user id: ${userId}');
      print('i am user id: ${name}');
    } else {
      //  print('user is null');
    }

    response = await loginController.getProjectProgress('$userId');

    per = (response['projects'][0]['completion_percentage']).toInt();

    setState(() {});
  }

  @override
  void dispose() {
    // Remove observer when the widget is disposed
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      //drawer: drawerLayout(),
      backgroundColor: Colors.white,
      appBar: AppBar(
          iconTheme: const IconThemeData(color: Colors.white),
          backgroundColor: primary,
          elevation: 0,
          leadingWidth: 30,
          title: Image.asset(
            'assets/images/logo-app-bar.png',
            height: 35,
          ),
          actions: [
            InkWell(
                onTap: () {
                  Get.to(() => NotificationScreen());
                },
                child: const Icon(
                  Icons.notifications_none,
                  color: Colors.white,
                )),
            hSpace(10),
            InkWell(
              child: Icon(
                Icons.power_settings_new,
                color: Colors.white,
                size: 20.sp,
              ),
              onTap: () {
                //sharedPref.clear();

                sharedPref.saveBool(SharedPrefKeys.LOGGED_IN, false);

                Get.offAll(() => const LoginScreen(calledFrom: 'home'));
              },
            ),
            hSpace(15),
          ]),
      body: VisibilityDetector(
        key: Key('my-widget-key'),
        onVisibilityChanged: (visibilityInfo) {
          var visiblePercentage = visibilityInfo.visibleFraction * 100;
          debugPrint(
              'Widget ${visibilityInfo.key} is ${visiblePercentage}% visible');

          if (visiblePercentage == 100) {}
        },
        child: Stack(
          children: [
            Container(
              height: 60,
              width: Get.width,
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomCenter,
                    colors: [
                      HexColor.fromHex('#143B77'),
                      HexColor.fromHex('#143B77'),
                    ],
                  ),
                  borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(10),
                      bottomRight: Radius.circular(10)),
                  color: Colors.deepOrangeAccent),
            ),
            Column(
              children: [
                vSpace(50.h),
                Padding(
                  padding: const EdgeInsets.only(top: 40, left: 15),
                  child: textView('Track Live Progress',
                      alignment: Alignment.bottomLeft,
                      fontWeight: FontWeight.bold,
                      fontSize: 16),
                ),
                Obx(() => loginController.isLoading.value
                    ? SizedBox(
                        height: 180.w,
                        width: 180.w,
                        child: Padding(
                          padding: EdgeInsets.all(20),
                          child: textView('Please Wait...',
                              alignment: Alignment.center),
                        ),
                      )
                    : myCard(
                        radius: 8,
                        margin: EdgeInsets.all(15),
                        child: Stack(children: [
                          Image.asset('assets/images/progress.png'),
                          Positioned(
                              left: 12,
                              top: 45,
                              child: SizedBox(
                                height: 80,
                                width: 80,
                                child: LiquidCircularProgressIndicator(
                                  value: per / 100,
                                  valueColor:
                                      AlwaysStoppedAnimation(Colors.blueAccent),
                                  backgroundColor: Colors.white,
                                  borderColor: Colors.blue,
                                  borderWidth: 3.0,
                                  direction: Axis.vertical,
                                  center: textView("${per}%",
                                      color: primary,
                                      alignment: Alignment.center,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold),
                                ),
                              )),
                          Positioned(
                              top: 70,
                              left: 105,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  textView(getProgressText(per, true),
                                      color: Colors.black,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold),
                                  vSpace(3),
                                  SizedBox(
                                    width: 125,
                                    child: textView(getProgressText(per, false),
                                        color: Colors.black54,
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                        maxLines: 6),
                                  )
                                ],
                              )),
                        ]),
                      )),
                vSpace(50.sp),
                SizedBox(
                  height: 210.sp,
                  child: GridView.builder(
                    itemCount: 6,
                    padding: const EdgeInsets.symmetric(horizontal: 35),
                    scrollDirection: Axis.vertical,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            mainAxisExtent: 115,
                            crossAxisSpacing: 50,
                            mainAxisSpacing: 0),
                    itemBuilder: (BuildContext context, int index) {
                      return InkWell(
                        onTap: () async {
                          if (index == 0) {
                            print('get project list');

                            final res = await loginController
                                .getProjectList(userId.toString());

                            if (res['error']) {
                            } else {
                              if (res['total'] > 0) {
                                //Get.to(() => ProjectListScreen());

                                _showBottomSheet(context, res, 0);
                              }
                            }
                          } else if (index == 2) {

                              print('get project list');

                              final res = await loginController
                                  .getProjectList(userId.toString());

                              if (res['error']) {
                              } else {
                                if (res['total'] > 0) {
                                  //Get.to(() => ProjectListScreen());

                                  _showBottomSheet(context, res, 2);
                                }
                              }

                          }
                        },
                        child: myOptionWidget(
                            optionTitle[index],
                            '',
                            listIcon[index],
                            optionsBgColor.withOpacity(0.8),
                            index),
                      );
                    },
                  ),
                ),
                vSpace(0),
              ],
            ),
            section1(),
            Positioned(
              bottom: 10,
              child: Container(
                height: 85,
                width: Get.width,
                child: CarouselSlider(
                  items: imageSliders,
                  options: CarouselOptions(
                    enlargeCenterPage: false,
                    viewportFraction: 0.8,
                    autoPlay: true,
                  ),
                  carouselController: controller,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildSlider(data) {
    return SizedBox(
      height: 250.sp,
      width: Get.width,
      child: PageView.builder(
        controller: _pageController,
        itemCount: response['projects'].length,
        itemBuilder: (context, index) {
          return _buildCarouselItem(index);
        },
      ),
    );
  }

  Widget _buildCarouselItem(int index) {
    return InkWell(
        onTap: () {
          debugPrint('Item $index tapped');
        },
        child: Center(
          child: SizedBox(
            width: 220.sp,
            height: 220.sp,
            child: LiquidCircularProgressIndicator(
              value:
                  (response['projects'][index]['completion_percentage']) / 100,
              valueColor: AlwaysStoppedAnimation(Colors.pink),
              backgroundColor: Colors.white,
              borderColor: Colors.red,
              borderWidth: 6.0,
              direction: Axis.vertical,
              center: textView(
                  "${(response['projects'][index]['completion_percentage']).toInt()}% Completed",
                  color: Colors.black,
                  alignment: Alignment.center),
            ),
          ),
        ));
  }

  void _showBottomSheet(BuildContext context, res, clickedIndex) {
    List data = res[DATA];
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (BuildContext context) {
        return Container(
          height: 230.sp,
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              textView("Select Project",
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  alignment: Alignment.center),
              SizedBox(height: 16),
              Expanded(
                child: ListView.separated(
                  itemCount: data.length,
                  separatorBuilder: (_, __) => Divider(color: Colors.grey),
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: textView(data[index]['title'],
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: primary),
                      subtitle: Column(
                        children: [
                          textView(
                              removeHtmlTags(data[index]['description'] ?? ''),
                              fontSize: 15,
                              color: Colors.black87),
                          vSpace(10),
                          Row(
                            children: [
                              textView(
                                  "Start Date: " +
                                      '${MyDateUtils.getCurrentDateTime(dateTime: DateTime.parse(data[index]['start_date']), dateType: DateType.DD_MMM_YYYY)}',
                                  fontSize: 12,
                                  color: Colors.deepPurple),
                              hSpace(5),
                              textView(
                                  'End Date: ' +
                                      '${MyDateUtils.getCurrentDateTime(dateTime: DateTime.parse(data[index]['end_date']), dateType: DateType.DD_MMM_YYYY)}',
                                  fontSize: 12,
                                  color: Colors.deepPurple),
                            ],
                          ),
                        ],
                      ),
                      onTap: () async {
                        Get.back();
                        if (clickedIndex == 0) {
                          Get.to(() =>
                              MilestonesTypeScreen(projectId: data[index]['id']));
                        } else if (clickedIndex == 2) {

                          final mediaData = await loginController
                              .getProjectMedia('${data[index]['id']}');

                          if (mediaData != null) {
                            Get.to(() =>
                                DocumentScreen(taskData: mediaData[DATA]));
                          }
                        }
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  final List<Widget> imageSliders = listImg
      .map((item) => myCard(
            radius: 8.0,
            margin: const EdgeInsets.symmetric(horizontal: 5),
            elevation: 0,
            child: Image.asset(item, fit: BoxFit.cover),
          ))
      .toList();

  drawerLayout() {
    return Container(
      width: 230.sp,
      color: primary,
      alignment: Alignment.center,
      child: Drawer(
        backgroundColor: primary,
        child: Stack(
          children: [
            ListView(
              padding: EdgeInsets.zero,
              children: <Widget>[
                Container(
                  height: 120,
                  margin:
                      EdgeInsets.only(top: 50.sp, left: 25.sp, right: 35.sp),
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      fit: BoxFit.fill,
                      image:
                          Image.asset('assets/images/sainik-suvidha-logo.png')
                              .image,
                    ),
                    // child: CachedNetworkImage(imageUrl: LOGO_PATH + mainController.settingsData[LOGO],),
                  ),
                ),
                vSpace(10),
                InkWell(
                  onTap: () {
                    toggleDrawer();
                  },
                  child: Padding(
                    padding: EdgeInsets.only(top: 10.sp, bottom: 10.sp),
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 10.sp, right: 10.sp),
                          child: Icon(Icons.history,
                              color: Colors.white, size: 18.sp),
                        ),
                        textView('My Account'.tr,
                            alignment: Alignment.centerLeft,
                            fontSize: 14.sp,
                            color: Colors.white)
                      ],
                    ),
                  ),
                ),
                vSpace(10.sp),
                InkWell(
                  onTap: () {
                    toggleDrawer();

                    Get.to(() => InAppWebViewScreen(
                          url: 'https://payments.cashfree.com/forms/2010',
                        ));
                  },
                  child: Padding(
                    padding: EdgeInsets.only(top: 10.sp, bottom: 10.sp),
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 10.sp, right: 10.sp),
                          child: Icon(Icons.monetization_on_outlined,
                              color: Colors.white, size: 18.sp),
                        ),
                        textView('Pay Now'.tr,
                            alignment: Alignment.centerLeft,
                            fontSize: 14.sp,
                            color: Colors.white)
                      ],
                    ),
                  ),
                ),
                vSpace(10.sp),
                InkWell(
                  onTap: () {
                    toggleDrawer();

                    Get.to(() => const QrScanningScreen());
                  },
                  child: Padding(
                    padding: EdgeInsets.only(top: 10.sp, bottom: 10.sp),
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 10.sp, right: 10.sp),
                          child: Icon(Icons.qr_code_scanner_outlined,
                              color: Colors.white, size: 18.sp),
                        ),
                        textView('Pay Via UPI'.tr,
                            alignment: Alignment.centerLeft,
                            fontSize: 14.sp,
                            color: Colors.white)
                      ],
                    ),
                  ),
                ),
                vSpace(10.sp),
                InkWell(
                  onTap: () {
                    toggleDrawer();

                    Get.to(() => NotificationScreen());
                  },
                  child: Padding(
                    padding: EdgeInsets.only(top: 10.sp, bottom: 10.sp),
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 10.sp, right: 10.sp),
                          child: Icon(Icons.notifications_none_outlined,
                              color: Colors.white, size: 18.sp),
                        ),
                        textView('Notifications'.tr,
                            alignment: Alignment.centerLeft,
                            fontSize: 14.sp,
                            color: Colors.white)
                      ],
                    ),
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(
                      left: 20.sp, right: 20.sp, top: 10.sp, bottom: 0.sp),
                  height: 0.5,
                  color: Colors.black.withOpacity(0.2),
                ),
                InkWell(
                  onTap: () {
                    toggleDrawer();

                    Get.to(() => InAppWebViewScreen(
                          url: 'https://www.sainiksuvidha.in/about-us.php',
                        ));
                  },
                  child: Padding(
                    padding: EdgeInsets.only(top: 15.sp, bottom: 15.sp),
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 10.sp, right: 10.sp),
                          child: Icon(Icons.info_outline_rounded,
                              color: Colors.white, size: 18.sp),
                        ),
                        textView('About Us'.tr,
                            alignment: Alignment.centerLeft,
                            fontSize: 14.sp,
                            color: Colors.white)
                      ],
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    toggleDrawer();

                    Get.to(() => InAppWebViewScreen(
                          url:
                              'https://tin.tin.nsdl.com/oltas/refund-status-pan.html',
                        ));
                  },
                  child: Padding(
                    padding: EdgeInsets.only(top: 15.sp, bottom: 15.sp),
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 10.sp, right: 10.sp),
                          child: Icon(Icons.list_alt,
                              color: Colors.white, size: 18.sp),
                        ),
                        textView('Get ITR Status'.tr,
                            alignment: Alignment.centerLeft,
                            fontSize: 14.sp,
                            color: Colors.white)
                      ],
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    toggleDrawer();

                    Get.to(() => InAppWebViewScreen(
                          url:
                              'https://eportal.incometax.gov.in/iec/foservices/#/pre-login/link-aadhaar-status',
                        ));
                  },
                  child: Padding(
                    padding: EdgeInsets.only(top: 15.sp, bottom: 15.sp),
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 10.sp, right: 10.sp),
                          child: Icon(Icons.reply_all,
                              color: Colors.white, size: 18.sp),
                        ),
                        textView('GST Refund Status'.tr,
                            alignment: Alignment.centerLeft,
                            fontSize: 14.sp,
                            color: Colors.white)
                      ],
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    /* if (Platform.isAndroid) {
                      Share.share(
                          'Hey, Download our awesome app https://play.google.com/store/apps/details?id=$ANDROID_PACKAGE_NAME',
                          subject: 'Download $APP_NAME');
                    } else {
                      Share.share(
                          'Hey, Download our awesome app  https://apps.apple.com/in/app/radio-haanji/id$IOS_APP_ID',
                          subject: 'Download $APP_NAME');
                    }*/
                    toggleDrawer();
                  },
                  child: Padding(
                    padding: EdgeInsets.only(top: 15.sp, bottom: 15.sp),
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 10.sp, right: 10.sp),
                          child: Icon(Icons.share_outlined,
                              color: Colors.white, size: 18.sp),
                        ),
                        textView('Share App'.tr,
                            alignment: Alignment.centerLeft,
                            fontSize: 14.sp,
                            color: Colors.white)
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 15.sp, bottom: 15.sp),
                  child: InkWell(
                    onTap: () {
                      /*LaunchReview.launch(
                        androidAppId: ANDROID_PACKAGE_NAME,
                        iOSAppId: "0000000",
                      );*/
                      toggleDrawer();
                    },
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 10.sp, right: 10.sp),
                          child: Icon(Icons.star_border_rounded,
                              color: Colors.white, size: 18.sp),
                        ),
                        textView('Rate Us'.tr,
                            alignment: Alignment.centerLeft,
                            fontSize: 14.sp,
                            color: Colors.white)
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 15.sp, bottom: 15.sp),
                  child: InkWell(
                    onTap: () {
                      Get.to(() => InAppWebViewScreen(
                            url:
                                'https://www.sainiksuvidha.in/privacy-policy.php',
                          ));
                      toggleDrawer();
                    },
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 10.sp, right: 10.sp),
                          child: Icon(Icons.privacy_tip_outlined,
                              color: Colors.white, size: 18.sp),
                        ),
                        textView('Privacy Policy'.tr,
                            alignment: Alignment.centerLeft,
                            fontSize: 14.sp,
                            color: Colors.white)
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 15.sp, bottom: 15.sp),
                  child: InkWell(
                    onTap: () {
                      Get.to(() => DisclaimerScreen());
                      toggleDrawer();
                    },
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 10.sp, right: 10.sp),
                          child: Icon(Icons.checklist,
                              color: Colors.white, size: 18.sp),
                        ),
                        textView('Disclaimer'.tr,
                            alignment: Alignment.centerLeft,
                            fontSize: 14.sp,
                            color: Colors.white)
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  toggleDrawer() async {
    if (_scaffoldKey.currentState!.isDrawerOpen) {
      _scaffoldKey.currentState!.openEndDrawer();
    } else {
      _scaffoldKey.currentState!.openDrawer();
    }
  }

  myOptionWidget(label, description, icon, bgColor, index) {
    return Column(
      children: [
        Container(
            padding: EdgeInsets.all(10.sp),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: bgColor,
            ),
            child: Image.asset(index == 0
                ? 'assets/images/itr-logo.png'
                : index == 1
                    ? 'assets/images/echs-logo.png'
                    : index == 2
                        ? 'assets/images/dsc-logo.png'
                        : index == 3
                            ? 'assets/images/gst-logo.png'
                            : index == 4
                                ? 'assets/images/cea.png'
                                : 'assets/images/sparsh.png')),
        textView(label,
            fontSize: 13,
            alignment: Alignment.center,
            fontWeight: FontWeight.bold),
      ],
    );
  }

  section1() {
    return Positioned(
      top: 10,
      left: 20,
      right: 20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              hSpace(10),
              textView('Welcome'.tr,
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold),
              vSpace(3),
              textView(name ?? 'Guest'.tr,
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold),
            ],
          ),
        ],
      ),
    );
  }
}
