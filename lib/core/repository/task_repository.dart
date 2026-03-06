import 'package:todo_app/core/service/task_service.dart';
import 'package:todo_app/model/task_model.dart';

class TaskRepository {
  final TaskService taskService;

  TaskRepository(this.taskService);

  Future<void> createTask(TaskModel task) async {
    await taskService.createTask(task);
  }

  Future<List<TaskModel>> getTasks() async {
    return await taskService.getTasks();
  }

  Future<TaskModel> updateTask(TaskModel task) async {
    final updatedTask = task.copyWith(done: !task.done);
    await taskService.updateTask(updatedTask);

    return updatedTask;
  }
}
