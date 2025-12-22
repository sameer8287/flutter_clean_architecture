import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/localization/generated/l10n.dart';
import '../core/localization/l10n.dart';
import '../core/routes/route_names.dart';

class LandingPage extends StatelessWidget {
  final Widget child;
  final String location;

  const LandingPage({super.key, required this.child, required this.location});

  int _calculateIndex() {
    if (location.startsWith(RouteName.movies)) return 0;
    if (location.startsWith(RouteName.saved)) return 1;
    if (location.startsWith(RouteName.profile)) return 2;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = _calculateIndex();

    return Scaffold(
      body: child,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: context.l10n.home),
          BottomNavigationBarItem(icon: Icon(Icons.bookmark), label: 'Saved'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        onTap: (value) {
          switch (value) {
            case 0:
              context.goNamed(RouteName.movies);
              break;
            case 1:
              context.goNamed(RouteName.saved);
              break;
            case 2:
              context.goNamed(RouteName.profile);
              break;
          }
        },
      ),
    );
  }
}
