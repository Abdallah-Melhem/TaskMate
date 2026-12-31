import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task_model.dart';

class TaskService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _tasksRef =>
      _firestore.collection('tasks');

  Stream<List<TaskModel>> watchUserTasks(String userId) {
    return _tasksRef
        .where('userId', isEqualTo: userId)
        .snapshots()
        .map((snapshot) {
      final tasks = snapshot.docs
          .map((doc) => TaskModel.fromMap(doc.id, doc.data()))
          .toList();
      tasks.sort((a, b) => a.dueDate.compareTo(b.dueDate));
      return tasks;
    });
  }

  Future<void> addTask({
    required String userId,
    required String title,
    required String description,
    required String category,
    required String priority,
    required DateTime dueDate,
  }) async {
    final task = TaskModel(
      id: '',
      userId: userId,
      title: title.trim(),
      description: description.trim(),
      category: category,
      priority: priority,
      dueDate: dueDate,
      isCompleted: false,
      createdAt: DateTime.now(),
    );
    await _tasksRef.add(task.toMap());
  }

  Future<void> updateTask(TaskModel task) async {
    await _tasksRef.doc(task.id).update({
      'userId': task.userId,
      'title': task.title.trim(),
      'description': task.description.trim(),
      'category': task.category,
      'priority': task.priority,
      'dueDate': Timestamp.fromDate(task.dueDate),
      'isCompleted': task.isCompleted,
      'createdAt': Timestamp.fromDate(task.createdAt),
    });
  }

  Future<void> toggleTaskStatus(TaskModel task) async {
    await _tasksRef.doc(task.id).update({
      'userId': task.userId,
      'title': task.title,
      'description': task.description,
      'category': task.category,
      'priority': task.priority,
      'dueDate': Timestamp.fromDate(task.dueDate),
      'isCompleted': !task.isCompleted,
      'createdAt': Timestamp.fromDate(task.createdAt),
    });
  }

  Future<void> deleteTask(String taskId) async {
    await _tasksRef.doc(taskId).delete();
  }
}
