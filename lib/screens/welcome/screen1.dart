import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tax/helper/colors.dart';
import 'package:tax/screens/appsetup/login_screen.dart';
import 'package:tax/widgets/custom_widgets.dart';

import 'recent_work_screen.dart';

class Screen1 extends StatelessWidget {
  const Screen1({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<String> imageUrls = [
      'https://stonexhomes.co.nz/wp-content/uploads/2025/09/LT-03-scaled.jpg',
      'https://stonexhomes.co.nz/wp-content/uploads/2025/04/kw01-scaled.jpg',
      'https://stonexhomes.co.nz/wp-content/uploads/2025/07/bb01-scaled.jpg',
      'https://stonexhomes.co.nz/wp-content/uploads/2025/01/WhatsApp-Image-2025-05-23-at-8.52.36-AM.jpeg',
      'https://stonexhomes.co.nz/wp-content/uploads/2025/04/gso20.png',
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          // padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            children: [
              // Logo

              Image.asset(
                'assets/images/stonex-s.png',
                width: 70,
              ),

              /// Icon(Icons.house_rounded, size: 60, color: primary),
              const SizedBox(height: 12),

              // Company name & tagline
              textView("STONEX HOMES",
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                  alignment: Alignment.center),
              const SizedBox(height: 4),
              textView("Building the Future, Today.",
                  fontSize: 14,
                  color: Colors.grey,
                  alignment: Alignment.center),
              const SizedBox(height: 24),

              // Carousel
              CarouselSlider(
                options: CarouselOptions(
                  height: 400.0,
                  autoPlay: true,
                  enlargeCenterPage: false,
                  aspectRatio: 16 / 9,
                ),
                items: imageUrls.map((url) {
                  return Builder(
                    builder: (BuildContext context) {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(0),
                        child: CachedNetworkImage(
                            imageUrl: url, fit: BoxFit.cover, width: 1000),
                      );
                    },
                  );
                }).toList(),
              ),

              const SizedBox(height: 24),

              // Description
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Column(
                  children: [
                    textView(
                        "Discover quality craftsmanship and complete transparency for your next project",
                        textAlign: TextAlign.center,
                        fontSize: 15,
                        height: 1.4),

                    const SizedBox(height: 24),

                    // Explore button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        onPressed: () {
                          Get.to(() => RecentWorkScreen());
                        },
                        child: textView("Explore Our Portfolio",
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                            alignment: Alignment.center),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Login link
                    TextButton(
                      onPressed: () {
                        Get.to(()=>LoginScreen(calledFrom: '',));
                      },
                      child: textView("I'm a Current Client (Login)",
                          color: Colors.grey,
                          needUnderLine: true,
                          alignment: Alignment.center),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
