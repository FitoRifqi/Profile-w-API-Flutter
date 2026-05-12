import 'package:flutter/material.dart';
import 'package:flutter_auth_login_api/bloc/volunteer_bloc.dart';
import 'package:flutter_auth_login_api/models/volunteer_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class VolunteerFormPage extends StatefulWidget {
  final VolunteerModel? volunteer;
  const VolunteerFormPage({super.key, this.volunteer});

  @override
  State<VolunteerFormPage> createState() => _VolunteerFormPageState();
}

class _VolunteerFormPageState extends State<VolunteerFormPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _skillsController;
  late TextEditingController _cityController;
  String _selectedStatus = 'active';

  bool get isEditing => widget.volunteer != null;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.volunteer?.name ?? '');
    _emailController = TextEditingController(text: widget.volunteer?.email ?? '');
    _phoneController = TextEditingController(text: widget.volunteer?.phone ?? '');
    _skillsController = TextEditingController(text: widget.volunteer?.skills ?? '');
    _cityController = TextEditingController(text: widget.volunteer?.city ?? '');
    if (widget.volunteer != null) _selectedStatus = widget.volunteer!.status;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _skillsController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final volunteer = VolunteerModel(
        name: _nameController.text,
        email: _emailController.text,
        phone: _phoneController.text,
        skills: _skillsController.text,
        city: _cityController.text,
        status: _selectedStatus,
      );
      if (isEditing) {
        context.read<VolunteerBloc>().add(
          UpdateVolunteerEvent(widget.volunteer!.id!, volunteer),
        );
      } else {
        context.read<VolunteerBloc>().add(CreateVolunteerEvent(volunteer));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Volunteer' : 'Tambah Volunteer'),
        centerTitle: true,
      ),
      body: BlocListener<VolunteerBloc, VolunteerState>(
        listener: (context, state) {
          if (state is VolunteerSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.green),
            );
            Navigator.pop(context, true);
          } else if (state is VolunteerError) {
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
                _buildField(_nameController, 'Name', Icons.person,
                    validator: (v) => v!.length < 3 ? 'Minimal 3 karakter' : null),
                const SizedBox(height: 16),
                _buildField(_emailController, 'Email', Icons.email,
                    keyboard: TextInputType.emailAddress,
                    validator: (v) => v!.isEmpty ? 'Email wajib diisi' : null),
                const SizedBox(height: 16),
                _buildField(_phoneController, 'Phone', Icons.phone,
                    keyboard: TextInputType.phone),
                const SizedBox(height: 16),
                _buildField(_skillsController, 'Skills', Icons.star,
                    hint: 'Contoh: HTML, CSS, PHP'),
                const SizedBox(height: 16),
                _buildField(_cityController, 'City', Icons.location_city),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  initialValue: _selectedStatus,
                  decoration: InputDecoration(
                    labelText: 'Status',
                    prefixIcon: const Icon(Icons.toggle_on),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    filled: true,
                    fillColor: Colors.grey[50],
                  ),
                  items: ['active', 'inactive']
                      .map((s) => DropdownMenuItem(value: s, child: Text(s.toUpperCase())))
                      .toList(),
                  onChanged: (val) => setState(() => _selectedStatus = val!),
                ),
                const SizedBox(height: 32),
                BlocBuilder<VolunteerBloc, VolunteerState>(
                  builder: (context, state) {
                    if (state is VolunteerLoading) return const CircularProgressIndicator();
                    return SizedBox(
                      width: double.infinity,
                      height: 50,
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

  Widget _buildField(
    TextEditingController c, String label, IconData icon, {
    TextInputType? keyboard,
    String? hint,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: c,
      keyboardType: keyboard,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: Colors.grey[50],
      ),
    );
  }
}
