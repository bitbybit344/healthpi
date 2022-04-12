import 'package:flutter/material.dart';
import 'package:healthpi/screens/home_page.dart';
import 'package:healthpi/screens/profile_page.dart';
import 'package:healthpi/screens/search_doc_res.dart';
import 'package:healthpi/screens/sign_up_page.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        //

        primarySwatch: Colors.blue,
      ),

      home: LoginPage(),

    );
  }
}
