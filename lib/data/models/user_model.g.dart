// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      uid: json['uid'] as String,
      name: json['name'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String,
      role: json['role'] as String,
      preferredLanguage: json['preferredLanguage'] as String,
      themeMode: json['themeMode'] as String,
      isActive: json['isActive'] as bool? ?? false,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      profileImage: json['profileImage'] as String?,
      shopId: json['shopId'] as String?,
    );

Map<String, dynamic> _$$UserModelImplToJson(_$UserModelImpl instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'name': instance.name,
      'phone': instance.phone,
      'email': instance.email,
      'role': instance.role,
      'preferredLanguage': instance.preferredLanguage,
      'themeMode': instance.themeMode,
      'isActive': instance.isActive,
      'createdAt': instance.createdAt?.toIso8601String(),
      'profileImage': instance.profileImage,
      'shopId': instance.shopId,
    };
