import 'package:device_management/pages/indoor_boulder_page.dart';
import 'package:device_management/pages/outdoor_boulder_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: NavMenu());
  }
}

class NavMenu extends StatelessWidget {
  const NavMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Device Management"), elevation: 10.0),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 8.0),
        child: SafeArea(
          child: ConstrainedBox(
            constraints: const BoxConstraints.expand(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                spacing: 16.0,
                children: const [
                  NavigationItem(text: "Indoor-Bouldering"),
                  NavigationItem(text: "Outdoor-Bouldering"),
                  NavigationItem(text: "Cycling"),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class NavigationItem extends StatelessWidget {
  const NavigationItem({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    const textStyle = TextStyle(fontSize: 18, color: Colors.black);
    return GestureDetector(
      onTap: () {
        // Handle navigation here
        print("Tapped on $text");
      },
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(text, style: textStyle),
              Icon(Icons.arrow_forward),
            ],
          ),
        ),
      ),
    );
  }
}
