class VolunteerModel {
  final int? id;
  final String name;
  final String email;
  final String? phone;
  final String? skills;
  final String? city;
  final int totalHours;
  final int tasksCompleted;
  final String status;
  final String? createdAt;
  final String? updatedAt;

  VolunteerModel({
    this.id,
    required this.name,
    required this.email,
    this.phone,
    this.skills,
    this.city,
    this.totalHours = 0,
    this.tasksCompleted = 0,
    this.status = 'active',
    this.createdAt,
    this.updatedAt,
  });

  factory VolunteerModel.fromJson(Map<String, dynamic> json) => VolunteerModel(
    id: json['id'],
    name: json['name'] ?? '',
    email: json['email'] ?? '',
    phone: json['phone'],
    skills: json['skills'],
    city: json['city'],
    totalHours: json['total_hours'] ?? 0,
    tasksCompleted: json['tasks_completed'] ?? 0,
    status: json['status'] ?? 'active',
    createdAt: json['created_at'],
    updatedAt: json['updated_at'],
  );

  Map<String, dynamic> toJson() => {
    'name': name,
    'email': email,
    'phone': phone,
    'skills': skills,
    'city': city,
    'status': status,
  };
}
