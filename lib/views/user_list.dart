import 'package:flutter/material.dart';
import 'package:myapp/component/user_com.dart';
import 'package:myapp/provider/users.provider.dart';
import 'package:provider/provider.dart';
import 'package:myapp/routes/app_routes.dart';

class UserList extends StatelessWidget {
  const UserList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Usuários'),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.of(context).pushNamed(AppRoutes.USER_FORM);
            },
          ),
        ],
      ),
      body: Consumer<UsersProvider>(
        builder: (context, users, child) => ListView.builder(
          itemCount: users.count,
          itemBuilder: (ctx, i) => UserCom(users.byIndex(i)),
        ),
      ),
    );
  }
}
