import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:taskmate/models/task_model.dart';
import 'package:taskmate/models/user_model.dart';

void main() {
  test('TaskModel converts to and from Firestore map', () {
    final dueDate = DateTime(2027, 1, 15, 10, 0);
    final createdAt = DateTime(2026, 12, 31, 12, 0);

    final task = TaskModel(
      id: 'task-1',
      userId: 'user-1',
      title: 'Finish Flutter Project',
      description: 'Submit TaskMate app',
      category: 'Project',
      priority: 'High',
      dueDate: dueDate,
      isCompleted: false,
      createdAt: createdAt,
    );

    final map = task.toMap();
    expect(map['userId'], 'user-1');
    expect(map['title'], 'Finish Flutter Project');
    expect(map['category'], 'Project');
    expect(map['priority'], 'High');
    expect(map['isCompleted'], false);
    expect(map['dueDate'], isA<Timestamp>());
    expect(map['createdAt'], isA<Timestamp>());

    final restored = TaskModel.fromMap('task-1', map);
    expect(restored.id, 'task-1');
    expect(restored.userId, 'user-1');
    expect(restored.title, 'Finish Flutter Project');
    expect(restored.description, 'Submit TaskMate app');
    expect(restored.dueDate, dueDate);
    expect(restored.createdAt, createdAt);
    expect(restored.isCompleted, false);
  });

  test('TaskModel priorityWeight orders High > Medium > Low', () {
    expect(
      TaskModel.priorityWeight('High'),
      greaterThan(TaskModel.priorityWeight('Medium')),
    );
    expect(
      TaskModel.priorityWeight('Medium'),
      greaterThan(TaskModel.priorityWeight('Low')),
    );
  });

  test('UserModel converts to and from Firestore map', () {
    final createdAt = DateTime(2026, 12, 31, 9, 30);
    final user = UserModel(
      id: 'uid-123',
      name: 'Abdallah Melhem',
      email: 'abdallah@meu.edu.jo',
      createdAt: createdAt,
    );

    final map = user.toMap();
    expect(map['name'], 'Abdallah Melhem');
    expect(map['email'], 'abdallah@meu.edu.jo');
    expect(map['createdAt'], isA<Timestamp>());

    final restored = UserModel.fromMap('uid-123', map);
    expect(restored.id, 'uid-123');
    expect(restored.name, 'Abdallah Melhem');
    expect(restored.email, 'abdallah@meu.edu.jo');
    expect(restored.createdAt, createdAt);
  });
}
