import 'package:flutter/material.dart';
import 'package:flutter_extension/data/model/product_model.dart';
import 'package:flutter_extension/views/base/custom_image.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductDetailScreen extends StatelessWidget {
  final ProductModel product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product.title),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            SizedBox(
              height: 300.h,
              width: double.infinity,
              child: PageView.builder(
                itemCount: product.images.isEmpty ? 1 : product.images.length,
                itemBuilder: (context, index) {
                  final imageUrl = product.images.isEmpty
                      ? product.thumbnail
                      : product.images[index];
                  return CustomImage(
                    image: imageUrl,
                    height: 300.h,
                    width: double.infinity,
                  );
                },
              ),
            ),

            Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
               
                  Text(
                    product.title,
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Text(
                        '\$${product.price.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      if (product.discountPercentage > 0)
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8.w,
                            vertical: 4.h,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.red.shade50,
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                          child: Text(
                            '-${product.discountPercentage.toStringAsFixed(1)}%',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.red,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: 12.h),

                 
                  Row(
                    children: [
                      Icon(Icons.star, size: 18.sp, color: Colors.amber),
                      SizedBox(width: 4.w),
                      Text(
                        product.rating.toStringAsFixed(1),
                        style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
                      ),
                      SizedBox(width: 16.w),
                      Icon(Icons.inventory, size: 18.sp, color: Theme.of(context).hintColor),
                      SizedBox(width: 4.w),
                      Text(
                        '${product.stock} in stock',
                        style: TextStyle(fontSize: 14.sp, color: Theme.of(context).hintColor),
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),

                  
                  Row(
                    children: [
                      _buildChip(context, product.category),
                      if (product.brand.isNotEmpty) ...[
                        SizedBox(width: 8.w),
                        _buildChip(context, product.brand),
                      ],
                    ],
                  ),
                  SizedBox(height: 16.h),

           
                  Text(
                    'Description',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    product.description,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Theme.of(context).hintColor,
                      height: 1.5,
                    ),
                  ),

                
                  if (product.tags.isNotEmpty) ...[
                    SizedBox(height: 16.h),
                    Wrap(
                      spacing: 8.w,
                      runSpacing: 8.h,
                      children: product.tags
                          .map((tag) => _buildChip(context, tag))
                          .toList(),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChip(BuildContext context, String label) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12.sp,
          color: Theme.of(context).primaryColor,
        ),
      ),
    );
  }
}
