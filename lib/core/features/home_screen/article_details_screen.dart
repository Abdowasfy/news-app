import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/core/features/model/top_healines_model.dart';

class ArticleDetailsScreen extends StatelessWidget {
  final Article article;

  const ArticleDetailsScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          CachedNetworkImage(
            imageUrl:
                article.urlToImage ??
                "https://static.toiimg.com/photo/msid-109960309/109960309.jpg",
            width: double.infinity,
            height: 320.h,
            fit: BoxFit.cover,
          ),

          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: 40.w,
                  height: 40.h,
                  decoration: BoxDecoration(
                    color: Colors.black45,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: const Icon(
                    Icons.arrow_back_ios_new,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),

          DraggableScrollableSheet(
            initialChildSize: .68,
            minChildSize: .68,
            maxChildSize: .95,
            builder: (context, controller) {
              return Container(
                padding: EdgeInsets.all(24.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(30.r),
                  ),
                ),
                child: SingleChildScrollView(
                  controller: controller,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        article.title ?? "",
                        style: TextStyle(
                          fontSize: 26.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 12.h),

                      Text(
                        "${article.author ?? "Unknown"} • ${article.publishedAt?.toLocal().toString().split(" ")[0] ?? ""}",
                        style: TextStyle(color: Colors.grey, fontSize: 15.sp),
                      ),

                      SizedBox(height: 24.h),

                      Text(
                        article.description ??
                            article.content ??
                            "No description available.",
                        style: TextStyle(fontSize: 18.sp, height: 1.8),
                      ),

                      SizedBox(height: 24.h),

                      if (article.content != null)
                        Text(
                          article.content!,
                          style: TextStyle(fontSize: 18.sp, height: 1.8),
                        ),

                      SizedBox(height: 40.h),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
