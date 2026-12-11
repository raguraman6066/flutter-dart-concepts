import 'dart:convert';

import 'package:json_practice/user.dart';

final String jsonData = '''
[
  {
    "id": 1,
    "email": "ragu@gmail.com",
    "first_name": "Janet",
    "last_name": "Kumar"
  },
  {
    "id": 2,
    "email": "arun@gmail.com",
    "first_name": "Arun",
    "last_name": "Kumar"
  },
  {
    "id": 3,
    "email": "vijay@gmail.com",
    "first_name": "Vijay",
    "last_name": "Raj"
  }
]
''';

class UserRepository {
  Future<User> fetchUser(int id) async {
    try {
      await Future.delayed(Duration(seconds: 2));
      final userList = jsonDecode(jsonData) as List;
      final userJson = userList.firstWhere(
        (element) => element['id'] == id,
        orElse: () => throw "User not found",
      );
      final user = User.fromJson(userJson);
      return user;
    } catch (e) {
      rethrow;
    }
  }
}
