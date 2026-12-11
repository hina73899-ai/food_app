import 'package:material_ui/material_ui.dart';

extension SpaceExtension on num {
  /// Vertical Space (SizedBox height)
  Widget get heightBox => SizedBox(height: toDouble());

  /// Horizontal Space (SizedBox width)
  Widget get widthBox => SizedBox(width: toDouble());
}

extension ResponsiveExtension on BuildContext {
  /// Get the screen width
  double get screenWidth => MediaQuery.of(this).size.width;

  /// Get the screen height
  double get screenHeight => MediaQuery.of(this).size.height;
}

extension PaddingExtension on BuildContext {
  /// Get the screen width
  double get textWidth => MediaQuery.of(this).size.width;

  /// Get the screen height
  double get textHeight => MediaQuery.of(this).size.height;
}

// extension TextStyleExtension on TextStyle {
//   /// Create a copy of the TextStyle with a new color
//   TextStyle withColor(Color color) {
//     return copyWith(color: color);
//   }
// }
extension ColorExtension on Color {
  /// Create a copy of the Color with a new opacity
  Color withOp(double op) {
    return withValues(alpha: op);
  }
}
// extension WidgetExtension on Widget {
//   /// Wrap the widget with a Padding widget
//   Widget withPadding(EdgeInsetsGeometry padding) {
//     return Padding(
//       padding: padding,
//       child: this,
//     );
//   }
// }
// extension borderRadiusExtension on double {
//   /// Create a BorderRadius with the given value
//   BorderRadius get borderRadius => BorderRadius.circular(this);
// }
// extension NavigatorExtension on BuildContext {
//   /// Navigate to a new screen
//   void navigateTo(Widget screen) {
//     Navigator.push(
//       this,
//       MaterialPageRoute(builder: (context) => screen),
//     );
//   }

//   /// Navigate to a new screen and replace the current one
//   void navigateAndReplace(Widget screen) {
//     Navigator.pushReplacement(
//       this,
//       MaterialPageRoute(builder: (context) => screen),
//     );
//   }
// }
