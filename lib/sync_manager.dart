import 'package:flutter/material.dart';

class SyncManager extends ChangeNotifier {
  bool isSyncing = false;
  List<String> photos = []; // Replace String with your custom Photo model later

  // Call this to sync with your server
  Future<void> syncWithServer() async {
    if (isSyncing) return;

    isSyncing = true;
    notifyListeners(); // Tells the UI to show a loading spinner

    try {
      // TODO: Replace with actual HTTP GET request to your server
      // final response = await http.get(Uri.parse('https://yourserver.com/api/photos'));

      // Simulating a network delay
      await Future.delayed(const Duration(seconds: 2));

      // Dummy data
      photos = ['photo1.jpg', 'photo2.jpg', 'photo3.jpg'];
    } catch (e) {
      debugPrint("Sync Error: $e");
    } finally {
      isSyncing = false;
      notifyListeners(); // Tells the UI syncing is done
    }
  }

  // Example of a delete function
  Future<void> clearLocalCache() async {
    photos.clear();
    notifyListeners();
  }
}
