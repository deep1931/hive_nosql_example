import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:tax/helper/global.dart';
import 'package:tax/widgets/custom_widgets.dart';

import '../tasks/full_screen_image_preview.dart';


class DocumentScreen extends StatelessWidget {
  final List<dynamic> taskData;

  const DocumentScreen({Key? key, required this.taskData}) : super(key: key);

  // Extract all image URLs from the task data
  List<String> get allImageUrls {
    List<String> images = [];
    for (var task in taskData) {
      if (task['image_name'] != null && task['image_name'] is List) {
        images.addAll((task['image_name'] as List).cast<String>());
      }
    }

    return images;
  }

  @override
  Widget build(BuildContext context) {
    final images = allImageUrls;

    if (images.isEmpty) {
      return Center(child: Text('No attachments found'));
    }

    return Scaffold(
      appBar: getAppBar(context, 'Documents'),
      body: GridView.builder(
      
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, // 3 images per row
          crossAxisSpacing: 0,
          mainAxisSpacing: 0,
          childAspectRatio: 1, // Square images
        ),
        itemCount: images.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => FullScreenImageViewer(
                      images: images,
                      initialIndex: index,
                    ),
                  ));
            },
            child: ClipRRect(
      
              child: CachedNetworkImage(
                imageUrl: _getImageUrl(images[index]),
                // Replace with your base URL if needed
                fit: BoxFit.cover,
                placeholder: (context, child) {
                  return Center(
                    child: CircularProgressIndicator(),
                  );
                },
                errorWidget: (context, error, stackTrace) =>
                    Icon(Icons.broken_image),
              ),
            ),
          );
        },
      ),
    );
  }

  String _getImageUrl(String path) {
    // Add your base URL here if images are not complete URLs
    return SERVER+path;
  }
}
