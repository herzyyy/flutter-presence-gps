import 'package:flutter/widgets.dart';

class Responsive {
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 600;
  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 600 &&
      MediaQuery.of(context).size.width < 1024;
  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1024;

  static double maxWidthForContext(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width >= 1024) return 960;
    if (width >= 600) return 720;
    return width * 0.95;
  }
}
