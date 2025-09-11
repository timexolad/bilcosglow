import 'package:equatable/equatable.dart';

class SpaService extends Equatable {
  final String id;
  final String name;
  final String userId;
  final String? description;
  final double? price;
  final String? category;
  final Duration? duration;
  final String? imageUrl;
  final DateTime? createdAt;

  const SpaService({
    required this.id,
    required this.name,
    required this.userId,
    this.description,
    this.price,
    this.category,
    this.duration,
    this.imageUrl,
    this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    userId,
    description,
    price,
    category,
    duration,
    imageUrl,
    createdAt,
  ];
}
