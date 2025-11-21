import 'package:flutter/material.dart';
import 'package:widget_sederhana/belajar_listview.dart';
import 'package:widget_sederhana/home_page.dart';
import 'package:widget_sederhana/settings_page.dart';
import 'package:widget_sederhana/settingsbutton_page.dart';
import 'package:widget_sederhana/slicingui_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Widget Dasar Sederhana',
      debugShowCheckedModeBanner: false,
      home: SlicinguiPage(),
    );
  }
}

