import 'package:flutter/material.dart';

import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});
  static const List<Map<String, dynamic>> posts = [
    {
      'user': 'Lawrence Salvador',
      'text': 'Kamusta',
      'likes': 100,
      'date': 'October 11',
      'image': false,
    },
    {
      'user': 'User Two',
      'text': 'Holiday season!',
      'likes': 200,
      'date': 'December 2',
      'image': true,
    },
    {
      'user': 'User Three',
      'text': 'Good morning',
      'likes': 35,
      'date': 'December 3',
      'image': false,
    },
    {
      'user': 'User Four',
      'text': 'Look at this view',
      'likes': 80,
      'date': 'December 3',
      'image': true,
    },
    {
      'user': 'User Five',
      'text': 'Study time',
      'likes': 12,
      'date': 'December 4',
      'image': false,
    },
    {
      'user': 'User Six',
      'text': 'Lunch break',
      'likes': 56,
      'date': 'December 4',
      'image': true,
    },
    {
      'user': 'User Seven',
      'text': 'Weekend plans?',
      'likes': 41,
      'date': 'December 5',
      'image': false,
    },
    {
      'user': 'User Eight',
      'text': 'Flutter is fun',
      'likes': 150,
      'date': 'December 5',
      'image': true,
    },
    {
      'user': 'User Nine',
      'text': 'Almost done!',
      'likes': 22,
      'date': 'December 6',
      'image': false,
    },
    {
      'user': 'User Ten',
      'text': 'Last post',
      'likes': 99,
      'date': 'December 6',
      'image': true,
    },
  ];
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, i) {
        final p = posts[i];
        return NewsFeedCard(
          userName: p['user'],
          postContent: p['text'],
          numOfLikes: p['likes'],
          date: p['date'],
          hasImage: p['image'],
        );
      },
    );
  }
}
