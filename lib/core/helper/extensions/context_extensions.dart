import 'package:flutter/cupertino.dart';

import '../service/theme_service.dart';

extension Height on BuildContext {
  double get height {
    return MediaQuery.of(this).size.height;
  }
}

extension Width on BuildContext {
  double get width {
    return MediaQuery.of(this).size.width;
  }
}
extension Fonts on BuildContext {
  double get fontExtraSmall {
    return MediaQuery.of(this).size.width >= 1300 ? 14 : 10;
  }
  double get fontSmall {
    return MediaQuery.of(this).size.width >= 1300 ? 16 : 12;
  }
  double get fontDefault {
    return MediaQuery.of(this).size.width >= 1300 ? 18 : 14;
  }
  double get fontLarge {
    return MediaQuery.of(this).size.width >= 1300 ? 20 : 16;
  }
  double get fontExtraLarge {
    return MediaQuery.of(this).size.width >= 1300 ? 22 : 18;
  }
  double get fontOverLarge {
    return MediaQuery.of(this).size.width >= 1300 ? 28 : 24;
  }
  double get fontMaxLarge {
    return MediaQuery.of(this).size.width >= 1300 ? 35 : 30;
  }
}
extension ColorS on BuildContext {
  Color get black {
    return const Color(0xff151716);
  }
  Color get white {
    return const Color(0xffffffff);
  }
  Color get baseColor {
    return ThemeService.isDarkTheme?const Color(0xffffffff):const Color(0xf0000000);
  }
  Color get inverterColor {
    return !ThemeService.isDarkTheme?const Color(0xffffffff):const Color(0xf0000000);
  }
  Color get gray {
    return const Color(0xff898b8d);
  }
  Color get boldGray {
    return const Color(0xff696a6d);
  }
  Color get iconColor {
    return const Color(0xff5f6160);
  }
  Color get pColor {
    return const Color(0xff1dab61);
  }
  Color get green {
    return const Color(0xff23a663);
  }
}



