import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:image_ipker/bloc/fav/fav_bloc.dart';
import 'package:image_ipker/bloc/image_picker/image_picker_bloc.dart';
import 'package:image_ipker/bloc/posts/posts_block.dart';
import 'package:image_ipker/bloc/posts/posts_state.dart';
import 'package:image_ipker/bloc/todo/todo_bloc.dart';
import 'package:image_ipker/repository/fav_repo.dart';
import 'package:image_ipker/repository/post_repo.dart';

import 'package:image_ipker/ui/login_screen.dart';

import 'package:image_ipker/utils/image_picker_utils.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_)=> ImagePickerBloc(ImagePickerUtils())),
        // BlocProvider(create: (_)=> CounterBloc(CounterState)),
        BlocProvider(create: (_)=> TodoBloc()),
        BlocProvider(create: (_)=> FavBloc(FavRepo())),
        BlocProvider(create: (_)=> PostsBlock(PostRepo(), PostStatus.loading))
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: LoginScreen()
      ),
    );
  }
}
