import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_managment/home_screen.dart';
import 'package:riverpod_managment/users.dart';

// Different types of Providers in Riverpod can be imported as needed
// 1. Provider
// 2. StateProvider
// 3. StateNotifier and StateNotifierProvider
// 4. ChangeNotifier and ChangeNotifierProvider
// 5. FututreProvider


final fetchUser = FutureProvider((ref) async {
  return UserRepository().fetchUser();
});
void main() {
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const HomeScreen(),
    );
  }
}
 