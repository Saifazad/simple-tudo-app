import 'package:flutter/material.dart';
import 'package:tudo_app/layouts/responsive_layouts.dart';
import 'package:tudo_app/screens/desktop.dart';
import 'package:tudo_app/screens/mobile.dart';
import 'package:tudo_app/screens/tablet.dart';

void main(){
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ResponsiveLayouts(mobile: Mobile(), tablet: Tablet(), desktop: Desktop()),

    ); 
  }
}
