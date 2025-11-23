import 'package:equatable/equatable.dart';
import 'package:image_ipker/model/fav_iem_model.dart';

abstract class FavEvent extends Equatable {
  const FavEvent();

  @override
  List<Object> get props => [];
}

class FetchFavList extends FavEvent {}

class FavItem extends FavEvent {
  final FavIemModel item;
 const FavItem({required this.item});
}

class SelectItem extends FavEvent {
  final FavIemModel item;
 const SelectItem({required this.item});
}

class UnSelectItem extends FavEvent {
  final FavIemModel item;
 const UnSelectItem({required this.item});
}
class DeleteItem extends FavEvent {
 
}