import 'package:equatable/equatable.dart';

class PostModel extends Equatable {
  PostModel({
    required this.postId,
    required this.name,
    required this.email,
    required this.body,
  });

  final int postId;
  final String name;
  final String email;
  final String body;

  PostModel copyWith({
    int? postId,
    String? name,
    String? email,
    String? body,
  }) {
    return PostModel(
      postId: postId ?? this.postId,
      name: name ?? this.name,
      email: email ?? this.email,
      body: body ?? this.body,
    );
  }

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      postId: json['postId'],
      name: json['name'],
      email: json['name'],
      body: json['body'],
    );
  }

  @override
  List<Object?> get props => [postId, name, email, body];
}
