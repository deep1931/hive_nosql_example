import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:tax/helper/colors.dart';
import 'package:tax/helper/helper.dart';
import 'package:tax/widgets/custom_widgets.dart';

import '../controller/page_view_holder.dart';
import '../helper/global.dart';
import '../modal/home_item_entity.dart';

class ChoosePlanItem extends StatelessWidget {
  final double index;
  final data;

  Function(int) onChoose;

  ChoosePlanItem({required this.index, required this.data,required this.onChoose});

  final optionsData = [
    {
      "color1": "#432371",
      "color2": "#805174",
      "title": "Redeem",
      "icon": "assets/images/redeem.png",
      "id": "1"
    },
    {
      "color1": "#43470B",
      "color2": "#767E20",
      "title": "Check Status",
      "icon": "assets/images/phone.png",
      "id": "1"
    },
    {
      "color1": "#074170",
      "color2": "#2F5B51",
      "title": "UPI Account",
      "icon": "assets/images/pay.png",
      "id": "1"
    },
    {
      "color1": "#1F0021",
      "color2": "#751006",
      "title": "Check History",
      "icon": "assets/images/history.png",
      "id": "1"
    },
    {
      "color1": "#09203F",
      "color2": "#517fa4",
      "title": "Price List",
      "icon": "assets/images/price-tag.png",
      "id": "1"
    },
    {
      "color1": "#764BA2",
      "color2": "#667EEA",
      "title": "Guarantee",
      "icon": "assets/images/guarantee.png",
      "id": "1"
    },
    {
      "color1": "#666600",
      "color2": "#4facfe",
      "title": "Company Profile",
      "icon": "assets/images/company.png",
      "id": "1"
    },
    {
      "color1": "#F09819",
      "color2": "#13547a",
      "title": "Brochure",
      "icon": "assets/images/brochure.png",
      "id": "1"
    }
  ];

  @override
  Widget build(BuildContext context) {
    double page = Provider.of<PageViewHolder>(context).page;
    double diff = index - page;
    double scaleValue = 1 + diff.abs() * 0.1;

    double gauss = exp(-(pow((diff.abs() - 0.5), 2) / 0.08));
    double distance = 32;

    return Transform(
      transform: Matrix4.identity()
        ..setEntry(3, 3, scaleValue)
        ..setEntry(0, 3, distance * gauss * diff.sign),
      alignment: FractionalOffset.center,
      child: Card(
        elevation: 8,
        margin: const EdgeInsets.symmetric(vertical: 16.0),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(32),
          ),
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.all(Radius.circular(32)),
          child: Container(
            child: Container(
              color: Colors.white,
              child: Stack(
                children: [
                  Container(
                    height: 150,
                    width: Get.width,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: <Color>[
                          HexColor.fromHex(
                              optionsData[index.toInt()]['color1']!),
                          HexColor.fromHex(
                              optionsData[index.toInt()]['color1']!),
                          HexColor.fromHex(
                              optionsData[index.toInt()]['color2']!),
                        ],
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      vSpace(30),
                      Transform.translate(
                        offset: Offset(distance * diff, 0),
                        child: textView(data[PACKAGE_NAME],
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            alignment: Alignment.center,
                            textAlign: TextAlign.center,
                            fontSize: 20),
                      ),
                      vSpace(10),
                      Transform.translate(
                        offset: Offset(distance * diff, 0),
                        child: textView('Price '.tr+'$RS_SYMBOL${data[PRICE]}',
                            fontSize: 23,
                            maxLines: 4,
                            fontWeight: FontWeight.bold,
                            color: Colors.amberAccent,
                            alignment: Alignment.center),
                      ),
                      hSpace(10),
                      Transform.translate(
                        offset: Offset(distance * diff, 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            textView('$RS_SYMBOL${data[PACKAGE_OLD_PRICE]}',
                                fontSize: 16,
                                maxLines: 4,
                                needLineThrough: true,
                                color: Colors.white.withOpacity(0.8),
                                textAlign: TextAlign.left),
                            hSpace(5),
                            textView('(${data[SAVE_PERCENTAGE]}% '+'Discount'.tr+')',
                                fontSize: 16,
                                maxLines: 4,
                                color: Colors.white.withOpacity(0.8),
                                textAlign: TextAlign.left),
                          ],
                        ),
                      ),
                      vSpace(50),
                      Expanded(
                        flex: 1,
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: SizedBox(
                              child: HtmlWidget(
                                data['content'],
                                textStyle: TextStyle(color: Colors.black),
                              ),
                            ),
                          ),
                        ),
                      ),
                      vSpace(7),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Container(
                          height: 40.0,
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.all(
                              Radius.circular(
                                19.0,
                              ),
                            ),
                            color: primary,
                          ),
                          child: TextButton(
                            onPressed: () {
                              onChoose(index.toInt());
                            },
                            child:  Text(
                              'Choose'.tr,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15.0,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 32.0,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  _getRandomColors() {
    final random = Random();
    return Color.fromRGBO(
        random.nextInt(256), random.nextInt(256), random.nextInt(256), 1);
  }
}
