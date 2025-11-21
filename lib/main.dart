import 'package:flutter/material.dart';
import 'package:flutter_application_11/providers/auth_provider.dart';
import 'package:flutter_application_11/providers/cart_provider.dart';
import 'package:flutter_application_11/providers/products_provider.dart';
import 'package:flutter_application_11/screens/login_page.dart';

import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (context) => AuthProvider()),
      ChangeNotifierProvider(create: (context)=> ProductsProvider()),
ChangeNotifierProvider(create: (context)=> CartProvider()),
      ],
      child: MaterialApp(home: LoginPage()),
    );
  }
}
