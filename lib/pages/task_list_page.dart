import 'package:flutter/material.dart';
import 'package:flutter_auth_login_api/bloc/task_bloc.dart';
import 'package:flutter_auth_login_api/models/task_model.dart';
import 'package:flutter_auth_login_api/pages/task_form_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TaskListPage extends StatelessWidget {
  const TaskListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TaskBloc()..add(LoadTasks()),
      child: const _TaskListView(),
    );
  }
}

class _TaskListView extends StatelessWidget {
  const _TaskListView();

  Color _statusColor(String status) {
    switch (status) {
      case 'completed': return Colors.green;
      case 'in_progress': return Colors.orange;
      case 'cancelled': return Colors.grey;
      case 'open': default: return Colors.blue;
    }
  }

  Color _difficultyColor(String difficulty) {
    switch (difficulty) {
      case 'hard': return Colors.red;
      case 'medium': return Colors.orange;
      case 'easy': default: return Colors.green;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Data Tasks'), centerTitle: true),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigateToForm(context),
        backgroundColor: Colors.blueAccent,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: BlocConsumer<TaskBloc, TaskState>(
        listener: (context, state) {
          if (state is TaskSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.green),
            );
            context.read<TaskBloc>().add(LoadTasks());
          } else if (state is TaskError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.red),
            );
          }
        },
        builder: (context, state) {
          if (state is TaskLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is TaskLoaded) {
            if (state.tasks.isEmpty) {
              return const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.task_outlined, size: 80, color: Colors.grey),
                    SizedBox(height: 16),
                    Text('Belum ada data task', style: TextStyle(fontSize: 16, color: Colors.grey)),
                  ],
                ),
              );
            }
            return RefreshIndicator(
              onRefresh: () async => context.read<TaskBloc>().add(LoadTasks()),
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: state.tasks.length,
                itemBuilder: (context, index) => _buildTaskCard(context, state.tasks[index]),
              ),
            );
          }
          return const Center(child: Text('Tarik ke bawah untuk memuat data'));
        },
      ),
    );
  }

  Widget _buildTaskCard(BuildContext context, TaskModel task) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(task.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _statusColor(task.status).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(task.status.toUpperCase(),
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: _statusColor(task.status))),
                ),
                PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == 'edit') _navigateToForm(context, task: task);
                    if (value == 'delete') _showDeleteDialog(context, task);
                  },
                  itemBuilder: (_) => [
                    const PopupMenuItem(value: 'edit',
                        child: Row(children: [Icon(Icons.edit, color: Colors.blue), SizedBox(width: 8), Text('Edit')])),
                    const PopupMenuItem(value: 'delete',
                        child: Row(children: [Icon(Icons.delete, color: Colors.red), SizedBox(width: 8), Text('Hapus')])),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: _difficultyColor(task.difficulty).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(task.difficulty.toUpperCase(),
                      style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: _difficultyColor(task.difficulty))),
                ),
                const SizedBox(width: 8),
                Text(task.category, style: TextStyle(fontSize: 13, color: Colors.grey[600])),
              ],
            ),
            const Divider(height: 20),
            Text(task.description, style: TextStyle(fontSize: 14, color: Colors.grey[700]), maxLines: 3, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.access_time, size: 14, color: Colors.grey[500]),
                const SizedBox(width: 4),
                Text('${task.estimatedHours} jam', style: TextStyle(fontSize: 13, color: Colors.grey[500])),
                const SizedBox(width: 16),
                if (task.deadline != null) ...[
                  Icon(Icons.calendar_today, size: 14, color: Colors.grey[500]),
                  const SizedBox(width: 4),
                  Text(task.deadline!, style: TextStyle(fontSize: 13, color: Colors.grey[500])),
                ],
                const Spacer(),
                if (task.location != null)
                  Row(children: [
                    Icon(Icons.location_on, size: 14, color: Colors.grey[500]),
                    const SizedBox(width: 4),
                    Text(task.location!, style: TextStyle(fontSize: 13, color: Colors.grey[500])),
                  ]),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToForm(BuildContext context, {TaskModel? task}) async {
    final bloc = context.read<TaskBloc>();
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => BlocProvider.value(value: bloc, child: TaskFormPage(task: task))),
    );
    if (result == true) bloc.add(LoadTasks());
  }

  void _showDeleteDialog(BuildContext context, TaskModel task) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus Task'),
        content: Text('Yakin ingin menghapus "${task.title}"?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          TextButton(
            onPressed: () { Navigator.pop(ctx); context.read<TaskBloc>().add(DeleteTaskEvent(task.id!)); },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }
}
