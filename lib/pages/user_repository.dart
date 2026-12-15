// lib/pages/user_repository.dart
import 'package:flutter_bloc_3/pages/user.dart';
import 'package:flutter_bloc_3/pages/user_api_provider.dart';

class UsersRepository {
  UserProvider _usersProvider = UserProvider();
  Future<List<User>> getAllUsers() => _usersProvider.getUser();
}
