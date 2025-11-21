part of 'posts_bloc.dart';

abstract class PostsState extends Equatable {
  const PostsState();
  @override
  List<Object?> get props => [];
}

class PostsInitial extends PostsState {}

class PostsLoadInProgress extends PostsState {}

class PostsLoadSuccess extends PostsState {
  final List<Post> posts;
  final Set<int> readPostIds;

  const PostsLoadSuccess({required this.posts, required this.readPostIds});

  PostsLoadSuccess copyWith({
    List<Post>? posts,
    Set<int>? readPostIds,
  }) {
    return PostsLoadSuccess(
      posts: posts ?? this.posts,
      readPostIds: readPostIds ?? this.readPostIds,
    );
  }

  @override
  List<Object?> get props => [posts, readPostIds];
}

class PostsLoadFailure extends PostsState {
  final String message;
  const PostsLoadFailure({required this.message});

  @override
  List<Object?> get props => [message];
}
