import 'package:device_management/pages/cycling_page.dart';
import 'package:device_management/pages/indoor_boulder_page.dart';
import 'package:device_management/pages/outdoor_boulder_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

void main() {
  runApp(const MainApp());
}

final _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      name: 'home',
      path: '/',
      builder: (context, state) => const NavMenu(),
    ),
    GoRoute(
      name: 'indoor_bouldering',
      path: '/indoor-bouldering',
      builder: (context, state) => const IndoorBoulderPage(),
    ),
    GoRoute(
      name: 'outdoor_bouldering',
      path: '/outdoor-bouldering',
      builder: (context, state) => const OutdoorBoulderPage(),
    ),
    GoRoute(
      name: 'cycling',
      path: '/cycling',
      builder: (context, state) => const CyclingPage(),
    ),
  ],
);

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(routerConfig: _router);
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
                  NavigationItem(
                    text: "Indoor-Bouldering",
                    route: '/indoor-bouldering',
                  ),
                  NavigationItem(
                    text: "Outdoor-Bouldering",
                    route: '/outdoor-bouldering',
                  ),
                  NavigationItem(text: "Radfahren", route: '/cycling'),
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
  final String route;

  @override
  Widget build(BuildContext context) {
    const textStyle = TextStyle(fontSize: 18, color: Colors.black);
    return GestureDetector(
      onTap: () {
        context.go(route);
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
