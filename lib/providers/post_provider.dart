import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../models/post.dart';

class PostProvider with ChangeNotifier {
  List<Post> posts = [];
  bool isLoading = false;

  Future<void> fetchPosts() async {
    isLoading = true;
    notifyListeners();

    final url = Uri.parse('https://jsonplaceholder.typicode.com/posts');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      posts = data.map((json) => Post.fromJson(json)).toList();
    } else {
      posts = [];
    }

    isLoading = false;
    notifyListeners();
  }
}
