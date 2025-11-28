import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:tax/controller/notification_setup.dart';
import 'package:tax/helper/colors.dart';
import 'package:tax/screens/appsetup/welcome_screen.dart';
import 'package:tax/screens/welcome/screen1.dart';

import 'controller/login_controller.dart';
import 'firebase_options.dart';
import 'helper/global.dart';
import 'modal/notifications.dart';

const debug = true;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();

  final appDocumentDir = await getApplicationDocumentsDirectory();
  Hive.init(appDocumentDir.path);
  Hive.registerAdapter(NotificationModelAdapter());

  //await Hive.deleteBoxFromDisk(NOTIFICATION_DB);
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await Hive.openBox<NotificationModel>(NOTIFICATION_DB);
  await NotificationSetup().init();
  loginController=  Get.put(LoginController());

  await Hive.initFlutter();
  await Hive.openBox('user_box');



  EasyLoading.instance
    ..displayDuration = const Duration(milliseconds: 2000)
    ..indicatorType = EasyLoadingIndicatorType.pulse
    ..loadingStyle = EasyLoadingStyle.custom
    ..indicatorSize = 45.0
    ..radius = 10.0
    ..progressColor = Colors.white
    ..backgroundColor = primary
    ..indicatorColor = Colors.white
    ..textColor = Colors.white
    ..maskColor = primary
    ..userInteractions = false
    ..dismissOnTap = false;

  Locale? locale = await sharedPref.readString('locale') == 'hi'
      ?  const Locale('hi', 'IN')
      : const Locale('en', 'US');

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.white, // background color
    statusBarIconBrightness: Brightness.dark, // Android icons dark
    statusBarBrightness: Brightness.light, // iOS status bar text dark
    systemNavigationBarColor: Colors.white, // optional - bottom nav bar white
    systemNavigationBarIconBrightness: Brightness.dark,
  ));


  runApp(MyApp(locale: locale));
}

class MyApp extends StatelessWidget {
  final Locale? locale;

  MyApp({this.locale});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return GetMaterialApp(

            // Your translations
            locale: locale ?? const Locale('en', 'US'),
            // Default locale (English)
            fallbackLocale: const Locale('en', 'US'),
            debugShowCheckedModeBanner: false,
            title: 'Sainik Suvidha',
            theme: ThemeData(
                colorScheme: ColorScheme.fromSeed(
                  seedColor: Colors.white,
                  brightness: Brightness.dark,
                ),
                useMaterial3: true,
                brightness: Brightness.dark,
                fontFamily: 'Outfit'),
            //home: const WelcomeScreen(),
            home: const Screen1(),
            builder: EasyLoading.init(),
          );
        });
  }
}
