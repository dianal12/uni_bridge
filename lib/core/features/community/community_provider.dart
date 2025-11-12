import 'package:flutter/material.dart';

class CommunityComment {
  final String author;
  final String content;
  final DateTime createdAt;
  CommunityComment({required this.author, required this.content, required this.createdAt});
}

class CommunityPost {
  final String author;
  final String content;
  final String category;
  int likes;
  final DateTime createdAt;
  final List<CommunityComment> comments;

  CommunityPost({
    required this.author,
    required this.content,
    required this.category,
    this.likes = 0,
    required this.createdAt,
    List<CommunityComment>? comments,
  }) : comments = comments ?? [];
}

class CommunityProvider extends ChangeNotifier {
  final List<CommunityPost> _posts = [
    CommunityPost(
      author: '김민지',
      content: '처음으로 한국에 와서 친구를 사귀고 싶어요 🥰',
      category: '자유게시판',
      likes: 5,
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      comments: [
        CommunityComment(author: 'Alex', content: '안녕하세요! 저도 신입이에요, 연락해요!', createdAt: DateTime.now().subtract(const Duration(hours: 1))),
      ],
    ),
    CommunityPost(
      author: 'Alex',
      content: 'TOPIK 6급 목표 공부 루틴 공유해요 📚',
      category: '학업/시험',
      likes: 8,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  List<CommunityPost> get posts => List.unmodifiable(_posts);

  void addPost(String author, String content, String category) {
    _posts.insert(
      0,
      CommunityPost(
        author: author,
        content: content,
        category: category,
        createdAt: DateTime.now(),
      ),
    );
    notifyListeners();
  }

  void likePost(int index) {
    _posts[index].likes++;
    notifyListeners();
  }

  void addComment(int postIndex, String author, String content) {
    _posts[postIndex].comments.add(CommunityComment(author: author, content: content, createdAt: DateTime.now()));
    notifyListeners();
  }
}