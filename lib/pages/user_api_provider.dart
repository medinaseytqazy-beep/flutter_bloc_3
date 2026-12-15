// lib/pages/user_api_provider.dart

import 'dart:convert';

import 'package:flutter_bloc_3/pages/user.dart';
import 'package:http/http.dart' as http;

class UserProvider {
  // API: https://jsonplaceholder.typicode.com/users

  Future<List<User>> getUser() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/users'),
    );

    if (response.statusCode == 200) {
      final List<dynamic> userJson = json.decode(response.body);

      return userJson.map((json) => User.fromJson(json)).toList();
    } else {
      throw Exception('Error fetching users');
    }
  }
}
