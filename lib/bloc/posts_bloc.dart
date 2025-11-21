import 'dart:async';
import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/post.dart';
import '../repository/post_repository.dart';
part 'posts_event.dart';
part 'posts_state.dart';

class PostsBloc extends Bloc<PostsEvent, PostsState> {
  final PostRepository repository;
  static const _cacheKey = 'cached_posts';
  static const _readIdsKey = 'read_post_ids';

  PostsBloc({required this.repository}) : super(PostsInitial()) {
    on<LoadPosts>(_onLoadPosts);
    on<RefreshPosts>(_onRefreshPosts);
    on<MarkPostRead>(_onMarkPostRead);
  }

  Future<void> _onLoadPosts(LoadPosts event, Emitter<PostsState> emit) async {
    emit(PostsLoadInProgress());
    try {
      final prefs = await SharedPreferences.getInstance();
      final cached = prefs.getString(_cacheKey);
      final savedReadJson = prefs.getString(_readIdsKey);
      final readIds = savedReadJson != null
          ? (json.decode(savedReadJson) as List<dynamic>).cast<int>().toSet()
          : <int>{};

      if (cached != null) {
        final posts = Post.listFromJson(cached);
        emit(PostsLoadSuccess(posts: posts, readPostIds: readIds));
      } else {
        // emit empty state with no data while fetching
        emit(PostsLoadSuccess(posts: [], readPostIds: readIds));
      }

      // Background sync from network
      try {
        final fresh = await repository.fetchPosts();
        // Persist
        await prefs.setString(_cacheKey, Post.listToJson(fresh));
        emit(PostsLoadSuccess(posts: fresh, readPostIds: readIds));
      } catch (e) {
        // If there was cached data we already emitted it; if none, show error
        if (cached == null) {
          emit(PostsLoadFailure(message: 'Failed loading posts: ${e.toString()}'));
        } else {
          // leave the cached data visible but add a transient failure state
          emit(PostsLoadFailure(
              message: 'Background sync failed: ${e.toString()}'));
          // After a short while, re-emit the cached success so UI can continue
          await Future.delayed(const Duration(milliseconds: 300));
          final posts = Post.listFromJson(cached);
          emit(PostsLoadSuccess(posts: posts, readPostIds: readIds));
        }
      }
    } catch (e) {
      emit(PostsLoadFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  Future<void> _onRefreshPosts(
      RefreshPosts event, Emitter<PostsState> emit) async {
    emit(PostsLoadInProgress());
    try {
      final posts = await repository.fetchPosts();
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_cacheKey, Post.listToJson(posts));

      final savedReadJson = prefs.getString(_readIdsKey);
      final readIds = savedReadJson != null
          ? (json.decode(savedReadJson) as List<dynamic>).cast<int>().toSet()
          : <int>{};

      emit(PostsLoadSuccess(posts: posts, readPostIds: readIds));
    } catch (e) {
      emit(PostsLoadFailure(message: 'Refresh failed: ${e.toString()}'));
    }
  }

  FutureOr<void> _onMarkPostRead(
      MarkPostRead event, Emitter<PostsState> emit) async {
    final current = state;
    if (current is PostsLoadSuccess) {
      final newRead = Set<int>.from(current.readPostIds)..add(event.postId);
      // persist
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_readIdsKey, json.encode(newRead.toList()));
      emit(current.copyWith(readPostIds: newRead));
    }
  }
}
