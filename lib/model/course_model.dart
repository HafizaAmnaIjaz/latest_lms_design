import 'package:flutter/material.dart';

@immutable
class CourseModule {
  const CourseModule({
    required this.id,
    required this.title,
    required this.lessons,
  });

  final String id;
  final String title;
  final List<String> lessons;
}

@immutable
class CourseModel {
  const CourseModel({
    required this.id,
    required this.name,
    required this.category,
    required this.trainer,
    required this.trainerInitials,
    required this.duration,
    required this.batch,
    required this.time,
    required this.description,
    required this.modules,
    required this.totalLessons,
    required this.completedLessons,
    required this.enrolled,
    this.roll = '',
    this.nextLesson = '',
    this.coverIcon = Icons.menu_book_rounded,
  });

  final String id;
  final String name;
  final String category;
  final String trainer;
  final String trainerInitials;
  final String duration;
  final String batch;
  final String time;
  final String description;
  final List<CourseModule> modules;
  final int totalLessons;
  final int completedLessons;
  final bool enrolled;
  final String roll;
  final String nextLesson;
  final IconData coverIcon;

  int get progressPercent =>
      totalLessons == 0 ? 0 : ((completedLessons / totalLessons) * 100).round();

  String get statusLabel {
    if (completedLessons >= totalLessons && totalLessons > 0) return 'Completed';
    if (completedLessons > 0) return 'In progress';
    return 'Not started';
  }

  CourseModel copyWith({int? completedLessons}) {
    return CourseModel(
      id: id,
      name: name,
      category: category,
      trainer: trainer,
      trainerInitials: trainerInitials,
      duration: duration,
      batch: batch,
      time: time,
      description: description,
      modules: modules,
      totalLessons: totalLessons,
      completedLessons: completedLessons ?? this.completedLessons,
      enrolled: enrolled,
      roll: roll,
      nextLesson: nextLesson,
      coverIcon: coverIcon,
    );
  }
}

@immutable
class NoticeItem {
  const NoticeItem({
    required this.type,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.tone,
  });

  final String type;
  final String title;
  final String subtitle;
  final IconData icon;
  final NoticeTone tone;
}

enum NoticeTone { info, warning, success, accent }
