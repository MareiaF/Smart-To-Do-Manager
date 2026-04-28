import 'package:flutter/material.dart';

class Task {
  int? id;
  final String title; 
  final String description;
  final DateTime? data;
  final TimeOfDay? time;
   bool isDone;
  Task({
    this.id,
    required this.title,
    required this.description,
    this.data,
    this.time,
    this.isDone = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'date': data?.toIso8601String(),
      'time': time != null ? '${time!.hour}:${time!.minute}' : null,
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'],
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      data: map['date'] != null ? DateTime.parse(map['date']) : null,
      time: map['time'] != null ? _parseTime(map['time']) : null,
    );
  }

  static TimeOfDay _parseTime(String time) {
    final parts = time.split(':');
    return TimeOfDay(
      hour: int.parse(parts[0]),
      minute: int.parse(parts[1]),
    );
  }
}