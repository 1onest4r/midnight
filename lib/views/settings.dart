import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../sync_manager.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final syncManager = context.read<SyncManager>();

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          const ListTile(
            title: Text(
              'Appearance',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          SwitchListTile(
            title: const Text('Dark Mode'),
            value: true,
            onChanged: (val) {},
          ),
          const Divider(),
          const ListTile(
            title: Text(
              'Data Management',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.sync),
            title: const Text('Force Server Sync'),
            onTap: () {
              syncManager.syncWithServer();
            },
          ),
          ListTile(
            leading: const Icon(Icons.delete_forever, color: Colors.red),
            title: const Text(
              'Delete Local Cache',
              style: TextStyle(color: Colors.red),
            ),
            onTap: () {
              syncManager.clearLocalCache();
            },
          ),
        ],
      ),
    );
  }
}
