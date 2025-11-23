import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_ipker/bloc/fav/fav_bloc.dart';
import 'package:image_ipker/bloc/fav/fav_event.dart';
import 'package:image_ipker/bloc/fav/fav_state.dart';
import 'package:image_ipker/model/fav_iem_model.dart';

class FavScreen extends StatefulWidget {
  const FavScreen({super.key});

  @override
  State<FavScreen> createState() => _FavScreenState();
}

class _FavScreenState extends State<FavScreen> {
  @override
  void initState() {
    super.initState();
    context.read<FavBloc>().add(FetchFavList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('todo'),
        actions: [
          BlocBuilder<FavBloc, FavState>(
            builder: (context, state) {
              return Visibility(
                visible: state.tempFavouriteItemList.isNotEmpty ? true : false,
                child: IconButton(
                  onPressed: () {
                    context.read<FavBloc>().add(DeleteItem());
                  },
                  icon: Icon(Icons.delete, color: Colors.red),
                ),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<FavBloc, FavState>(
        builder: (context, state) {
          switch (state.listStatus) {
            case ListStatus.failure:
              return Text('Something went wrong');
            case ListStatus.loading:
              return Center(child: const CircularProgressIndicator());
            case ListStatus.success:
              return ListView.builder(
                itemCount: state.favItemModelList.length,
                itemBuilder: (context, index) {
                  final item = state.favItemModelList[index];

                  return Card(
                    child: ListTile(
                      leading: Checkbox(
                        value: item.isDeleting
                             
                             ,
                        onChanged: (value) {
                          if (value!) {
                            context.read<FavBloc>().add(SelectItem(item: item));
                          } else {
                            context.read<FavBloc>().add(
                              UnSelectItem(item: item),
                            );
                          }
                        },
                      ),
                      title: Text(item.value.toString()),
                      trailing: IconButton(
                        onPressed: () {
                          FavIemModel favouriteItemModel = FavIemModel(
                            id: item.id,
                            value: item.value.toString(),
                            isFavourite: item.isFavourite ? false : true,
                          );
                          context.read<FavBloc>().add(
                            FavItem(item: favouriteItemModel),
                          );
                        },
                        icon: Icon(
                          item.isFavourite
                              ? Icons.favorite
                              : Icons.favorite_outline,
                        ),
                      ),
                    ),
                  );
                },
              );
          }
        },
      ),
    );
  }
}
