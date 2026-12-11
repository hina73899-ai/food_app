import 'package:material_ui/material_ui.dart';
import 'package:food_app/core/constants/app_colors.dart';
import 'package:food_app/core/constants/app_text_styles.dart';

class AppTextField extends StatefulWidget {
  final String hintText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final Widget? suffix;
  final VoidCallback? onSuffixTap;
  final bool isSuffixCircle;
  final bool isPassword;
  final bool isDate;
  final TextInputType keyboardType;
  final double? width;
  final Color? fillColor;
  final ValueChanged<String>? onChanged;
  final int? maxLines;
  final EdgeInsets? contentPadding;

  const AppTextField({
    super.key,
    required this.hintText,
    this.controller,
    this.validator,
    this.prefixIcon,
    this.suffixIcon,
    this.suffix,
    this.onSuffixTap,
    this.isSuffixCircle = false,
    this.isPassword = false,
    this.isDate = false,
    this.keyboardType = TextInputType.text,
    this.width,
    this.fillColor,
    this.onChanged,
    this.maxLines,
    this.contentPadding,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  final bool _obscure = true;

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      widget.controller?.text =
          '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
    }
  }

  // Widget? _suffix() {
  //   if (widget.isPassword) {
  //     return IconButton(
  //       icon: Icon(
  //         _obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
  //         color: AppColors.brown,
  //       ),
  //       onPressed: () => setState(() => _obscure = !_obscure),
  //     );
  //   }
  //   if (widget.isDate) {
  //     return const Icon(Icons.calendar_today_outlined, color: AppColors.brown);
  //   }
  //   if (widget.suffixIcon != null) {
  //     if (widget.isSuffixCircle) {
  //       return Padding(
  //         padding: EdgeInsets.all(8),
  //         child: GestureDetector(
  //           // onTap: () {
  //           //   widget.onSuffixTap;
  //           // },
  //           onTap: widget.onSuffixTap,
  //           child: Container(
  //             decoration: BoxDecoration(shape: BoxShape.circle),
  //             child: Padding(
  //               padding: const EdgeInsets.all(8.0),
  //               child: widget.suffixIcon,
  //             ),
  //           ),
  //         ),
  //       );
  //     } else {
  //       widget.suffixIcon;
  //       // onPressed: widget.onSuffixTap,
  //     }
  //   }
  //   return null;
  // }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width != null ? (widget.width) : 200,
      child: TextFormField(
        controller: widget.controller,

        validator: widget.validator,
        onChanged: widget.onChanged,
        keyboardType: widget.keyboardType,
        maxLines: widget.isPassword ? 1 : widget.maxLines,
        obscureText: widget.isPassword ? _obscure : false,
        readOnly: widget.isDate,
        onTap: widget.isDate ? _pickDate : null,
        cursorColor: AppColors.orangeBase,
        style: AppTextStyles.textInField20.copyWith(
          color: AppColors.brown,
          fontSize: 16,
        ),
        decoration: InputDecoration(
          hintText: widget.hintText,
          hintStyle: AppTextStyles.textInField20.copyWith(
            color: AppColors.brown.withValues(alpha: 0.6),
            fontSize: 16,
          ),
          filled: true,
          // fillColor: Colors != null ? AppColors.primaryYellow : null,
          fillColor: widget.fillColor ?? AppColors.primaryYellow,
          prefixIcon: widget.prefixIcon != null
              ? Icon(widget.prefixIcon, color: AppColors.brown)
              : null,
          suffix: widget.suffix,
          suffixIcon: widget.suffixIcon,

          contentPadding:
              widget.contentPadding ??
              const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(13),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
