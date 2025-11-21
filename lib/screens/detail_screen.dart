import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:knovator/utils/appcolors.dart';

import '../bloc/post_detail_bloc.dart';
import '../repository/post_repository.dart';

class DetailScreen extends StatelessWidget {
  final int postId;
  const DetailScreen({Key? key, required this.postId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width  = MediaQuery.of(context).size.width;

    return BlocProvider(
      create: (context) =>
      PostDetailBloc(repository: context.read<PostRepository>())
        ..add(LoadPostDetail(postId)),
      child: Scaffold(
        backgroundColor: Colors.grey.shade200,

        appBar: AppBar(
          backgroundColor: AppColors.cardRead,
          elevation: 1,
          title: Text(
            'Post : $postId',
            style: TextStyle(
              color: AppColors.iconColor,
              fontWeight: FontWeight.bold,
              fontSize: width * 0.05,      // responsive title
            ),
          ),
          iconTheme: const IconThemeData(color: AppColors.iconColor),
        ),

        body: BlocBuilder<PostDetailBloc, PostDetailState>(
          builder: (context, state) {
            if (state is PostDetailLoading) {
              return Center(
                child: SizedBox(
                  height: width * 0.10,
                  width: width * 0.10,
                  child: const CircularProgressIndicator(
                    color: AppColors.iconColor,
                    strokeWidth: 3,
                  ),
                ),
              );
            }

            else if (state is PostDetailLoaded) {
              return SingleChildScrollView(
                padding: EdgeInsets.all(width * 0.04),
                child: Container(
                  padding: EdgeInsets.all(width * 0.05),
                  decoration: BoxDecoration(
                    color: AppColors.cardRead,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.iconColor.withOpacity(0.08),
                        blurRadius: height * 0.015,
                        offset: Offset(0, height * 0.005),
                      ),
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Row(
                        children: [
                          Icon(Icons.article,
                              size: width * 0.07,
                              color: AppColors.iconColor),
                          SizedBox(width: width * 0.02),
                          Text(
                            "Post Details",
                            style: TextStyle(
                              fontSize: width * 0.055,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: height * 0.03),

                      Text(
                        state.post.title,
                        style: TextStyle(
                          fontSize: width * 0.045,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      SizedBox(height: height * 0.03),

                      Text(
                        "Description",
                        style: TextStyle(
                          fontSize: width * 0.04,
                          fontWeight: FontWeight.bold,
                          color: AppColors.iconColor,
                        ),
                      ),
                      SizedBox(height: height * 0.015),
                      Text(
                        state.post.body,
                        style: TextStyle(
                          fontSize: width * 0.04,
                          height: 1.4,
                          color: AppColors.iconColor,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            else if (state is PostDetailError) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      state.message,
                      style: TextStyle(fontSize: width * 0.045),
                    ),
                    SizedBox(height: height * 0.015),
                    ElevatedButton(
                      onPressed: () =>
                          context.read<PostDetailBloc>().add(LoadPostDetail(postId)),
                      child: const Text('Retry'),
                    )
                  ],
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
