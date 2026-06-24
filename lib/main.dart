import 'package:device_management/pages/cycling_page.dart';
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
                children: [
                  NavigationItem(
                    text: "Indoor-Bouldering",
                    route: MaterialPageRoute(
                      builder: (context) => IndoorBoulderPage(),
                    ),
                  ),
                  NavigationItem(
                    text: "Outdoor-Bouldering",
                    route: MaterialPageRoute(
                      builder: (context) => OutdoorBoulderPage(),
                    ),
                  ),
                  NavigationItem(
                    text: "Cycling",
                    route: MaterialPageRoute(
                      builder: (context) => CyclingPage(),
                    ),
                  ),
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
  const NavigationItem({super.key, required this.text, required this.route});

  final String text;

  final MaterialPageRoute route;

  @override
  Widget build(BuildContext context) {
    const textStyle = TextStyle(fontSize: 18, color: Colors.black);
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(route);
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
