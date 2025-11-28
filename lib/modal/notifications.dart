import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'notifications.g.dart';

@HiveType(typeId: 10)
@JsonSerializable()
class NotificationModel {
  @HiveField(0)
  Map<String, dynamic> data;
  @HiveField(1)
  String stamp;


  NotificationModel({required this.data,required this.stamp});

  factory NotificationModel.fromJson(Map<String, dynamic> srcJson) =>
      _$NotificationModelFromJson(srcJson);

  Map<String, dynamic> toJson() => _$NotificationModelToJson(this);
}
