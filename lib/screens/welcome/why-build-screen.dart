import 'package:flutter/material.dart';
import 'package:flutter_icons/flutter_icons.dart';
import 'package:get/get.dart';
import 'package:tax/helper/colors.dart';
import 'package:tax/widgets/custom_widgets.dart';

import 'inquiry-form-screen.dart';

class WhyBuildScreen extends StatelessWidget {
  const WhyBuildScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> features = [
      {
        'icon': Icons.access_time_filled,
        'title': 'Real-Time Progress Updates',
        'description':
            'Unlike traditional builders, we give you 24/7 access to your home’s status via this app, from foundation to finish.'
      },
      {
        'icon': FlutterIcons.shield_ent,
        'title': 'Craftsmanship Guaranteed',
        'description':
            'We use only premium materials and contractors, backed by a five-year structural warranty.'
      },
      {
        'icon': FlutterIcons.handshake_faw5s,
        'title': 'Design-Build Partnership',
        'description':
            'From initial blueprints to your final walk-through, our team guides you every step of the way.'
      },
      {
        'icon': Icons.price_check,
        'title': 'Fixed-Price Guarantee',
        'description':
        'Avoid unexpected costs. We provide a comprehensive, transparent price from the start, ensuring your project stays on budget with no hidden fees or last-minute surprises.'
      },

    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10),
              textView('Why Build with\nStonex Homes?',
                  textAlign: TextAlign.center,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                  height: 1.3,
                  alignment: Alignment.center),
              const SizedBox(height: 24),
              Expanded(
                child: ListView.separated(
                  itemCount: features.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    final item = features[index];
                    return _buildFeatureCard(
                      icon: item['icon'],
                      title: item['title'],
                      description: item['description'],
                    );
                  },
                ),
              ),
              const SizedBox(height: 10),
              _buildBottomButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: primary, size: 35),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                textView(
                  title,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
                const SizedBox(height: 6),
                textView(
                  description,
                  fontSize: 16,
                  height: 1.4,
                  color: Colors.black54,
                  maxLines: 4
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomButton() {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
      ),
      onPressed: () {
        Get.to(()=>InquiryFormScreen());
      },
      child: textView('Start My Project Inquiry',
          color: Colors.white,
          fontSize: 15,
          fontWeight: FontWeight.w500,
          alignment: Alignment.center),
    );
  }
}
