import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:tax/screens/appsetup/login_screen.dart';


class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark
        //color set to transperent or set your own color
        ));
    init();
  }

  init() async {
    //  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

    Future.delayed(const Duration(seconds: 4)).then((value) async {
      //print('i am init');

      /*var user = await sharedPref.readBool(SharedPrefKeys.LOGGED_IN);
      if (user == null || !user) {
        */ /*if (await sharedPref.readBool(SharedPrefKeys.FIRST_TIME) == null ||
            await sharedPref.readBool(SharedPrefKeys.FIRST_TIME)) {
          Get.off(() => WalkThroughScreen());
        } else {
          Get.off(() => const LoginScreen());
        }*/ /*
        Get.off(() => const LoginScreen());
      } else {
        // print('login done :${user.toString()}');
        Get.off(() => const HomeScreen());
      }*/
      Get.off(() => const LoginScreen(
            calledFrom: 'welcome',
          ));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Image.asset("assets/images/splash.gif", fit: BoxFit.cover,height: Get.height,),
    );
  }

  @override
  void dispose() {
    // SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }
}
