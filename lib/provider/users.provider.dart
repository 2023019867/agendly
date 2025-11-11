import 'dart:math';
import 'package:flutter/material.dart';
import 'package:myapp/data/users.dart';
import 'package:myapp/models/user.dart';

class UsersProvider with ChangeNotifier {
  final Map<String, User> _itens = {...users};

  List<User> get all {
    return [..._itens.values];
  }

  int get count {
    return _itens.length;
  }

  User byIndex(int i) {
    return _itens.values.elementAt(i);
  }

  void put(User user) {
    final String? userId = user.id;

    if (userId != null &&
        userId.trim().isNotEmpty &&
        _itens.containsKey(userId)) {
      _itens.update(
        userId,
        (_) => User(
          id: userId,
          name: user.name,
          email: user.email,
          avatarUrl: user.avatarUrl,
        ),
      );
    } else {
      final id = Random().nextDouble().toString();
      _itens.putIfAbsent(
        id,
        () => User(
          id: id,
          name: user.name,
          email: user.email,
          avatarUrl: user.avatarUrl,
        ),
      );
    }
    notifyListeners();
  }

  void remove(User user) {
    if (user.id != null) {
      _itens.remove(user.id);
      notifyListeners();
    }
  }
}