import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_ipker/bloc/posts/posts_events.dart';
import 'package:image_ipker/bloc/posts/posts_state.dart';
import 'package:image_ipker/model/post_model.dart';
import 'package:image_ipker/repository/post_repo.dart';

class PostsBlock extends Bloc<PostsEvents, PostsState> {
  List<PostModel> postModelList = [];
  PostStatus postStatus;
  PostRepo postRepo;
  PostsBlock(this.postRepo, this.postStatus) : super(PostsState()) {
    on<PostsFetched>(fetchPosts);
    on<PostsDeleted>(deletePosts);
  }

  void fetchPosts(PostsFetched event, Emitter<PostsState> emit) async {
    postModelList = await postRepo.getComments();

    emit(
      state.copyWith(
        postModelList: postModelList,
        postStatus: PostStatus.success,
      ),
    );
  }

  void deletePosts(PostsDeleted event, Emitter<PostsState> emit) async {
    // postModelList.removeAt(event.index);
    final updatedList = List<PostModel>.from(state.postModelList)
      ..removeAt(event.index);

    emit(
      state.copyWith(
        postModelList: updatedList,
        postStatus: PostStatus.success,
      ),
    );
  }
}
