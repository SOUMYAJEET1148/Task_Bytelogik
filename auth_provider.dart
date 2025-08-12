import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'user.dart';

final _users = <String, String>{};

final authProvider = StateProvider<User?>((ref) => null);

class AuthService {

  bool signup(String username, String password) {
    if (_users.containsKey(username)) {
      return false; 
    }
    _users[username] = password;
    return true;
  }

  
  bool login(String username, String password, WidgetRef ref) {
    if (_users[username] == password) {
      ref.read(authProvider.notifier).state =
          User(username: username, password: password);
      return true;
    }
    return false;
  }

  void logout(WidgetRef ref) {
    ref.read(authProvider.notifier).state = null;
  }
}
