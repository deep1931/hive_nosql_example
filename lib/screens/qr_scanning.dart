import 'package:flutter/material.dart';
import 'package:tax/widgets/custom_widgets.dart';

class QrScanningScreen extends StatefulWidget {
  const QrScanningScreen({Key? key}) : super(key: key);

  @override
  _QrScanningScreenState createState() => _QrScanningScreenState();
}

class _QrScanningScreenState extends State<QrScanningScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: getAppBar(context, 'Scan & Pay'),
      body: Container(
        margin: const EdgeInsets.symmetric(vertical: 130),
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Image.asset('assets/images/upi.jpg'),
      ),
    );
  }
}
