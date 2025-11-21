import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:knovator/utils/appcolors.dart';

import '../bloc/posts_bloc.dart';
import '../model/post.dart';
import '../widgets/post_card_widget.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late PostsBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = context.read<PostsBloc>();
    _bloc.add(LoadPosts());
  }

  Future<void> _onRefresh() async {
    _bloc.add(RefreshPosts());
    await _bloc.stream.firstWhere((s) => s is! PostsLoadInProgress);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.iconColor,
        elevation: 2,
        title: const Text(
          'Home Screen',
          style: TextStyle(
            color: AppColors.iconColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: AppColors.iconColor),
            onPressed: () => _bloc.add(RefreshPosts()),
          ),
        ],
        iconTheme: const IconThemeData(color: AppColors.iconColor),
      ),

      body: Container(
        color: AppColors.cardRead,
        child: BlocConsumer<PostsBloc, PostsState>(
          listener: (context, state) {
            if (state is PostsLoadFailure) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          builder: (context, state) {
            if (state is PostsLoadInProgress) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is PostsLoadSuccess) {
              final posts = state.posts;

              if (posts.isEmpty) {
                return RefreshIndicator(
                  onRefresh: _onRefresh,
                  child: ListView(
                    children: const [
                      SizedBox(height: 200),
                      Center(child: Text('No posts found')),
                    ],
                  ),
                );
              }

              return RefreshIndicator(
                onRefresh: _onRefresh,
                child: ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: posts.length,
                  itemBuilder: (context, index) {
                    final Post p = posts[index];
                    final bool isRead = state.readPostIds.contains(p.id);
                    return postCardWidget(
                      post: p,
                      isRead: isRead,
                      onTap: () {
                        _bloc.add(MarkPostRead(p.id));
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => DetailScreen(postId: p.id),
                          ),
                        );
                      },
                    );
                  },
                ),
              );
            }

            if (state is PostsLoadFailure) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(state.message),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () => _bloc.add(LoadPosts()),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }
            return const Center(child: Text('No data'));
          },
        ),
      ),
    );
  }
}
