// lib/screens/notification_screen.dart
import 'package:flutter/material.dart';

// This is the missing NotificationScreen class.
// It's a StatelessWidget that displays a list of notifications.
// For a real app, this would likely be more complex, fetching data from
// a backend and handling different types of notifications.
class NotificationScreen extends StatelessWidget {
  final List<String> notifications;

  // Added a mock list for demonstration purposes
  final List<String> _mockNotifications = [
    'Alice commented on your post: "Great idea! I have some research to share."',
    'You received a new collaboration request from Bob.',
    'Your post "Optimizing energy consumption" has 10 new likes.',
    'David challenged your problem statement "Improving mental health support".',
    'A new post in your saved topics is now trending.',
  ];

  NotificationScreen({super.key, required this.notifications});

  @override
  Widget build(BuildContext context) {
    // Determine which list to display based on whether the `notifications` list is empty
    final List<String> displayedNotifications =
        notifications.isNotEmpty ? notifications : _mockNotifications;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5), // Light gray background
      appBar: AppBar(
        title: const Text(
          'Notifications',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.grey),
      ),
      body:
          displayedNotifications.isEmpty
              ? const Center(
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.notifications_none,
                        size: 80,
                        color: Colors.grey,
                      ),
                      SizedBox(height: 24),
                      Text(
                        'No new notifications.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.black54,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Check back later for updates and alerts!',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              )
              : ListView.builder(
                padding: const EdgeInsets.symmetric(
                  vertical: 8.0,
                  horizontal: 12.0,
                ),
                itemCount: displayedNotifications.length,
                itemBuilder: (context, index) {
                  final notification = displayedNotifications[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 6.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    elevation: 2,
                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: Colors.blue,
                        child: Icon(Icons.info_outline, color: Colors.white),
                      ),
                      title: Text(
                        notification,
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                      trailing: const Text(
                        'Just now', // Placeholder for timestamp
                        style: TextStyle(fontSize: 11, color: Colors.grey),
                      ),
                      onTap: () {
                        // Handle notification tap, e.g., navigate to a specific page
                        // For now, we'll just show a simple snackbar.
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Tapped on: $notification')),
                        );
                      },
                    ),
                  );
                },
              ),
    );
  }
}
