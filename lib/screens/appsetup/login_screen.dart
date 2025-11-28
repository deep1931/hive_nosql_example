import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_statusbarcolor_ns/flutter_statusbarcolor_ns.dart';
import 'package:get/get.dart';
import 'package:tax/controller/login_controller.dart';
import 'package:tax/helper/global.dart';
import '../../widgets/custom_widgets.dart';
import '../../helper/colors.dart';
import '../../helper/shared_preferences.dart';
import '../in_app_webview.dart';

enum SupportState {
  unknown,
  supported,
  unsupported,
}

class LoginScreen extends StatefulWidget {
  final String calledFrom;

  const LoginScreen({Key? key, required this.calledFrom}) : super(key: key);

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  int _selectedIndex = 0;


  @override
  void initState() {
    super.initState();
    init();
  }

  init() async {
    loginController.isLoading.value = true;
    await Future.delayed(const Duration(seconds: 2));

    loginController.isLoading.value = false;
    user = await sharedPref.readString(SharedPrefKeys.USER_BOX);
    final loggedIn = await sharedPref.readBool(SharedPrefKeys.LOGGED_IN);

    if (widget.calledFrom == 'welcome' &&
        user != null &&
        user!.isNotEmpty &&
        loggedIn) {
      // Already logged in logic
    }
  }changeStatusColor(Color color) async {
    try {
      await FlutterStatusbarcolor.setStatusBarColor(color, animate: true);
      if (useWhiteForeground(color)) {
        FlutterStatusbarcolor.setStatusBarWhiteForeground(true);
        FlutterStatusbarcolor.setNavigationBarWhiteForeground(true);

      } else {
        FlutterStatusbarcolor.setStatusBarWhiteForeground(false);
        FlutterStatusbarcolor.setNavigationBarWhiteForeground(false);

      }
    } on PlatformException catch (e) {
      debugPrint(e.toString());
    }
  }

  final List<Widget> _screens = [
    Center(child: Text("Home Screen")),
    InAppWebViewScreen(url: 'https://stonexhomes.co.nz/sold-properties/'),
    InAppWebViewScreen(url: 'https://stonexhomes.co.nz/portfolio/'),
    InAppWebViewScreen(url: 'https://stonexhomes.co.nz/our-story/'),
  ];

  void _onTabTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Widget getCurrentScreen() {
    switch (_selectedIndex) {
      case 1:
        return InAppWebViewScreen(url: 'https://stonexhomes.co.nz/sold-properties/');
      case 2:
        return InAppWebViewScreen(url: 'https://stonexhomes.co.nz/portfolio/');
      case 3:
        return InAppWebViewScreen(url: 'https://stonexhomes.co.nz/our-story/');
      default:
        return buildLoginForm();
    }
  }
  Widget buildLoginForm() {
    changeStatusColor(Colors.transparent);
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30.sp),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset('assets/images/stonex-blue-logo.png', height: 250),
              textView('LOGIN'.tr,
                  fontSize: 24.sp,
                  textAlign: TextAlign.center,
                  fontWeight: FontWeight.bold),
              vSpace(20.sp),
              textView(
                'Please enter registered mobile number and password to login'.tr,
                fontSize: 15.sp,
                maxLines: 3,
              ),
              Column(
                children: [
                  vSpace(30.sp),
                  textField(
                    title: 'Email ID'.tr,
                    controller: loginController.emailController,
                    isEmail: true,
                    maxLen: 200,
                    labelColor: Colors.black87,
                    borderColor: Colors.black45,
                    cursorColor: Colors.black87,
                    textColor: Colors.black87,
                    foucusBorderColor: Colors.black87,
                    onChange: (text) {},
                    onSuffixIconTap: () {},
                  ),
                  vSpace(10.sp),
                  textField(
                    title: 'Password'.tr,
                    controller: loginController.passwordController,
                    maxLen: 100,
                    obscureText: true,
                    labelColor: Colors.black87,
                    borderColor: Colors.black45,
                    cursorColor: Colors.black87,
                    textColor: Colors.black87,
                    foucusBorderColor: Colors.black87,
                    onChange: (text) {},
                    onSuffixIconTap: () {},
                  ),
                  vSpace(35.sp),
                  submitButton(
                    context,
                    'LOGIN'.tr,
                        () => loginController.login(false),
                    width: Get.width,
                  ),
                  vSpace(40.sp),
                  InkWell(
                    onTap: () {
                      Get.to(() => InAppWebViewScreen(
                        url: 'https://stonexhomes.co.nz',
                      ));
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.sp),
                      child: textView(
                        'If you want to read $APP_NAME privacy policy, you can click on link'.tr,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.bold,
                        needUnderLine: true,
                        alignment: Alignment.center,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {

        if (_selectedIndex != 0) {
          setState(() {
            _selectedIndex = 0; // Go back to login screen
          });
          return false; // Prevent screen pop
        }
        return true;
      },child: Scaffold(
        backgroundColor: Colors.white,
        body: IndexedStack(
          index: _selectedIndex,
          children: [
            buildLoginForm(),
            InAppWebViewScreen(key: PageStorageKey('webview1'), url: 'https://stonexhomes.co.nz/sold-properties/'),
            InAppWebViewScreen(key: PageStorageKey('webview2'), url: 'https://stonexhomes.co.nz/portfolio/'),
            InAppWebViewScreen(key: PageStorageKey('webview3'), url: 'https://stonexhomes.co.nz/our-story/'),
          ],
        ),
       // bottomNavigationBar: customBottomNavBar(_selectedIndex, _onTabTapped),
      ),
    );
  }
}
Widget customBottomNavBar(int selectedIndex, Function(int) onTap) {
  final List<Map<String, dynamic>> navItems = [
    {'icon': Icons.home, 'label': 'Home'},
    {'icon': Icons.area_chart, 'label': 'Sold Properties'},
    {'icon': Icons.grid_view_rounded, 'label': 'Portfolio'},
    {'icon': Icons.person, 'label': 'About Us'},
  ];

  return Container(
    margin: const EdgeInsets.all(16),
    padding: const EdgeInsets.symmetric(vertical: 10),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(30),
      boxShadow: [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 10,
          offset: Offset(0, 4),
        ),
      ],
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: List.generate(navItems.length, (index) {
        final isSelected = selectedIndex == index;
        return GestureDetector(
          onTap: () => onTap(index),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.redAccent
                      : Colors.transparent,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  navItems[index]['icon'],
                  color: isSelected ? Colors.white : Colors.black87,
                  size: 24,
                ),
              ),
              SizedBox(height: 5),
              Text(
                navItems[index]['label'],
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        );
      }),
    ),
  );
}