import 'package:flutter/widgets.dart';

class AuttModel {
  final int userId;
  final String message;
  final bool status;

  AuttModel({
    required this.status,
    required this.userId,
    required this.message,
  });

  factory AuttModel.fromJson(Map<String, dynamic> json) {
    return AuttModel(
      userId: json["userId"],
      message: json["message"],
      status: json["status"],
    );
  }
}
