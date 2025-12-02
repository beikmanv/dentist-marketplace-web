// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Profile _$ProfileFromJson(Map<String, dynamic> json) => _Profile(
  name: json['name'] as String? ?? '',
  about: json['about'] as String? ?? '',
  location: json['location'] == null
      ? const Location(lat: 41.0082, lng: 28.978)
      : locationFromJson(json['location'] as Map<String, dynamic>),
  averageRating: (json['averageRating'] as num?)?.toDouble() ?? 0.0,
);

Map<String, dynamic> _$ProfileToJson(_Profile instance) => <String, dynamic>{
  'name': instance.name,
  'about': instance.about,
  'location': locationToJson(instance.location),
  'averageRating': instance.averageRating,
};

// **************************************************************************
// ModelBuilderGenerator
// **************************************************************************

/// Patch builder for `Profile` model
class ProfilePatchBuilder<$$T extends Profile?>
    extends PatchBuilder<$$T, Map<String, dynamic>?> {
  /// Creates a patch builder for `Profile`
  ProfilePatchBuilder({required super.toJson, super.field});

  /// Update name field `String`
  late final PatchBuilder<String, String> name = PatchBuilder(
    field: path.append('name'),
    toJson: (value) => (value as String),
  );

  /// Update about field `String`
  late final PatchBuilder<String, String> about = PatchBuilder(
    field: path.append('about'),
    toJson: (value) => (value as String),
  );

  /// Update location field `Location`
  late final LocationPatchBuilder<Location> location = LocationPatchBuilder(
    field: path.append('location'),
    toJson: (value) => (value.toJson() as Map<String, dynamic>),
  );

  /// Update averageRating field `double`
  late final NumericFieldUpdate<double> averageRating = NumericFieldUpdate(
    field: path.append('averageRating'),
  );
}

/// Generated FilterBuilder for `Profile`
class ProfileFilterBuilder extends FilterBuilderNode {
  /// Creates a filter selector for `Profile`
  ProfileFilterBuilder({super.field});

  /// Filter by name
  late final ComparableFilterField<String> name = ComparableFilterField<String>(
    field: path.append('name'),
    toJson: (value) => (value as String),
  );

  /// Filter by about
  late final ComparableFilterField<String> about =
      ComparableFilterField<String>(
        field: path.append('about'),
        toJson: (value) => (value as String),
      );

  /// Filter by location
  late final LocationFilterBuilder location = LocationFilterBuilder(
    field: path.append('location'),
  );

  /// Filter by averageRating
  late final ComparableFilterField<double> averageRating =
      ComparableFilterField<double>(
        field: path.append('averageRating'),
        toJson: (value) => (value as double),
      );
}

/// Generated RootFilterBuilder for `Profile`
class ProfileFilterBuilderRoot extends ProfileFilterBuilder
    with FilterBuilderRoot {
  /// Creates a root filter selector for `Profile`
  ProfileFilterBuilderRoot();
}

/// Generated OrderByBuilder for `Profile`
class ProfileOrderByBuilder extends OrderByFieldNode {
  /// Constructor for OrderByBuilder
  ProfileOrderByBuilder({required super.context, super.field});

  /// Access nested name for ordering
  late final OrderByField<String> name = OrderByField<String>(
    field: path.append('name'),
    context: $context,
  );

  /// Access nested about for ordering
  late final OrderByField<String> about = OrderByField<String>(
    field: path.append('about'),
    context: $context,
  );

  /// Access nested location for ordering
  late final LocationOrderByBuilder location = LocationOrderByBuilder(
    field: path.append('location'),
    context: $context,
  );

  /// Access nested averageRating for ordering
  late final OrderByField<double> averageRating = OrderByField<double>(
    field: path.append('averageRating'),
    context: $context,
  );
}

/// Generated AggregateFieldSelector for `Profile`
class ProfileAggregateFieldSelector extends AggregateFieldNode {
  /// Constructor for AggregateFieldSelector
  ProfileAggregateFieldSelector({required super.context, super.field});

  /// location field for aggregation
  late final LocationAggregateFieldSelector location =
      LocationAggregateFieldSelector(
        field: path.append('location'),
        context: $context,
      );

  /// averageRating field for aggregation
  late final AggregateField<double> averageRating = AggregateField<double>(
    field: path.append('averageRating'),
    context: $context,
  );
}

/// Generated AggregateFieldSelector for `Profile`
class ProfileAggregateBuilderRoot extends ProfileAggregateFieldSelector
    with AggregateRootMixin
    implements AggregateBuilderRoot {
  /// Constructor for AggregateFieldSelector
  ProfileAggregateBuilderRoot({required super.context, super.field});
}
