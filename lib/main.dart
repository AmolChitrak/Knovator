// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'repository/post_repository.dart';
import 'bloc/posts_bloc.dart';
import 'screens/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final postRepository = PostRepository();

  runApp(MyApp(postRepository: postRepository));
}

class MyApp extends StatelessWidget {
  final PostRepository postRepository;
  const MyApp({Key? key, required this.postRepository}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<PostRepository>.value(
      value: postRepository,
      child: MultiBlocProvider(
        providers: [
          BlocProvider<PostsBloc>(
            create: (context) => PostsBloc(repository: postRepository),
          ),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Posts BLoC Demo',
          theme: ThemeData(
            primarySwatch: Colors.indigo,
          ),
          home: const SplashScreen(),
        ),
      ),
    );
  }
}
