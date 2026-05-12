import 'package:flutter/material.dart';
import 'package:flutter_auth_login_api/bloc/task_bloc.dart';
import 'package:flutter_auth_login_api/models/task_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TaskFormPage extends StatefulWidget {
  final TaskModel? task;
  const TaskFormPage({super.key, this.task});

  @override
  State<TaskFormPage> createState() => _TaskFormPageState();
}

class _TaskFormPageState extends State<TaskFormPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TextEditingController _categoryController;
  late TextEditingController _locationController;
  late TextEditingController _estimatedHoursController;
  late TextEditingController _deadlineController;
  late TextEditingController _volunteerIdController;
  String _selectedDifficulty = 'easy';
  String _selectedStatus = 'open';

  bool get isEditing => widget.task != null;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task?.title ?? '');
    _descriptionController = TextEditingController(text: widget.task?.description ?? '');
    _categoryController = TextEditingController(text: widget.task?.category ?? '');
    _locationController = TextEditingController(text: widget.task?.location ?? '');
    _estimatedHoursController = TextEditingController(
      text: widget.task != null ? widget.task!.estimatedHours.toString() : '',
    );
    _deadlineController = TextEditingController(text: widget.task?.deadline ?? '');
    _volunteerIdController = TextEditingController(
      text: widget.task?.volunteerId != null ? widget.task!.volunteerId.toString() : '',
    );
    if (widget.task != null) {
      _selectedDifficulty = widget.task!.difficulty;
      _selectedStatus = widget.task!.status;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _categoryController.dispose();
    _locationController.dispose();
    _estimatedHoursController.dispose();
    _deadlineController.dispose();
    _volunteerIdController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      _deadlineController.text =
          '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final task = TaskModel(
        title: _titleController.text,
        description: _descriptionController.text,
        category: _categoryController.text,
        location: _locationController.text.isEmpty ? null : _locationController.text,
        difficulty: _selectedDifficulty,
        estimatedHours: int.parse(_estimatedHoursController.text),
        status: _selectedStatus,
        volunteerId: _volunteerIdController.text.isEmpty
            ? null
            : int.parse(_volunteerIdController.text),
        deadline: _deadlineController.text.isEmpty ? null : _deadlineController.text,
      );
      if (isEditing) {
        context.read<TaskBloc>().add(UpdateTaskEvent(widget.task!.id!, task));
      } else {
        context.read<TaskBloc>().add(CreateTaskEvent(task));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Task' : 'Tambah Task'),
        centerTitle: true,
      ),
      body: BlocListener<TaskBloc, TaskState>(
        listener: (context, state) {
          if (state is TaskSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.green),
            );
            Navigator.pop(context, true);
          } else if (state is TaskError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.red),
            );
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                _buildField(_titleController, 'Title', Icons.title,
                    validator: (v) => v!.length < 3 ? 'Minimal 3 karakter' : null),
                const SizedBox(height: 16),
                _buildField(_descriptionController, 'Description', Icons.description,
                    maxLines: 3, validator: (v) => v!.isEmpty ? 'Wajib diisi' : null),
                const SizedBox(height: 16),
                _buildField(_categoryController, 'Category', Icons.category,
                    hint: 'Contoh: Pendidikan, Lingkungan',
                    validator: (v) => v!.isEmpty ? 'Wajib diisi' : null),
                const SizedBox(height: 16),
                _buildField(_locationController, 'Location', Icons.location_on),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  initialValue: _selectedDifficulty,
                  decoration: InputDecoration(
                    labelText: 'Difficulty',
                    prefixIcon: const Icon(Icons.speed),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    filled: true, fillColor: Colors.grey[50],
                  ),
                  items: ['easy', 'medium', 'hard']
                      .map((s) => DropdownMenuItem(value: s, child: Text(s.toUpperCase())))
                      .toList(),
                  onChanged: (val) => setState(() => _selectedDifficulty = val!),
                ),
                const SizedBox(height: 16),
                _buildField(_estimatedHoursController, 'Estimated Hours', Icons.access_time,
                    keyboard: TextInputType.number,
                    validator: (v) => v!.isEmpty ? 'Wajib diisi' : null),
                const SizedBox(height: 16),
                if (isEditing) ...[
                  DropdownButtonFormField<String>(
                    initialValue: _selectedStatus,
                    decoration: InputDecoration(
                      labelText: 'Status',
                      prefixIcon: const Icon(Icons.flag),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                      filled: true, fillColor: Colors.grey[50],
                    ),
                    items: ['open', 'in_progress', 'completed', 'cancelled']
                        .map((s) => DropdownMenuItem(value: s, child: Text(s.toUpperCase())))
                        .toList(),
                    onChanged: (val) => setState(() => _selectedStatus = val!),
                  ),
                  const SizedBox(height: 16),
                ],
                TextFormField(
                  controller: _deadlineController,
                  readOnly: true,
                  onTap: _pickDate,
                  decoration: InputDecoration(
                    labelText: 'Deadline (optional)',
                    prefixIcon: const Icon(Icons.calendar_today),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    filled: true, fillColor: Colors.grey[50],
                  ),
                ),
                const SizedBox(height: 16),
                _buildField(_volunteerIdController, 'Volunteer ID (optional)',
                    Icons.person, keyboard: TextInputType.number),
                const SizedBox(height: 32),
                BlocBuilder<TaskBloc, TaskState>(
                  builder: (context, state) {
                    if (state is TaskLoading) return const CircularProgressIndicator();
                    return SizedBox(
                      width: double.infinity, height: 50,
                      child: ElevatedButton.icon(
                        onPressed: _submitForm,
                        icon: Icon(isEditing ? Icons.save : Icons.add),
                        label: Text(isEditing ? 'Update' : 'Simpan',
                            style: const TextStyle(fontSize: 16)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField(TextEditingController c, String label, IconData icon, {
    TextInputType? keyboard, int maxLines = 1, String? hint,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: c, keyboardType: keyboard, maxLines: maxLines,
      validator: validator,
      decoration: InputDecoration(
        labelText: label, hintText: hint, prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true, fillColor: Colors.grey[50],
      ),
    );
  }
}
