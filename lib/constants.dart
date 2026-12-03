import 'package:flutter/material.dart';

<<<<<<< HEAD
/// VistaSpace color palette.
class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF5865C9); // Indigo
  static const Color secondary = Color(0xFF8E9AE8); // Soft periwinkle
  static const Color accent = Color(0xFFFFC6A8); // Peach
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF24243A);
  static const Color grey = Color(0xFF77788C);
  static const Color lightGrey = Color(0xFFE9EAF5);
  static const Color background = Color(0xFFF5F5FB);

  // Kept as an alias so existing widgets using this name still work.
  static const Color facebookBlue = primary;
=======
// Values used in many places: colors for the app.
// Change these values to fit your own app.

class AppColors {
  AppColors._();

  // Facebook blue, used for the app bar title and the like button.
  static const Color facebookBlue = Color(0xFF1877F2);
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color grey = Colors.grey;
  static const Color lightGrey = Color(0xFFF0F2F5);
  static const Color background = Color(0xFFF0F2F5);
>>>>>>> 33c34f8783092bc81f150fa8722d27233ba11ca7
}
