import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_ipker/bloc/fav/fav_event.dart';
import 'package:image_ipker/bloc/fav/fav_state.dart';
import 'package:image_ipker/model/fav_iem_model.dart';
import 'package:image_ipker/repository/fav_repo.dart';

class FavBloc extends Bloc<FavEvent, FavState> {
  List<FavIemModel> favouriteList = [];
  List<FavIemModel> tempFavouriteList = [];
  FavRepo favRepo;

  FavBloc(this.favRepo) : super(const FavState()) {
    on<FetchFavList>(fetchFavList);
    on<FavItem>(addFavouriteItem);
    on<SelectItem>(_selectItem);
    on<UnSelectItem>(_unselectItem);
    on<DeleteItem>(_deleteItem);
  }

  void fetchFavList(FetchFavList event, Emitter<FavState> emit) async {
    favouriteList = await favRepo.fetchItem();
    emit(
      state.copyWith(
        favouriteItemList: List.from(favouriteList),
        listStatus: ListStatus.success,
      ),
    );
  }

  void addFavouriteItem(FavItem event, Emitter<FavState> emit) async {
    final index = favouriteList.indexWhere(
      (element) => element.id == event.item.id,
    );
    if (event.item.isFavourite) {
      if (tempFavouriteList.contains(favouriteList[index])) {
        tempFavouriteList.remove(favouriteList[index]);
        tempFavouriteList.add(event.item);
      }
    } else {}

    favouriteList[index] = event.item;
    emit(
      state.copyWith(
        favouriteItemList: List.from(favouriteList),
        tempFavouriteItemList: List.from(tempFavouriteList),
      ),
    );
  }

  void _selectItem(SelectItem event, Emitter<FavState> emit) async {
    final updatedList = favouriteList.map((item) {
      if (item.id == event.item.id) {
        return item.copyWith(isDeleting: true);
      }
      return item;
    }).toList();
    emit(state.copyWith(favouriteItemList: updatedList));
  }

  void _unselectItem(UnSelectItem event, Emitter<FavState> emit) async {
    final updatedList = favouriteList.map((item) {
      if (item.id == event.item.id) {
        return item.copyWith(isDeleting: false);
      }
      return item;
    }).toList();
    emit(state.copyWith(favouriteItemList: updatedList));
  }

  void _deleteItem(DeleteItem event, Emitter<FavState> emit) async {
  
      favouriteList.removeWhere((element) => element.isDeleting == true);
    
emit(state.copyWith(favouriteItemList: List.from(favouriteList)));
  }
}
