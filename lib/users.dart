import 'dart:convert';
import 'package:http/http.dart' as http;

class Users {
  final String name;
  final int age;

  const Users({required this.name, required this.age});
}

// class UserNotifier extends StateNotifier<Users>{
//   UserNotifier(super.state);

//   void updateName(String name){
//     state=Users(name: name, age: state.age);
//   }

//   void updateAge(int age){
//     state=Users(name: state.name, age: age);
//   }
// }


class User {
  final int id;
  final String name;
  final String email;

  User({
    required this.id,
    required this.name,
    required this.email,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
    );
  }
}

class UserRepository{
  Future<User> fetchUser() async {
   const url = "https://jsonplaceholder.typicode.com/users/1";
  final response = await http.get(Uri.parse(url));
  final data = jsonDecode(response.body);
  return User.fromJson(data);
  }
}
