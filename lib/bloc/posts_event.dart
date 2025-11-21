part of 'posts_bloc.dart';

abstract class PostsEvent extends Equatable {
  const PostsEvent();
  @override
  List<Object?> get props => [];
}

class LoadPosts extends PostsEvent {}

class RefreshPosts extends PostsEvent {}

class MarkPostRead extends PostsEvent {
  final int postId;
  const MarkPostRead(this.postId);

  @override
  List<Object?> get props => [postId];
}
