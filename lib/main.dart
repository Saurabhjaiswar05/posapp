import 'package:bcs/auth/login_page.dart';
import 'package:bcs/home/home_page.dart';
import 'package:bcs/services/manageapiservice.dart';
import 'package:flutter/material.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  bool loggedIn = await ManageApiServices.isLoggedIn();
  runApp(MyApp(isLoggedIn: loggedIn));
}


class MyApp extends StatefulWidget {
  final bool isLoggedIn;
  MyApp({Key? key, required this.isLoggedIn}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: widget.isLoggedIn ? HomePage() : LoginPage(), 
    );
  }
}
