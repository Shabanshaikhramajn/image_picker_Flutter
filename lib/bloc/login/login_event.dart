import 'package:equatable/equatable.dart';

abstract class LoginEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class EmailFetch extends LoginEvent {
  final String email;
   EmailFetch({required this.email});

  @override
  List<Object> get props => [email];
}

class PassFetch extends LoginEvent {
  final String password;
   PassFetch({required this.password});

  @override
  List<Object> get props => [password];
}

class LoginHit extends LoginEvent {
  final String email;
  final String password;
   LoginHit({required this.email, required this.password});

  @override
  List<Object> get props => [email, password];
}
