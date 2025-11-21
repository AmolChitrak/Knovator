import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../model/post.dart';
import '../repository/post_repository.dart';

part 'post_detail_event.dart';
part 'post_detail_state.dart';

class PostDetailBloc extends Bloc<PostDetailEvent, PostDetailState> {
  final PostRepository repository;

  PostDetailBloc({required this.repository}) : super(PostDetailInitial()) {
    on<LoadPostDetail>(_onLoadPostDetail);
  }

  Future<void> _onLoadPostDetail(
      LoadPostDetail event, Emitter<PostDetailState> emit) async {
    emit(PostDetailLoading());
    try {
      final post = await repository.fetchPostById(event.id);
      emit(PostDetailLoaded(post: post));
    } catch (e) {
      emit(PostDetailError(message: 'Failed to load detail: ${e.toString()}'));
    }
  }
}
