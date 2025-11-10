// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppUser _$AppUserFromJson(Map<String, dynamic> json) => AppUser(
      id: json['id'] as String,
      name: json['name'] as String? ?? 'Anonymous User',
      email: json['email'] as String? ?? '',
      role: $enumDecodeNullable(_$RoleEnumMap, json['role']) ?? Role.dentist,
      location:
          AppUser.locationFromJson(json['location'] as Map<String, dynamic>?),
      rating: (json['rating'] as num?)?.toDouble(),
      about: json['about'] as String?,
    );

Map<String, dynamic> _$AppUserToJson(AppUser instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'role': _$RoleEnumMap[instance.role]!,
      'location': instance.location.toJson(),
      'rating': instance.rating,
      'about': instance.about,
    };

const _$RoleEnumMap = {
  Role.dentist: 'dentist',
  Role.supplier: 'supplier',
  Role.lab: 'lab',
};
