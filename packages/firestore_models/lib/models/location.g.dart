// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Location _$LocationFromJson(Map<String, dynamic> json) => _Location(
  lat: (json['lat'] as num).toDouble(),
  lng: (json['lng'] as num).toDouble(),
);

Map<String, dynamic> _$LocationToJson(_Location instance) => <String, dynamic>{
  'lat': instance.lat,
  'lng': instance.lng,
};

// **************************************************************************
// ModelBuilderGenerator
// **************************************************************************

/// Patch builder for `Location` model
class LocationPatchBuilder<$$T extends Location?>
    extends PatchBuilder<$$T, Map<String, dynamic>?> {
  /// Creates a patch builder for `Location`
  LocationPatchBuilder({required super.toJson, super.field});

  /// Update lat field `double`
  late final NumericFieldUpdate<double> lat = NumericFieldUpdate(
    field: path.append('lat'),
  );

  /// Update lng field `double`
  late final NumericFieldUpdate<double> lng = NumericFieldUpdate(
    field: path.append('lng'),
  );
}

/// Generated FilterBuilder for `Location`
class LocationFilterBuilder extends FilterBuilderNode {
  /// Creates a filter selector for `Location`
  LocationFilterBuilder({super.field});

  /// Filter by lat
  late final ComparableFilterField<double> lat = ComparableFilterField<double>(
    field: path.append('lat'),
    toJson: (value) => (value as double),
  );

  /// Filter by lng
  late final ComparableFilterField<double> lng = ComparableFilterField<double>(
    field: path.append('lng'),
    toJson: (value) => (value as double),
  );
}

/// Generated RootFilterBuilder for `Location`
class LocationFilterBuilderRoot extends LocationFilterBuilder
    with FilterBuilderRoot {
  /// Creates a root filter selector for `Location`
  LocationFilterBuilderRoot();
}

/// Generated OrderByBuilder for `Location`
class LocationOrderByBuilder extends OrderByFieldNode {
  /// Constructor for OrderByBuilder
  LocationOrderByBuilder({required super.context, super.field});

  /// Access nested lat for ordering
  late final OrderByField<double> lat = OrderByField<double>(
    field: path.append('lat'),
    context: $context,
  );

  /// Access nested lng for ordering
  late final OrderByField<double> lng = OrderByField<double>(
    field: path.append('lng'),
    context: $context,
  );
}

/// Generated AggregateFieldSelector for `Location`
class LocationAggregateFieldSelector extends AggregateFieldNode {
  /// Constructor for AggregateFieldSelector
  LocationAggregateFieldSelector({required super.context, super.field});

  /// lat field for aggregation
  late final AggregateField<double> lat = AggregateField<double>(
    field: path.append('lat'),
    context: $context,
  );

  /// lng field for aggregation
  late final AggregateField<double> lng = AggregateField<double>(
    field: path.append('lng'),
    context: $context,
  );
}

/// Generated AggregateFieldSelector for `Location`
class LocationAggregateBuilderRoot extends LocationAggregateFieldSelector
    with AggregateRootMixin
    implements AggregateBuilderRoot {
  /// Constructor for AggregateFieldSelector
  LocationAggregateBuilderRoot({required super.context, super.field});
}
