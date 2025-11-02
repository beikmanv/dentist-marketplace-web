import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/providers.dart';
import '../../data/models.dart';
import 'widgets/request_app_bar.dart';
import 'widgets/request_bottom_actions.dart';
import 'tabs/details_tab.dart';
import 'tabs/bids_tab.dart';
import 'tabs/files_tab.dart';

class RequestDetailScreen extends ConsumerWidget {
  final String requestId;
  const RequestDetailScreen({super.key, required this.requestId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(repoProvider);
    final extra = GoRouterState.of(context).extra;
    final String? backTo = (extra is Map && extra['backTo'] is String) ? extra['backTo'] as String : null;

    final r = repo.requests.firstWhere((e) => e.id == requestId, orElse: () => throw Exception('Request not found'));
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: RequestAppBar(r: r, backTo: backTo),
        bottomNavigationBar: RequestBottomActions(r: r),
        body: TabBarView(children: [
          DetailsTab(r: r),
          BidsTab(r: r),
          const FilesTab(),
        ]),
      ),
    );
  }
}