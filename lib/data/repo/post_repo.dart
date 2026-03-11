import 'package:flutter_extension/data/api/api_client.dart';
import 'package:flutter_extension/data/api/api_constant.dart';
import 'package:flutter_extension/data/model/post_model.dart';

class PostRepo {
  final ApiClient apiClient;

  PostRepo({required this.apiClient});

  Future<PostListResponse> getPosts({int limit = 10, int skip = 0}) async {
    final response = await apiClient.getData(
      ApiConstant.POSTS,
      query: {'limit': limit, 'skip': skip},
    );
    return PostListResponse.fromJson(response.data);
  }

  Future<PostModel> getPostDetail(int id) async {
    final response = await apiClient.getData('${ApiConstant.POSTS}/$id');
    return PostModel.fromJson(response.data);
  }
}
