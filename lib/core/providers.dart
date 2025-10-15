import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/mock_repo.dart';
import '../data/models.dart';

final repoProvider = Provider<MockRepo>((ref) => MockRepo());
final currentUserProvider = StateProvider<User?>((ref) => null);

final requestsProvider = StateProvider<List<RequestItem>>((ref) => ref.read(repoProvider).requests);

final bidsForProvider = Provider.family<List<Bid>, String>((ref, requestId) => ref.read(repoProvider).bidsFor(requestId));
final chatForProvider = Provider.family<List<ChatMessage>, String>((ref, requestId) => ref.read(repoProvider).chatFor(requestId));
