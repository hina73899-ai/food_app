import 'package:material_ui/material_ui.dart';

class AppTextStyles {
  // Common Font Families
  static const String leagueSpartan = 'League Spartan';
  static const String inter = 'Inter';

  // ==========================================
  // LEAGUE SPARTAN TEXT STYLES
  // ==========================================

  /// Body - For 12, 14, 13, 16, 15 sizes (Medium - w500)
  static const TextStyle bodyMedium14 = TextStyle(
    fontSize: 14,
    fontFamily: leagueSpartan,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
  );

  /// Heading - For 17, 30 sizes (Extra Bold - w800)
  static const TextStyle headingExtraBold24 = TextStyle(
    fontSize: 24,
    fontFamily: leagueSpartan,
    fontWeight: FontWeight.w800,
    letterSpacing: 0,
  );

  /// Sub-Heading - For 17, 12 sizes (Bold - w700)
  static const TextStyle subHeadingBold24 = TextStyle(
    fontSize: 24,
    fontFamily: leagueSpartan,
    fontWeight: FontWeight.w700,
    letterSpacing: 0,
  );

  /// Large Body - For 20, 25 sizes (Regular - w400)
  static const TextStyle largeBodyRegular20 = TextStyle(
    fontSize: 20,
    fontFamily: leagueSpartan,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 20 / 14,
  );

  /// Small Body - For 20, 12, 15, 17 sizes (Regular - w400)
  static const TextStyle smallBodyRegular20 = TextStyle(
    fontSize: 20,
    fontFamily: leagueSpartan,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
  );

  /// Body Medium Variant - For 24, 33, 30 sizes (Medium - w500)
  static const TextStyle bodyMedium24 = TextStyle(
    fontSize: 24,
    fontFamily: leagueSpartan,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
  );

  /// Button - For 17, 16 sizes (Medium - w500)
  static const TextStyle button17 = TextStyle(
    fontSize: 17,
    fontFamily: leagueSpartan,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.5,
    height: 17 / 20,
  );

  /// Text Above Field - For 20 size (Medium - w500)
  static const TextStyle textAboveField20 = TextStyle(
    fontSize: 20,
    fontFamily: leagueSpartan,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
  );

  /// Text In Field - For 20 size (Regular - w400)
  static const TextStyle textInField20 = TextStyle(
    fontSize: 20,
    fontFamily: leagueSpartan,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
  );

  // ==========================================
  // INTER TEXT STYLES
  // ==========================================

  /// Heading Inter - For 24 size (Extra Bold - w800)
  static const TextStyle interHeadingExtraBold24 = TextStyle(
    fontSize: 24,
    fontFamily: inter,
    fontWeight: FontWeight.w800,
    letterSpacing: 0,
  );
}
