import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_icons/flutter_icons.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tax/helper/colors.dart';
import 'package:tax/helper/global.dart';

import '../helper/helper.dart';

Widget textView(String text,
    {double fontSize = 15,
    var color = Colors.black87,
    FontWeight fontWeight = FontWeight.normal,
    FontStyle fontStyle = FontStyle.normal,
    Alignment alignment = Alignment.centerLeft,
    int maxLines = 2,
    bool multiLine = true,
    var textOverflow = TextOverflow.ellipsis,
    var textAlign = TextAlign.left,
    var textDirection = TextDirection.ltr,
    var height = 1.2,
    var wordSpacing = 1,
    var letterSpacing = 1,
    bool needLineThrough = false,
    bool needUnderLine = false,
    needFancyFont = false}) {
  return Align(
    child: Text(
      text,
      style: needFancyFont
          ? TextStyle(
              decoration: needLineThrough
                  ? TextDecoration.lineThrough
                  : needUnderLine
                      ? TextDecoration.underline
                      : TextDecoration.none,
              color: color,
              wordSpacing: wordSpacing,
              letterSpacing: letterSpacing,
              fontWeight: fontWeight,
              fontSize: fontSize,
              fontStyle: fontStyle,
              height: height)
          : TextStyle(
              decoration: needLineThrough
                  ? TextDecoration.lineThrough
                  : needUnderLine
                      ? TextDecoration.underline
                      : TextDecoration.none,
              color: color,
              fontWeight: fontWeight,
              decorationColor: color,
              fontSize: fontSize,
              height: height),
      overflow: textOverflow,
      maxLines: maxLines == 0 ? null : maxLines,
//softWrap: true,
      textAlign: textAlign,
      textDirection: textDirection,
    ),
    alignment: alignment,
  );
}

Widget textField(
    {required title,
    required controller,
    required onChange,
    maxLines = 1,
    maxLen = 30,
    hint = '',
    enable = true,
    obscureText = false,
    isNumber = false,
    isEmail = false,
    isText = true,
    isCaps = false,
    labelColor = Colors.black87,
    textColor = Colors.black87,
    borderColor = Colors.black45,
    foucusBorderColor = Colors.black,
    needSuffixIcon = false,
    cursorColor = Colors.blueGrey,
    required Function onSuffixIconTap}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      textView(title, fontWeight: FontWeight.bold, color: labelColor),
      vSpace(4),
      TextField(
        cursorColor: cursorColor,
        controller: controller,
        onChanged: (value) {
          onChange(value);
        },
        enabled: enable,
        maxLines: maxLines,
        maxLength: maxLen,
        obscureText: obscureText,
        keyboardType: isNumber
            ? TextInputType.number
            : isEmail
                ? TextInputType.emailAddress
                : TextInputType.text,
        /*inputFormatters: <TextInputFormatter>[
          FilteringTextInputFormatter.allow(isNumber
              ? RegExp(r'[0-9]')
              : isEmail
                  ? RegExp("[a-zA-Z0-9.@_]")
                  : RegExp("[a-zA-Z0-9.@_-]")),
        ],*/
        /*inputFormatters: [
          UpperCaseTextFormatter():
        ],*/
        inputFormatters: [
          TextCapitalizationFormatter(isCaps
              ? TextCapitalization.characters
              : isEmail
                  ? TextCapitalization.none
                  : TextCapitalization.words),
        ],
        decoration: InputDecoration(
            counterText: '',
            hintText: hint,
            isDense: true,
            enabledBorder:
                OutlineInputBorder(borderSide: BorderSide(color: borderColor)),
            focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: foucusBorderColor)),
            suffixIcon: IconButton(
              icon: Icon(
                Icons.person_add_alt_rounded,
                color: needSuffixIcon ? accentColor : Colors.transparent,
                size: 30.sp,
              ),
              onPressed: () async {
                if (needSuffixIcon) {

                }
              },
            )),
        style: TextStyle(color: textColor),
      ),
    ],
  );
}

vSpace(height) {
  return SizedBox(
    height: height.toDouble(),
  );
}

hSpace(width) {
  return SizedBox(
    width: width.toDouble(),
  );
}

AppBar getAppBar(BuildContext context, String title,
    {List<Widget>? action,
    var color = const Color(0xff143B77),
    titleColor: Colors.white,
    requireBackButton = true,
    needChat = true}) {
  title = 'Back'.tr;

  action ??= [];
  needChat
      ? action.add(IconButton(
          onPressed: () {

          },
          icon: const Icon(
            Icons.mark_unread_chat_alt,
            color: Colors.white,
          )))
      : Container();

  return AppBar(
    backgroundColor: color,
    elevation: 0,
    leadingWidth: 0,
    centerTitle: false,
    automaticallyImplyLeading: false,
    title: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        //    requireBackButton ? backButton(context, titleColor) : Container(),
        backButton(context, titleColor),
        Padding(
          padding: EdgeInsets.only(bottom: 2.sp),
          child: textView(title,
              alignment: Alignment.centerLeft, color: titleColor),
        ),
      ],
    ),
    actions: action,
  );
}

Widget backButton(BuildContext context, var color) {
  return InkWell(
    onTap: () {
      Navigator.pop(context);
    },
    child: Container(
      padding: EdgeInsets.symmetric(horizontal: 0.sp),
      child: Row(
        children: <Widget>[
          Icon(
            Icons.arrow_back_ios,
            color: color,
            size: 16.sp,
          ),
        ],
      ),
    ),
  );
}

Widget submitButton(BuildContext context, String title, Function onSubmitClick,
    {width = 200, alignment, borderRadius = 5, icon, fontSize = 18.0}) {
  return InkWell(
    onTap: () async {
      onSubmitClick();
    },
    child: Align(
      alignment: alignment ?? Alignment.center,
      child: Container(
          width: width.toDouble() ?? MediaQuery.of(context).size.width,
          height: 45.h,
          padding: EdgeInsets.symmetric(vertical: 8.sp),
          decoration: BoxDecoration(
            color: facebookColor,
            borderRadius:
                BorderRadius.all(Radius.circular(borderRadius.toDouble())),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  color: Colors.white,
                ),
                hSpace(5.sp)
              ],
              Padding(
                padding: EdgeInsets.only(top: 0.sp),
                child: textView(title,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: fontSize),
              ),
            ],
          )),
    ),
  );
}

AppBar getAppBarHome(BuildContext context, String title,
    {List<Widget>? action,
    var color = Colors.white,
    titleColor: Colors.black87,
    requireBackButton = true}) {
  return AppBar(
    leadingWidth: requireBackButton ? 50 : 0,
    leading: requireBackButton ? backButton(context, titleColor) : Container(),
    backgroundColor: color,
    elevation: 0,
    centerTitle: true,
    title: Image.asset(
      LOGO,
      height: 60,
    ),
    actions: action,
  );
}

Widget myCard(
    {required radius,
    required child,
    margin = EdgeInsets.zero,
    elevation = 1}) {
  return Card(
      color: Colors.white,
      margin: margin,
      elevation: elevation.toDouble(),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius.toDouble()),
      ),
      child: child);
}

circularProgressBar({color = Colors.green, width = 2.0}) {
  /*return CircularProgressIndicator(
    valueColor: AlwaysStoppedAnimation<Color>(color),
    strokeWidth: width,
  );*/

  return Container(
      height: 120,
      width: 150,
      margin: EdgeInsets.only(top: 100),
      decoration: BoxDecoration(
        color: primary,
        borderRadius: BorderRadius.circular(7),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/loader-ani.gif',
            height: 40,
          ),
          vSpace(10),
          textView('Please wait...'.tr,
              color: Colors.white, alignment: Alignment.center, fontSize: 16),
        ],
      ));
}

class TextCapitalizationFormatter extends TextInputFormatter {
  final TextCapitalization capitalization;

  TextCapitalizationFormatter(this.capitalization);

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    String text = '';

    switch (capitalization) {
      case TextCapitalization.words:
        text = capitalizeFirstofEach(newValue.text);
        break;
      case TextCapitalization.sentences:
        List<String> sentences = newValue.text.split('.');
        for (int i = 0; i < sentences.length; i++) {
          sentences[i] = inCaps(sentences[i]);
          //  print(sentences[i]);
        }
        text = sentences.join('.');
        break;
      case TextCapitalization.characters:
        text = allInCaps(newValue.text);
        break;
      case TextCapitalization.none:
        text = newValue.text;
        break;
    }

    return TextEditingValue(
      text: text,
      selection: newValue.selection,
    );
  }

  /// 'Hello world'
  static String inCaps(String text) {
    if (text.isEmpty) {
      return text;
    }
    String result = '';
    for (int i = 0; i < text.length; i++) {
      if (text[i] != ' ') {
        result += '${text[i].toUpperCase()}${text.substring(i + 1)}';
        break;
      } else {
        result += text[i];
      }
    }
    return result;
  }

  /// 'HELLO WORLD'
  static String allInCaps(String text) => text.toUpperCase();

  /// 'Hello World'
  static String capitalizeFirstofEach(String text) => text
      .replaceAll(RegExp(' +'), ' ')
      .split(" ")
      .map((str) => inCaps(str))
      .join(" ");
}

Widget getBottomSheetWidget(
    {required title, required textValue, required Function onTap}) {
  return Column(
    children: [
      textView(title,
          fontWeight: FontWeight.bold,
          fontSize: 15,
          alignment: Alignment.centerLeft),
      InkWell(
        onTap: () {
          FocusManager.instance.primaryFocus?.unfocus();

          onTap();
        },
        child: Container(
          margin: const EdgeInsets.only(top: 5),
          height: 49.sp,
          decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.black45),
              borderRadius: BorderRadius.circular(5)),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 7.h),
            child: textView(
              textValue,
              alignment: Alignment.centerLeft,
              textAlign: TextAlign.left,
            ),
          ),
        ),
      ),
    ],
  );
}

getBottomSheet({required List list, required onItemSelected(index), type = 0}) {
  //print(list);
  Get.bottomSheet(
      Container(
        height: list.length == 1
            ? 80
            : list.length == 2
                ? 120.sp
                : list.length == 4
                    ? 220.sp
                    : 300.sp,
        margin: EdgeInsets.only(top: 3.h),
        child: ScrollConfiguration(
          behavior: const MaterialScrollBehavior().copyWith(overscroll: false),
          child: ListView.separated(
            itemCount: list.length,
            itemBuilder: (context, index) {
              return InkWell(
                  onTap: () {
                    FocusManager.instance.primaryFocus?.unfocus();

                    onItemSelected(index);
                    Get.back();
                  },
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: 15.sp, vertical: 10.sp),
                    child: list.length > 3
                        ? type == 1
                            ? textView(
                                list[index][STATE_NAME] ??
                                    list[index][DISTRICT_NAME] ??
                                    list[index]['Name'] +
                                        "(${list[index]['BranchType']})",
                                fontSize: 16.sp,
                                color: Colors.black87)
                            : textView((list[index]['name'] != null ||
                                    list[index]['Name'] != null)
                                ? list[index]['Name'] ?? list[index]['name']
                                : list[index])
                        : textView(
                            list[index]['Name'] ??
                                list[index]['name'] ??
                                list[index],
                            fontSize: 16.sp,
                            color: Colors.black87),
                  ));
            },
            separatorBuilder: (BuildContext context, int index) {
              return Divider();
            },
          ),
        ),
      ),
      elevation: 20.0.h,
      enableDrag: false,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(10.0),
        topRight: Radius.circular(10.0),
      )));
}


getPhotoOptionsBottomSheet(
    {required List list, required onItemSelected(index)}) {
  Get.bottomSheet(
      Container(
        height: 80.sp,
        width: Get.width,
        margin: EdgeInsets.only(top: 23.h),
        child: ScrollConfiguration(
          behavior: const MaterialScrollBehavior().copyWith(overscroll: false),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 25.sp, vertical: 10.sp),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                InkWell(
                  onTap: () {
                    onItemSelected(0);
                    Get.back();
                  },
                  child: Column(
                    children: [
                      const Icon(
                        Icons.camera_alt,
                        color: Colors.blueGrey,
                      ),
                      vSpace(5.sp),
                      textView(list[0]),
                    ],
                  ),
                ),
                InkWell(
                  onTap: () {
                    onItemSelected(1);
                    Get.back();
                  },
                  child: Column(
                    children: [
                      const Icon(
                        Icons.image,
                        color: Colors.blueGrey,
                      ),
                      vSpace(5.sp),
                      textView(list[1]),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      elevation: 20.0.h,
      enableDrag: false,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(10.0),
        topRight: Radius.circular(10.0),
      )));
}

getWhatsappButton() {
  return Positioned(
    bottom: 50,
    right: 10,
    child: FloatingActionButton(
      shape: CircleBorder(),
      onPressed: () {
        launchWhatsApp(phone: '+916266662425', message: 'Hi');
      },
      child: Icon(
        FlutterIcons.whatsapp_faw,
        size: 35.sp,
      ),
      backgroundColor: whatsappColor,
    ),
  );
}
