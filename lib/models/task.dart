import 'package:flutter/material.dart';

class Task {
  final IconData icon;
  final String title;
  final String desc;
  final String priority;
  final String time;

  Task({
    required this.icon,
    required this.title,
    required this.desc,
    required this.priority,
    required this.time,
  });
}