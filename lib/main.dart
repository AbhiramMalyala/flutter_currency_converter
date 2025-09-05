import 'package:flutter/material.dart';
import './currency_converter_material_page_stateful.dart';

void main() {
  runApp(App());
}

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Currency_con());
  }
}
