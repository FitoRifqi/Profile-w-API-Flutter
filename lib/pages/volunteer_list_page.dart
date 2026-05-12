import 'package:flutter/material.dart';
import 'package:flutter_auth_login_api/bloc/volunteer_bloc.dart';
import 'package:flutter_auth_login_api/models/volunteer_model.dart';
import 'package:flutter_auth_login_api/pages/volunteer_form_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class VolunteerListPage extends StatelessWidget {
  const VolunteerListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => VolunteerBloc()..add(LoadVolunteers()),
      child: const _VolunteerListView(),
    );
  }
}

class _VolunteerListView extends StatelessWidget {
  const _VolunteerListView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Volunteer'),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigateToForm(context),
        backgroundColor: Colors.blueAccent,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: BlocConsumer<VolunteerBloc, VolunteerState>(
        listener: (context, state) {
          if (state is VolunteerSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.green),
            );
            context.read<VolunteerBloc>().add(LoadVolunteers());
          } else if (state is VolunteerError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.red),
            );
          }
        },
        builder: (context, state) {
          if (state is VolunteerLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is VolunteerLoaded) {
            if (state.volunteers.isEmpty) {
              return const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.people_outline, size: 80, color: Colors.grey),
                    SizedBox(height: 16),
                    Text('Belum ada data volunteer',
                        style: TextStyle(fontSize: 16, color: Colors.grey)),
                  ],
                ),
              );
            }
            return RefreshIndicator(
              onRefresh: () async {
                context.read<VolunteerBloc>().add(LoadVolunteers());
              },
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: state.volunteers.length,
                itemBuilder: (context, index) =>
                    _buildVolunteerCard(context, state.volunteers[index]),
              ),
            );
          }
          return const Center(child: Text('Tarik ke bawah untuk memuat data'));
        },
      ),
    );
  }

  Widget _buildVolunteerCard(BuildContext context, VolunteerModel volunteer) {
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
                CircleAvatar(
                  backgroundColor: volunteer.status == 'active'
                      ? Colors.green
                      : Colors.grey,
                  child: Text(
                    volunteer.name.isNotEmpty ? volunteer.name[0].toUpperCase() : '?',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(volunteer.name,
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Text(volunteer.email,
                          style: TextStyle(fontSize: 14, color: Colors.grey[600])),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: volunteer.status == 'active'
                        ? Colors.green.withValues(alpha: 0.1)
                        : Colors.grey.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    volunteer.status.toUpperCase(),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: volunteer.status == 'active' ? Colors.green : Colors.grey,
                    ),
                  ),
                ),
                PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == 'edit') _navigateToForm(context, volunteer: volunteer);
                    if (value == 'delete') _showDeleteDialog(context, volunteer);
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
            const Divider(height: 20),
            _buildInfoRow(Icons.phone, volunteer.phone ?? '-'),
            const SizedBox(height: 4),
            _buildInfoRow(Icons.star, volunteer.skills ?? '-'),
            const SizedBox(height: 4),
            _buildInfoRow(Icons.location_city, volunteer.city ?? '-'),
            const SizedBox(height: 4),
            _buildInfoRow(Icons.access_time, '${volunteer.totalHours} jam | ${volunteer.tasksCompleted} task selesai'),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey),
        const SizedBox(width: 8),
        Expanded(child: Text(text, style: TextStyle(fontSize: 14, color: Colors.grey[700]))),
      ],
    );
  }

  void _navigateToForm(BuildContext context, {VolunteerModel? volunteer}) async {
    final bloc = context.read<VolunteerBloc>();
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(value: bloc, child: VolunteerFormPage(volunteer: volunteer)),
      ),
    );
    if (result == true) bloc.add(LoadVolunteers());
  }

  void _showDeleteDialog(BuildContext context, VolunteerModel volunteer) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus Volunteer'),
        content: Text('Yakin ingin menghapus ${volunteer.name}?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          TextButton(
            onPressed: () { Navigator.pop(ctx); context.read<VolunteerBloc>().add(DeleteVolunteerEvent(volunteer.id!)); },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }
}
