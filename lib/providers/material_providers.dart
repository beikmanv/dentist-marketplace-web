import 'package:dental_marketplace_models/models/material.dart';
import 'package:dental_marketplace_models/repositories/material_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'material_providers.g.dart';

@riverpod
MaterialRepository materialRepository(Ref ref) => MaterialRepository();

@Riverpod(dependencies: [materialRepository])
Stream<List<Material>> materials(Ref ref) {
  final repo = ref.watch(materialRepositoryProvider);
  return repo.streamMaterials();
}

@Riverpod(dependencies: [materialRepository])
Stream<Material?> materialById(Ref ref, String id) {
  final repo = ref.watch(materialRepositoryProvider);
  return repo.streamMaterialById(id);
}

@Riverpod(dependencies: [materialRepository])
Stream<List<MaterialTree>> groupedMaterials(Ref ref) {
  final repo = ref.watch(materialRepositoryProvider);
  return repo.streamGroupedMaterials();
}

@riverpod
class MaterialOrderController extends _$MaterialOrderController {
  @override
  Map<String, MaterialOrder> build() {
    return {};
  }

  void addOrder(MaterialOrder m) {
    final key = '${m.itemId}::${m.skuId}';
    final existing = state[key];

    // MUST return a new map to trigger rebuilds
    state = {
      ...state,
      key: existing == null
          ? m
          : existing.copyWith(quantity: existing.quantity + 1),
    };
  }

  void increaseQuantity(String itemId, String skuId) {
    final key = '$itemId::$skuId';
    final m = state[key];

    if (m == null) return;

    state = {...state, key: m.copyWith(quantity: m.quantity + 1)};
  }

  void reduceQuantity(String itemId, String skuId) {
    final key = '$itemId::$skuId';
    final m = state[key];

    if (m == null) return;

    state = {...state, key: m.copyWith(quantity: m.quantity - 1)};
  }

  void removeOrder(String itemId, String skuId) {
    final key = '$itemId::$skuId';
    final m = state[key];

    if (m == null) return;

    if (m.quantity <= 1) {
      final newState = {...state};
      newState.remove(key);
      state = newState;
      return;
    }

    state = {...state, key: m.copyWith(quantity: m.quantity - 1)};
  }

  void clearOrders() => state = {};
}
