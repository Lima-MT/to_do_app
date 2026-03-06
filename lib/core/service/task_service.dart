import 'dart:js_interop';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:todo_app/core/network/dio_client.dart';
import 'package:todo_app/model/task_model.dart';

class TaskService {
  final Dio dio = DioClient.instance;

  Future<void> createTask(TaskModel task) async {
    try {
      await dio.post('/classes/Task', data: task.toJson());
    } on DioException catch (e) {
      debugPrint('${e.response?.statusCode}');
      rethrow;
    }
  }

  Future<List<TaskModel>> getTasks() async {
    final response = await dio.get('/classes/Person');
    final results = response.data["results"] as List;
    return results.map((e) => TaskModel.fromJson(e)).toList();
  }

  Future<void> updateTask(TaskModel task) async {
    await dio.put('/classes/Task/${task.id}', data: task.toJson());
  }
}
