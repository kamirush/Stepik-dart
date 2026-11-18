import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/user.dart';

class UserApiProvider {
  Future<List<User>> getUsers() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/users'),
    );

    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      return body.map((dynamic item) => User.fromJson(item)).toList();
    } else {
      throw Exception('Ошибка загрузки пользователей');
    }
  }
}