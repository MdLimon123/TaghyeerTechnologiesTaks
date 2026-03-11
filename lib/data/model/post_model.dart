class PostListResponse {
  final List<PostModel> posts;
  final int total;
  final int skip;
  final int limit;

  PostListResponse({
    required this.posts,
    required this.total,
    required this.skip,
    required this.limit,
  });

  factory PostListResponse.fromJson(Map<String, dynamic> json) {
    return PostListResponse(
      posts: (json['posts'] as List?)
              ?.map((e) => PostModel.fromJson(e))
              .toList() ??
          [],
      total: json['total'] ?? 0,
      skip: json['skip'] ?? 0,
      limit: json['limit'] ?? 0,
    );
  }
}

class PostModel {
  final int id;
  final String title;
  final String body;
  final List<String> tags;
  final int userId;
  final int reactions;
  final int views;

  PostModel({
    required this.id,
    required this.title,
    required this.body,
    required this.tags,
    required this.userId,
    required this.reactions,
    required this.views,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    final reactionsData = json['reactions'];
    int totalReactions = 0;
    if (reactionsData is Map) {
      totalReactions = (reactionsData['likes'] ?? 0) + (reactionsData['dislikes'] ?? 0);
    } else if (reactionsData is int) {
      totalReactions = reactionsData;
    }

    return PostModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      body: json['body'] ?? '',
      tags: (json['tags'] as List?)?.map((e) => e.toString()).toList() ?? [],
      userId: json['userId'] ?? 0,
      reactions: totalReactions,
      views: json['views'] ?? 0,
    );
  }
}
