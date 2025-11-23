import 'package:equatable/equatable.dart';

abstract class PostsEvents extends Equatable {
  const PostsEvents();
  @override
  List<Object?> get props => [];
}

class PostsFetched extends PostsEvents {}

class PostsDeleted extends PostsEvents {
  final int index;
  const PostsDeleted(this.index);

  @override
  List<Object?> get props => [index];
}
