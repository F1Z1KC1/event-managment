import 'package:hive/hive.dart';

part 'event.g.dart';

@HiveType(typeId: 0)
class Event extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String description;

  @HiveField(3)
  DateTime date;

  @HiveField(4)
  String? imagePath;

  @HiveField(5)
  DateTime createdAt;

  @HiveField(6)
  DateTime updatedAt;

  @HiveField(7)
  String status;

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    this.imagePath,
    required this.createdAt,
    required this.updatedAt,
    this.status = 'active',
  });

  Event copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? date,
    String? imagePath,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? status,
  }) {
    return Event(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      date: date ?? this.date,
      imagePath: imagePath ?? this.imagePath,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      status: status ?? this.status,
    );
  }
}
