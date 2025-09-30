import 'package:flutter/material.dart';
import '../../screens/posts_screen.dart';
import '../../screens/post_detail_screen.dart';
import '../../models/post.dart';

class AppRouter {
  static const String postsRoute = '/posts';
  static const String postDetailRoute = '/post-detail';

  static Map<String, WidgetBuilder> get routes => {
    postsRoute: (_) => const PostsScreen(),
    postDetailRoute: (context) {
      final post = ModalRoute.of(context)?.settings.arguments as Post?;
      if (post == null) {
        return const PostsScreen(); // Fallback si no hay argumentos
      }
      return PostDetailScreen(post: post);
    },
  };

  // Método helper para navegar al detalle del post
  static void navigateToPostDetail(BuildContext context, Post post) {
    Navigator.pushNamed(
      context,
      postDetailRoute,
      arguments: post,
    );
  }
}
