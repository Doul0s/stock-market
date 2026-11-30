import 'package:equatable/equatable.dart';

class User extends Equatable {
  const User(this.id, this.email, this.balanceCents);

  final int id;
  final String email;
  final int balanceCents;

  factory User.fromMap(Map<String, Object?> m) =>
      User(m['id'] as int, m['email'] as String, m['balance_cents'] as int);

  @override
  List<Object?> get props => [id, email, balanceCents];
}