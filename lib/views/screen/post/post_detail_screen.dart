import 'package:flutter/material.dart';
import 'package:flutter_extension/data/model/post_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PostDetailScreen extends StatelessWidget {
  final PostModel post;

  const PostDetailScreen({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Post Detail'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
         
            Text(
              post.title,
              style: TextStyle(
                fontSize: 22.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12.h),

        
            if (post.tags.isNotEmpty)
              Wrap(
                spacing: 8.w,
                runSpacing: 8.h,
                children: post.tags.map((tag) {
                  return Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Text(
                      tag,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                  );
                }).toList(),
              ),
            SizedBox(height: 16.h),

  
            Row(
              children: [
                Icon(Icons.favorite_border, size: 18.sp, color: Theme.of(context).hintColor),
                SizedBox(width: 4.w),
                Text(
                  '${post.reactions} reactions',
                  style: TextStyle(fontSize: 13.sp, color: Theme.of(context).hintColor),
                ),
                SizedBox(width: 20.w),
                Icon(Icons.visibility_outlined, size: 18.sp, color: Theme.of(context).hintColor),
                SizedBox(width: 4.w),
                Text(
                  '${post.views} views',
                  style: TextStyle(fontSize: 13.sp, color: Theme.of(context).hintColor),
                ),
              ],
            ),
            SizedBox(height: 20.h),

            Divider(color: Theme.of(context).dividerColor),
            SizedBox(height: 20.h),

       
            Text(
              post.body,
              style: TextStyle(
                fontSize: 15.sp,
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
