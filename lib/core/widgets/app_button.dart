import 'package:material_ui/material_ui.dart';
import 'package:food_app/core/constants/app_colors.dart';
import 'package:food_app/core/constants/app_text_styles.dart';

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color textColor;
  final double height;
  final double? width;
  final double borderRadius;

  final IconData? icon; // Optional Icon parameter
  final double iconSize; // Optional Icon size
  final double spacing; // Icon aur Text ke darmiyan space
  final bool isLoading;

  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor = AppColors.yellowBase, // Default Yellowish
    this.textColor = AppColors.orangeBase, // Default Orangeish text
    this.height = 45,
    this.width = 207, // Full width by default
    this.borderRadius = 30, // Fully rounded pill shape
    this.icon, // Optional (Null by default)
    this.iconSize = 24,
    this.spacing = 8,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor = this.backgroundColor ?? AppColors.yellowBase;
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: textColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        onPressed: isLoading ? null : onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isLoading) ...[
              SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(textColor),
                ),
              ),
              SizedBox(width: spacing),
            ],
            // Agar icon pass kiya hoga tabhi show hoga
            if (!isLoading && icon != null) ...[
              Icon(icon, color: textColor, size: iconSize),
              SizedBox(width: spacing),
            ],
            Text(
              text,
              style: AppTextStyles.button17.copyWith(color: textColor),
            ),
          ],
        ),
      ),
    );
  }
}
