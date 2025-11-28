import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tax/helper/colors.dart';
import 'package:tax/widgets/custom_widgets.dart';

import 'why-build-screen.dart';

class RecentWorkScreen extends StatefulWidget {
  const RecentWorkScreen({Key? key}) : super(key: key);

  @override
  State<RecentWorkScreen> createState() => _RecentWorkScreenState();
}

class _RecentWorkScreenState extends State<RecentWorkScreen> {
  int selectedIndex = 0;

  final List<String> categories = [
    'Residential Homes',
    'Renovations & Redo',
    'Commercial Projects',
  ];

  final List<Map<String, String>> properties = [
    {
      'image': 'https://stonexhomes.co.nz/wp-content/uploads/2022/06/02-1.jpg',
      'title': 'Twin Park Rise 3, Papakura',
      'subtitle': '5 Bedrooms House With Double Garage'
    },
    {
      'image': 'https://stonexhomes.co.nz/wp-content/uploads/2022/05/IMG-1.jpg',
      'title': 'Twin Parks Rise 2, Papakura',
      'subtitle': '4 Bedrooms House With Double Garage'
    },
    {
      'image': 'https://stonexhomes.co.nz/wp-content/uploads/2022/06/08.jpg',
      'title': 'Twin Park Rise, Papakura',
      'subtitle': '5 Bedrooms House With Double Garage'
    },
    {
      'image':
          'https://stonexhomes.co.nz/wp-content/uploads/2022/06/05-2-e1661984823787.jpg',
      'title': 'Twin Park Rise 4, Papakura',
      'subtitle': '5 Bedrooms House With Double Garage'
    },
    {
      'image': 'https://stonexhomes.co.nz/wp-content/uploads/2022/06/03-4.jpg',
      'title': 'Nola Dawn Avenue, Papakura',
      'subtitle': '5 Bedrooms Double Story House With Double Garage'
    },
    {
      'image':
          'https://stonexhomes.co.nz/wp-content/uploads/2024/04/nanleen_rise_1-transformed.jpeg',
      'title': 'Nanleen Rise, Manurewa',
      'subtitle': '5 Bedrooms Double Story House With Double Garage'
    },
    {
      'image':
          'https://stonexhomes.co.nz/wp-content/uploads/2023/05/003-OWRP.png',
      'title': 'Old Wairoa Road, Papakura',
      'subtitle':
          '4 Townhouses – 3 Bedrooms Double Story With Single Garage Each'
    },
    {
      'image':
          'https://stonexhomes.co.nz/wp-content/uploads/2022/05/Papaview-1.jpg',
      'title': 'Papaview Road, Papakura',
      'subtitle': '6 Bedrooms House With Double Garage'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10),
              textView('Our Recent Work',
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                  alignment: Alignment.center),
              const SizedBox(height: 16),
              _buildCategoryTabs(),
              const SizedBox(height: 16),
              Expanded(child: _buildPropertyGrid()),
              const SizedBox(height: 10),
              _buildBottomButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryTabs() {
    return SizedBox(
      width: Get.width,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(categories.length, (index) {
          final isSelected = selectedIndex == index;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: GestureDetector(
              onTap: () => setState(() => selectedIndex = index),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  //color: isSelected ? primary : Colors.grey[200],
                  color: primary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: textView(categories[index],
                    //color: isSelected ? Colors.white : Colors.black87,
                    color: Colors.white,
                    fontWeight:
                        isSelected ? FontWeight.w600 : FontWeight.normal,
                    fontSize: 10),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildPropertyGrid() {
    return GridView.builder(
      itemCount: properties.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.9,
      ),
      itemBuilder: (context, index) {
        final item = properties[index];
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(12)),
                child: CachedNetworkImage(
                  imageUrl: item['image']!,
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                child: textView(
                  item['title']!,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                child: textView(
                  item['subtitle']!,
                  fontSize: 12,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBottomButton() {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        minimumSize: const Size(double.infinity, 48),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
      onPressed: () {
        Get.to(() => WhyBuildScreen());
      },
      child: textView(
        'Ready to See How We Build?',
        color: Colors.white,
        fontSize: 15,
        alignment: Alignment.center,
      ),
    );
  }
}
