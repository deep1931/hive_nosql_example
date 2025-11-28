import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tax/helper/colors.dart';
import 'package:tax/helper/helper.dart';

import '../../controller/login_controller.dart';
import '../../helper/global.dart';
import '../../widgets/custom_widgets.dart';
import 'attachment_tab.dart';

class TasksScreen extends StatefulWidget {
  final String milestoneId;

  final String projectId;

  const TasksScreen(
      {Key? key, required this.milestoneId, required this.projectId});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  @override
  Widget build(BuildContext context) {
    final content = DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: getAppBar(context, 'Tasks'),
        body: FutureBuilder<Map<String, dynamic>?>(
            future:
                loginController.getTasks(widget.milestoneId, widget.projectId),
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

              return Column(
                children: [
                  Container(
                    color: primary,
                    child: TabBar(
                      labelColor: Colors.white,
                      unselectedLabelColor: Colors.white.withOpacity(0.5),
                      indicatorColor: Colors.white,
                      tabs: [
                        Tab(text: 'Tasks'),
                        Tab(text: 'Attachments'),
                      ],
                    ),
                  ),
                  // Tab content
                  Expanded(
                    child: TabBarView(
                      children: [
                        taskTabs(milestones),
                        AttachmentsTab(taskData: milestones[DATA]),
                      ],
                    ),
                  ),
                ],
              );
            }),
      ),
    );

    return content;
  }

  taskTabs(milestones) {
    return _buildMilestonesList(milestones[DATA]);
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
              onTap: () {},
              child: Card(
                color: milestone['status_name'] == 'Default' ||
                        milestone['status_name'] == 'Open'
                    ? Colors.white
                    : Colors.green.withValues(alpha: 0.3),
                margin: const EdgeInsets.all(8.0),
                child: ListTile(
                  title: textView(milestone['title'],
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 16),
                  subtitle: Column(
                    children: [
                      textView(removeHtmlTags(milestone['description']),
                          color: Colors.black54, fontSize: 14),
                      /*vSpace(8),
                      if(milestone['remarks']!=null)
                      textView('Remarks: ${removeHtmlTags(milestone['remarks'])}', color: primary,fontSize: 14),*/
                    ],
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
