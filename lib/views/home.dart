import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../sync_manager.dart';

class HomeTimelineView extends StatelessWidget {
  const HomeTimelineView({super.key});

  @override
  Widget build(BuildContext context) {
    // Listen to the SyncManager state
    final syncManager = context.watch<SyncManager>();

    return Scaffold(
      appBar: AppBar(title: const Text('Timeline')),
      body: Center(
        child: syncManager.isSyncing
            ? const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Syncing with server...'),
                ],
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.cloud_done, size: 64, color: Colors.green),
                  const SizedBox(height: 16),
                  Text('Synced ${syncManager.photos.length} photos.'),
                ],
              ),
      ),
    );
  }
}
