// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_User _$UserFromJson(Map<String, dynamic> json) => _User(
  id: json['id'] as String,
  name: json['name'] as String,
  email: json['email'] as String,
  role: $enumDecode(_$UserRoleEnumMap, json['role']),
  profile: _profileFromJson(json['profile'] as Map<String, dynamic>),
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  lastLogin: json['lastLogin'] == null
      ? null
      : DateTime.parse(json['lastLogin'] as String),
);

Map<String, dynamic> _$UserToJson(_User instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'email': instance.email,
  'role': _$UserRoleEnumMap[instance.role]!,
  'profile': _profileToJson(instance.profile),
  'createdAt': instance.createdAt?.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
  'lastLogin': instance.lastLogin?.toIso8601String(),
};

const _$UserRoleEnumMap = {
  UserRole.dentist: 'dentist',
  UserRole.supplier: 'supplier',
  UserRole.lab: 'lab',
};

// **************************************************************************
// ModelBuilderGenerator
// **************************************************************************

/// Patch builder for `User` model
class UserPatchBuilder<$$T extends User?>
    extends PatchBuilder<$$T, Map<String, dynamic>?> {
  /// Creates a patch builder for `User`
  UserPatchBuilder({required super.toJson, super.field});

  /// Update id field `String`
  late final PatchBuilder<String, String> id = PatchBuilder(
    field: path.append('id'),
    toJson: (value) => (value as String),
  );

  /// Update name field `String`
  late final PatchBuilder<String, String> name = PatchBuilder(
    field: path.append('name'),
    toJson: (value) => (value as String),
  );

  /// Update email field `String`
  late final PatchBuilder<String, String> email = PatchBuilder(
    field: path.append('email'),
    toJson: (value) => (value as String),
  );

  /// Update role field `UserRole`
  late final PatchBuilder<UserRole, String> role = PatchBuilder(
    field: path.append('role'),
    toJson: (value) =>
        ({
              UserRole.dentist: 'dentist',
              UserRole.supplier: 'supplier',
              UserRole.lab: 'lab',
            }[value]
            as String),
  );

  /// Update profile field `Profile`
  late final ProfilePatchBuilder<Profile> profile = ProfilePatchBuilder(
    field: path.append('profile'),
    toJson: (value) => (value.toJson() as Map<String, dynamic>),
  );

  /// Update createdAt field `DateTime?`
  late final DateTimeFieldUpdate<DateTime?> createdAt = DateTimeFieldUpdate(
    field: path.append('createdAt'),
  );

  /// Update updatedAt field `DateTime?`
  late final DateTimeFieldUpdate<DateTime?> updatedAt = DateTimeFieldUpdate(
    field: path.append('updatedAt'),
  );

  /// Update lastLogin field `DateTime?`
  late final DateTimeFieldUpdate<DateTime?> lastLogin = DateTimeFieldUpdate(
    field: path.append('lastLogin'),
  );
}

/// Generated FilterBuilder for `User`
class UserFilterBuilder extends FilterBuilderNode {
  /// Creates a filter selector for `User`
  UserFilterBuilder({super.field});

  /// Filter by id
  late final ComparableFilterField<String> id = ComparableFilterField<String>(
    field: FieldPath.documentId,
    toJson: (value) => (value as String),
  );

  /// Filter by name
  late final ComparableFilterField<String> name = ComparableFilterField<String>(
    field: path.append('name'),
    toJson: (value) => (value as String),
  );

  /// Filter by email
  late final ComparableFilterField<String> email =
      ComparableFilterField<String>(
        field: path.append('email'),
        toJson: (value) => (value as String),
      );

  /// Filter by role
  late final ComparableFilterField<UserRole> role =
      ComparableFilterField<UserRole>(
        field: path.append('role'),
        toJson: (value) =>
            ({
                  UserRole.dentist: 'dentist',
                  UserRole.supplier: 'supplier',
                  UserRole.lab: 'lab',
                }[value]
                as String),
      );

  /// Filter by profile
  late final ProfileFilterBuilder profile = ProfileFilterBuilder(
    field: path.append('profile'),
  );

  /// Filter by createdAt
  late final ComparableFilterField<DateTime?> createdAt =
      ComparableFilterField<DateTime?>(
        field: path.append('createdAt'),
        toJson: (value) =>
            value == null ? null : const DateTimeConverter().toJson(value!),
      );

  /// Filter by updatedAt
  late final ComparableFilterField<DateTime?> updatedAt =
      ComparableFilterField<DateTime?>(
        field: path.append('updatedAt'),
        toJson: (value) =>
            value == null ? null : const DateTimeConverter().toJson(value!),
      );

  /// Filter by lastLogin
  late final ComparableFilterField<DateTime?> lastLogin =
      ComparableFilterField<DateTime?>(
        field: path.append('lastLogin'),
        toJson: (value) =>
            value == null ? null : const DateTimeConverter().toJson(value!),
      );
}

/// Generated RootFilterBuilder for `User`
class UserFilterBuilderRoot extends UserFilterBuilder with FilterBuilderRoot {
  /// Creates a root filter selector for `User`
  UserFilterBuilderRoot();
}

/// Generated OrderByBuilder for `User`
class UserOrderByBuilder extends OrderByFieldNode {
  /// Constructor for OrderByBuilder
  UserOrderByBuilder({required super.context, super.field});

  /// Access nested id for ordering
  late final OrderByField<String> id = OrderByField<String>(
    field: FieldPath.documentId,
    context: $context,
  );

  /// Access nested name for ordering
  late final OrderByField<String> name = OrderByField<String>(
    field: path.append('name'),
    context: $context,
  );

  /// Access nested email for ordering
  late final OrderByField<String> email = OrderByField<String>(
    field: path.append('email'),
    context: $context,
  );

  /// Access nested role for ordering
  late final OrderByField<UserRole> role = OrderByField<UserRole>(
    field: path.append('role'),
    context: $context,
    defaultValue: UserRole.dentist,
  );

  /// Access nested profile for ordering
  late final ProfileOrderByBuilder profile = ProfileOrderByBuilder(
    field: path.append('profile'),
    context: $context,
  );

  /// Access nested createdAt for ordering
  late final OrderByField<DateTime?> createdAt = OrderByField<DateTime?>(
    field: path.append('createdAt'),
    context: $context,
  );

  /// Access nested updatedAt for ordering
  late final OrderByField<DateTime?> updatedAt = OrderByField<DateTime?>(
    field: path.append('updatedAt'),
    context: $context,
  );

  /// Access nested lastLogin for ordering
  late final OrderByField<DateTime?> lastLogin = OrderByField<DateTime?>(
    field: path.append('lastLogin'),
    context: $context,
  );
}

/// Generated AggregateFieldSelector for `User`
class UserAggregateFieldSelector extends AggregateFieldNode {
  /// Constructor for AggregateFieldSelector
  UserAggregateFieldSelector({required super.context, super.field});

  /// profile field for aggregation
  late final ProfileAggregateFieldSelector profile =
      ProfileAggregateFieldSelector(
        field: path.append('profile'),
        context: $context,
      );
}

/// Generated AggregateFieldSelector for `User`
class UserAggregateBuilderRoot extends UserAggregateFieldSelector
    with AggregateRootMixin
    implements AggregateBuilderRoot {
  /// Constructor for AggregateFieldSelector
  UserAggregateBuilderRoot({required super.context, super.field});
}
