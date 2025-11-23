import 'package:equatable/equatable.dart';
import 'package:image_ipker/model/fav_iem_model.dart';

enum ListStatus { loading, success, failure }

class FavState extends Equatable {
  final List<FavIemModel> favItemModelList;
  final List<FavIemModel> tempFavouriteItemList;
  final ListStatus listStatus;

  const FavState({
    this.favItemModelList = const [],
    this.tempFavouriteItemList = const [],
    this.listStatus = ListStatus.loading,
  });

  FavState copyWith({
    List<FavIemModel>? favouriteItemList,
    List<FavIemModel>? tempFavouriteItemList,
    ListStatus? listStatus,

  }) {
    return FavState(
      favItemModelList: favouriteItemList ?? this.favItemModelList,
      listStatus: listStatus ?? this.listStatus,
      tempFavouriteItemList: favouriteItemList ?? this.tempFavouriteItemList
    );
  }

  @override
  List<Object?> get props => [favItemModelList, listStatus, tempFavouriteItemList];
}
