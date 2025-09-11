import 'package:bilcosglow/features/services/domain/entities/spa_service.dart';

class SpaServiceModel extends SpaService {
  const SpaServiceModel({
    required super.id,
    required super.name,
    required super.userId,
    super.category,
    super.description,
    super.duration,
    super.imageUrl,
    super.price,
    super.createdAt,
  });
  factory SpaServiceModel.fromJson(Map<String, dynamic> json) {
    return SpaServiceModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      price: json['price'] != null ? (json['price'] as num).toDouble() : null,
      category: json['category'] as String?,

      duration:
          json['duration'] != null
              ? Duration(minutes: (json['duration'] as num).toInt())
              : null,
      imageUrl: json['image_Url'] as String?,
      userId: json['user_Id'] as String,
      createdAt:
          json['created_at'] != null
              ? DateTime.tryParse(json['created_at'].toString())
              : null,
    );
  }
  factory SpaServiceModel.fromEntity(SpaService entity) {
    return SpaServiceModel(
      id: entity.id,
      name: entity.name,
      userId: entity.userId,
      description: entity.description,
      price: entity.price,
      category: entity.category,
      duration: entity.duration,
      imageUrl: entity.imageUrl,
      createdAt: entity.createdAt,
    );
  }
  SpaService toEntity() {
    return SpaService(
      id: id,
      name: name,
      userId: userId,
      description: description,
      price: price,
      category: category,
      duration: duration,
      imageUrl: imageUrl,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id.isNotEmpty) 'id': id,
      if (userId.isNotEmpty) 'user_id': userId,

      'name': name,
    
      'description': description,
      'price': price,
      'category': category,
      'duration': duration,
      'image_Url': imageUrl,
      'created_at': createdAt?.toIso8601String(),
    };
  }

  SpaServiceModel copyWith({
    String? id,
    String? userId,
    String? name,
    String? description,
    double? price,
    String? category,
    Duration? duration,
    String? imageUrl,
    DateTime? createdAt,
  }) {
    return SpaServiceModel(
      id: id ?? this.id,
      name: name ?? this.name,
      userId: userId ?? this.userId,
      description: description ?? this.description,
      price: price ?? this.price,
      category: category ?? this.category,
      duration: duration ?? this.duration,
      imageUrl: imageUrl ?? this.imageUrl,
      createdAt: createdAt ?? this.createdAt
    );
  }
}
