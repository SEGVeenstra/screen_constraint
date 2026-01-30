import 'package:flutter/material.dart';
import 'package:screen_constraint/screen_constraint/constrained_screen.dart';
import 'package:screen_constraint/screen_constraint/screen_constraint.dart';

void main() {
  runApp(ScreenConstraint(width: 400, child: const MainApp()));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: SingleChildWithColumnContent());
  }
}

class ListViewContent extends StatelessWidget {
  const ListViewContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemBuilder: (context, index) => ConstrainedScreen(
          child: ColoredBox(
            color: index % 2 == 0 ? Colors.amberAccent : Colors.cyanAccent,
            child: ListTile(title: Text('Item $index')),
          ),
        ),
      ),
    );
  }
}

class SingleChildWithColumnContent extends StatelessWidget {
  const SingleChildWithColumnContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: List.generate(
            200,
            (index) => ConstrainedScreen(
              child: ColoredBox(
                color: index % 2 == 0 ? Colors.amberAccent : Colors.cyanAccent,
                child: ListTile(title: Text('Item $index')),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
