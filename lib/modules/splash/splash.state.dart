import 'package:equatable/equatable.dart';

/// Created by Balaji Malathi on 8/19/2025 at 16:09.
enum SplashConcreteState { initial, loading, loaded, failure }

class UserState extends Equatable {
  const UserState({this.value, this.email, this.isLoading = false});

  final String? email;
  final bool isLoading;
  final String? value;

  UserState copyWith({String? email, bool? isLoading, String? value}) {
    return UserState(
      email: email ?? this.email,
      value: value ?? this.value,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  factory UserState.fromJson(Map<String, dynamic> json) {
    return UserState(email: json["email"], value: json["value"], isLoading: json["isLoading"]);
  }

  @override
  List<Object?> get props => [email, value, isLoading];
}
