import 'package:image_ipker/model/fav_iem_model.dart';

class FavRepo {
  Future<List<FavIemModel>> fetchItem() async {
    await Future.delayed(const Duration(seconds: 3));

    return List.of(_generateLi(2));
  }

  List<FavIemModel> _generateLi(int length) {
    return List.generate(
      length,
      (index) => FavIemModel(id: index.toString(), value: 'Item $index'),
    );
  }
}
