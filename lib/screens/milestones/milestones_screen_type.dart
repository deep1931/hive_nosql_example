import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tax/helper/helper.dart';
import 'package:tax/screens/milestones/milestones_screen.dart';
import 'package:tax/screens/tasks/tasks_screen.dart';

import '../../controller/login_controller.dart';
import '../../helper/global.dart';
import '../../widgets/custom_widgets.dart';

class MilestonesTypeScreen extends StatefulWidget {
  final int projectId;

  const MilestonesTypeScreen({Key? key, required this.projectId});

  @override
  State<MilestonesTypeScreen> createState() => _MilestonesTypeScreenState();
}

class _MilestonesTypeScreenState extends State<MilestonesTypeScreen> {
  @override
  Widget build(BuildContext context) {
    final content = Scaffold(
        backgroundColor: Colors.white,
        appBar: getAppBar(context, 'Milestones'),
        body: FutureBuilder<Map<String, dynamic>?>(
          future: loginController.getMilestoneTypes('${widget.projectId}'),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            } else if (snapshot.hasError) {
              return Center(
                child: Text('Error: ${snapshot.error}'),
              );
            } else if (!snapshot.hasData || snapshot.data == null) {
              return const Center(
                child: Text('No data available.'),
              );
            }

            final milestones = snapshot.data!;

            return _buildMilestonesList(milestones[DATA]);
          },
        ));

    return content;
  }

  Widget _buildMilestonesList(milestones) {
    if (milestones.isEmpty) {
      return const Center(child: Text('No milestones found'));
    }

    return RefreshIndicator(
      onRefresh: () async {},
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.9,
        child: ListView.builder(
          itemCount: milestones.length,
          itemBuilder: (context, index) {
            final milestone = milestones[index];
            return InkWell(
              onTap: () {
                Get.to(() => MilestonesScreen(
                    mileStoneId:
                    '${milestones[index]['milestone_type_id']}',
                    projectId: '${milestones[index]['project_id']}'));
              },
              child: Card(
                color: Colors.white,
                margin: const EdgeInsets.all(8.0),
                child: ListTile(
                  title: textView(milestone['milestone_type_name'],
                      color: Colors.black),
                  //subtitle: textView(removeHtmlTags(milestone['description']??''), color: Colors.black),
                  trailing: IconButton(
                    icon: const Icon(
                      Icons.arrow_forward,
                      color: Colors.black,
                    ),
                    onPressed: () {
                      /*Get.to(() => TasksScreen(
                          milestoneId:
                              '${milestones[index]['milestone_new_id']}',
                          projectId: '${widget.projectId}'));*/

                      Get.to(() => MilestonesScreen(
                          mileStoneId:
                              '${milestones[index]['milestone_type_id']}',
                          projectId: '${milestones[index]['project_id']}'));
                    },
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
