import 'package:flutter/material.dart';
import 'package:flutter_extension/controller/post_controller.dart';
import 'package:flutter_extension/views/base/custom_loading.dart';
import 'package:flutter_extension/views/screen/post/post_detail_screen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class PostsScreen extends StatefulWidget {
  const PostsScreen({super.key});

  @override
  State<PostsScreen> createState() => _PostsScreenState();
}

class _PostsScreenState extends State<PostsScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      Get.find<PostController>().loadMore();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Posts'),
        centerTitle: true,
      ),
      body: GetBuilder<PostController>(
        builder: (controller) {
       
          if (controller.isLoading) {
            return const Center(child: CustomLoading(size: 40));
          }

        
          if (controller.hasError) {
            return _buildErrorWidget(controller);
          }

      
          if (controller.posts.isEmpty) {
            return _buildEmptyWidget(controller);
          }

          return RefreshIndicator(
            onRefresh: () => controller.getPosts(refresh: true),
            child: ListView.builder(
              controller: _scrollController,
              padding: EdgeInsets.all(12.w),
              itemCount: controller.posts.length + (controller.hasMore ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == controller.posts.length) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    child: const Center(child: CustomLoading(size: 30)),
                  );
                }

                final post = controller.posts[index];
                return GestureDetector(
                  onTap: () {
                    Get.to(() => PostDetailScreen(post: post));
                  },
                  child: Card(
                    margin: EdgeInsets.only(bottom: 12.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            post.title,
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            post.body,
                            style: TextStyle(
                              fontSize: 13.sp,
                              color: Theme.of(context).hintColor,
                              height: 1.4,
                            ),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 12.h),
                          Row(
                            children: [
                              Icon(
                                Icons.favorite_border,
                                size: 16.sp,
                                color: Theme.of(context).hintColor,
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                '${post.reactions}',
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: Theme.of(context).hintColor,
                                ),
                              ),
                              SizedBox(width: 16.w),
                              Icon(
                                Icons.visibility_outlined,
                                size: 16.sp,
                                color: Theme.of(context).hintColor,
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                '${post.views}',
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: Theme.of(context).hintColor,
                                ),
                              ),
                              const Spacer(),
                              if (post.tags.isNotEmpty)
                                ...post.tags.take(2).map(
                                      (tag) => Padding(
                                        padding: EdgeInsets.only(left: 6.w),
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 8.w,
                                            vertical: 2.h,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Theme.of(context)
                                                .primaryColor
                                                .withOpacity(0.1),
                                            borderRadius:
                                                BorderRadius.circular(10.r),
                                          ),
                                          child: Text(
                                            tag,
                                            style: TextStyle(
                                              fontSize: 10.sp,
                                              color: Theme.of(context).primaryColor,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildErrorWidget(PostController controller) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 60.sp, color: Colors.red.shade300),
            SizedBox(height: 16.h),
            Text(
              controller.errorMessage,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16.sp),
            ),
            SizedBox(height: 16.h),
            ElevatedButton.icon(
              onPressed: () => controller.getPosts(refresh: true),
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyWidget(PostController controller) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.article_outlined, size: 60.sp, color: Theme.of(context).hintColor),
          SizedBox(height: 16.h),
          Text(
            'No posts found',
            style: TextStyle(fontSize: 16.sp, color: Theme.of(context).hintColor),
          ),
          SizedBox(height: 16.h),
          ElevatedButton.icon(
            onPressed: () => controller.getPosts(refresh: true),
            icon: const Icon(Icons.refresh),
            label: const Text('Retry'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).primaryColor,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
