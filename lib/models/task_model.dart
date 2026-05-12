class TaskModel {
  final int? id;
  final String title;
  final String description;
  final String category;
  final String? location;
  final String difficulty;
  final int estimatedHours;
  final String status;
  final int? volunteerId;
  final String? deadline;
  final String? createdAt;
  final String? updatedAt;

  TaskModel({
    this.id,
    required this.title,
    required this.description,
    required this.category,
    this.location,
    this.difficulty = 'easy',
    required this.estimatedHours,
    this.status = 'open',
    this.volunteerId,
    this.deadline,
    this.createdAt,
    this.updatedAt,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) => TaskModel(
    id: json['id'],
    title: json['title'] ?? '',
    description: json['description'] ?? '',
    category: json['category'] ?? '',
    location: json['location'],
    difficulty: json['difficulty'] ?? 'easy',
    estimatedHours: json['estimated_hours'] ?? 0,
    status: json['status'] ?? 'open',
    volunteerId: json['volunteer_id'],
    deadline: json['deadline'] != null
        ? json['deadline'].toString().substring(0, 10)
        : null,
    createdAt: json['created_at'],
    updatedAt: json['updated_at'],
  );

  Map<String, dynamic> toJson() => {
    'title': title,
    'description': description,
    'category': category,
    'location': location,
    'difficulty': difficulty,
    'estimated_hours': estimatedHours,
    'status': status,
    'volunteer_id': volunteerId,
    'deadline': deadline,
  };
}
