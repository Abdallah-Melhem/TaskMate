import 'package:cloud_firestore/cloud_firestore.dart';

class TaskModel {
  final String id;
  final String userId;
  final String title;
  final String description;
  final String category;
  final String priority;
  final DateTime dueDate;
  final bool isCompleted;
  final DateTime createdAt;

  TaskModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.category,
    required this.priority,
    required this.dueDate,
    required this.isCompleted,
    required this.createdAt,
  });

  factory TaskModel.fromMap(String id, Map<String, dynamic> data) {
    final dueTimestamp = data['dueDate'];
    final createdTimestamp = data['createdAt'];
    return TaskModel(
      id: id,
      userId: (data['userId'] ?? '') as String,
      title: (data['title'] ?? '') as String,
      description: (data['description'] ?? '') as String,
      category: (data['category'] ?? 'Assignment') as String,
      priority: (data['priority'] ?? 'Medium') as String,
      dueDate: dueTimestamp is Timestamp
          ? dueTimestamp.toDate()
          : DateTime.now(),
      isCompleted: (data['isCompleted'] ?? false) as bool,
      createdAt: createdTimestamp is Timestamp
          ? createdTimestamp.toDate()
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'title': title,
      'description': description,
      'category': category,
      'priority': priority,
      'dueDate': Timestamp.fromDate(dueDate),
      'isCompleted': isCompleted,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  static const List<String> categories = [
    'Assignment',
    'Exam',
    'Project',
    'Personal',
  ];

  static const List<String> priorities = [
    'Low',
    'Medium',
    'High',
  ];

  static int priorityWeight(String priority) {
    switch (priority) {
      case 'High':
        return 3;
      case 'Medium':
        return 2;
      default:
        return 1;
    }
  }
}
