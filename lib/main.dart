import 'package:flutter/material.dart';
import 'package:project1/column_widget.dart';
import 'package:project1/ui/product_form.dart';
import 'package:project1/row_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Produkform(),
      ),
    );
  }
}