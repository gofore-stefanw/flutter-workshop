import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Simple List')),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(32.0),
            child: DeviceList(),
          ),
        ),
      ),
    );
  }
}

class DeviceList extends StatelessWidget {
  const DeviceList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 20,
      children: [
        DeviceListItem(name: 'Item1'),
        DeviceListItem(name: 'Item2'),
        DeviceListItem(name: 'Item3'),
      ],
    );
  }
}

class DeviceListItem extends StatelessWidget {
  const DeviceListItem({super.key, required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Text(name);
  }
}
