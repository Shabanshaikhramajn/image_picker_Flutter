import 'package:equatable/equatable.dart';
import 'package:image_ipker/model/post_model.dart';

enum PostStatus { loading, success, error }

class PostsState extends Equatable {
  final List<PostModel> postModelList;
  final PostStatus postStatus;

  const PostsState({
    this.postModelList = const [],
    this.postStatus = PostStatus.loading,
  });

  PostsState copyWith({
    List<PostModel>? postModelList,
    PostStatus? postStatus,
  }) {
    return PostsState(
      postModelList: postModelList ?? this.postModelList,
      postStatus: postStatus ?? this.postStatus,
    );
  }

  @override
  List<Object?> get props => [postModelList, postStatus];
}
