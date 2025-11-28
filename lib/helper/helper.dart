import 'dart:io';
import 'dart:math';
import 'dart:ui';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

int getRandomNumber() {
  var r = Random();
  return r.nextInt(100000);
}

enum DateType {
  DATE_SLASH,
  DATE_TIME_SLASH,
  DATE_TIME_AM_SLASH,
  DATE_TIME_24_SLASH,
  DATE_HYPHEN,
  DATE_TIME_HYPHEN,
  DATE_TIME_AM_HYPHEN,
  DATE_TIME_24_HYPHEN,
  DATETIME24,
  DD_MMM_YYYY,
  DD_MMMM_YYYY,
  DD_MMMM_YYYY_HH_MM_SS,
  DD_MM_YY_HH_MM_SS,
  hh_MM_A,
  UNIX
}

class MyDateUtils {
  static dynamic getCurrentDateTime({var dateTime, DateType? dateType}) {
    String format = 'dd-MM-yyyy';
    if (dateType == DateType.DATETIME24) {
      format = 'dd/MM/yyyy hh:mm:ssa';
    } else if (dateType == DateType.UNIX) {
      return DateTime.now().millisecondsSinceEpoch;
    } else if (dateType == DateType.DD_MMM_YYYY) {
      format = 'dd MMM yyyy';
    } else if (dateType == DateType.DD_MMMM_YYYY) {
      format = 'dd MMMM yyyy';
    } else if (dateType == DateType.hh_MM_A) {
      format = 'hh:mma';
    } else if (dateType == DateType.DD_MMMM_YYYY_HH_MM_SS) {
      format = 'dd MMMM yyyy hh:mm:ssa';
    } else if (dateType == DateType.DD_MM_YY_HH_MM_SS) {
      format = 'dd MMM, yy hh:mma';
    }

    var date;
    if (dateTime == null) {
      date = DateTime.now();
    } else {
      date = dateTime;
    }

    var formatter = DateFormat(format);
    return formatter.format(date);
  }
}
extension HexColor on Color {
  /// String is in the format "aabbcc" or "ffaabbcc" with an optional leading "#".
  static Color fromHex(String hexString) {
    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
    buffer.write(hexString.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }

  /// Prefixes a hash sign if [leadingHashSign] is set to `true` (default is `true`).
  String toHex({bool leadingHashSign = true}) => '${leadingHashSign ? '#' : ''}'
      '${alpha.toRadixString(16).padLeft(2, '0')}'
      '${red.toRadixString(16).padLeft(2, '0')}'
      '${green.toRadixString(16).padLeft(2, '0')}'
      '${blue.toRadixString(16).padLeft(2, '0')}';
}
void launchWhatsApp({
  required String phone,
  required String message,
}) async {
/*intent.Intent()
      ..setAction(act.Action.ACTION_VIEW)
      ..setData(Uri.parse("http://api.whatsapp.com/send?phone=" +
          "+91" +
          phone +
          "&text=" +
          message))
      ..putExtra(ext.Extra.EXTRA_PACKAGE_NAME, "com.whatsapp.w4b")
      ..startActivity().catchError((e) => print(e));*/

  var whatsappUrl = "whatsapp://send?phone=$phone&text=$message";
  var whatappURL_ios = "https://wa.me/$phone?text=${Uri.parse("hello")}";

  if (Platform.isIOS) {
// for iOS phone only
    if (await canLaunchUrl(Uri.parse(whatappURL_ios))) {
      //await launch(whatappURL_ios, forceSafariVC: false);
    } else {
      Fluttertoast.showToast(msg: "Whatsapp not installed !");
    }
  } else {
// android , web
    if (await canLaunch(whatsappUrl)) {
      await launch(whatsappUrl);
    } else {
      Fluttertoast.showToast(msg: "Whatsapp not installed !");
    }
  }

/*WhatsAppUnilink(
      phoneNumber: phone,
      text: message,
    );*/
}
String removeHtmlTags(String htmlString) {
  final regex = RegExp(r'<[^>]*>', multiLine: true, caseSensitive: false);
  return htmlString.replaceAll(regex, '');
}

Future<void> launchCall(String phone) async {
  final uri = Uri(scheme: 'tel', path: phone);
  if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
    throw Exception('Could not launch $uri');
  }
}

Future<void> launchEmail({
  required String to,
  String? subject,
  String? body,
}) async {
  final uri = Uri(
    scheme: 'mailto',
    path: to,
    queryParameters: {
      if (subject != null && subject.isNotEmpty) 'subject': subject,
      if (body != null && body.isNotEmpty) 'body': body,
    },
  );
  if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
    throw Exception('Could not launch $uri');
  }
}