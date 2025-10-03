import 'package:calculator/screens/home_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const Claculator());
}

class Claculator extends StatelessWidget {
  const Claculator({super.key});
  

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        fontFamily: 'PermanentMarker',
      ),
      debugShowCheckedModeBanner: false,
      routes: {
        HomePage.routeName: (context) => HomePage(),
      },
      initialRoute: HomePage.routeName,
    );
  }
}
