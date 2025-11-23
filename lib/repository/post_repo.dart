import 'dart:convert';

import 'package:image_ipker/model/post_model.dart';
import 'package:http/http.dart' as https;

class PostRepo {
  Future<List<PostModel>> getComments() async {
    try {
      final response = await https.get(
        Uri.parse("https://jsonplaceholder.typicode.com/posts/1/comments"),
      );
  print('result is ${response.body}');
      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        final List<PostModel> postModelList = jsonList
            .map((e) => PostModel.fromJson(e))
            .toList();
        return postModelList;
      } else {
        return [];
      }
    } catch (e, stackTrace) {
      print(e.toString());
      print(stackTrace.toString());
      return [];
    }
  }
}
