import '../widgets/notification.dart' as notif;

import 'package:flutter/material.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});
  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListView.separated(
        itemCount: 20,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, i) => notif.Notification(
          name: 'User ${i + 1}',
          post: 'Post ${i + 1}',
          description: 'Notification description number ${i + 1}',
        ),
      ),
    );
  }
}
