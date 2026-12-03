import 'package:flutter/material.dart';

import '../models/post.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Lab 2A: one builder for every post instead of writing each
    // NewsFeedCard by hand. Cards are only built when they scroll into view.
    return ListView.builder(
      itemCount: samplePosts.length,
      itemBuilder: (context, index) =>
          NewsFeedCard.fromPost(samplePosts[index]),
    );
  }
}
