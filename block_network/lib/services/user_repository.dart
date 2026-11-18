import '../model/user.dart';
import 'user_api_provider.dart';

class UserRepository {
  final UserApiProvider _apiProvider = UserApiProvider();

  Future<List<User>> getAllUsers() => _apiProvider.getUsers();
}