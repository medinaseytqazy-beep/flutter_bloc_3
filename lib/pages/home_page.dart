// lib/pages/home_page.dart
import 'package:flutter_bloc_3/pages/user_bloc.dart';
import 'package:flutter_bloc_3/pages/user_repository.dart';
import 'package:flutter_bloc_3/pages/action_buttons.dart';
import 'package:flutter_bloc_3/pages/user_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  final usersRepository = UsersRepository();

  @override
  Widget build(BuildContext context) {
    return BlocProvider<UserBloc>(
      create: (context) => UserBloc(usersRepository: usersRepository),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(title: Text('Users List'), centerTitle: true),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            ActionButtons(),
            Expanded(child: UserList()),
          ],
        ),
      ),
    );
  }
}
