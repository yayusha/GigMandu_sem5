import 'package:gigman_du/theme/app_color.dart';
import 'package:material_ui/material_ui.dart';

ThemeData getApplicationThemeData() {
  final radius = BorderRadius.circular(12);

  OutlineInputBorder inputBorder(Color color, [double width = 1]) {
    return OutlineInputBorder(
      borderRadius: radius,
      borderSide: BorderSide(color: color, width: width),
    );
  }

  final buttonStyle = ButtonStyle(
    minimumSize: const WidgetStatePropertyAll(Size(64, 48)),
    shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: radius)),
  );

  return ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColor.primary,
      primary: AppColor.primary,
      secondary: AppColor.secondary,
      error: AppColor.error,
    ),
    scaffoldBackgroundColor: AppColor.background,
    fontFamily: 'Inter',
    appBarTheme: const AppBarThemeData(
      backgroundColor: AppColor.primary,
      foregroundColor: Colors.white,
      centerTitle: true,
    ),
    inputDecorationTheme: InputDecorationThemeData(
      filled: true,
      border: inputBorder(AppColor.border),
      enabledBorder: inputBorder(AppColor.border),
      focusedBorder: inputBorder(AppColor.primary, 2),
      errorBorder: inputBorder(AppColor.error),
      focusedErrorBorder: inputBorder(AppColor.error, 2),
      disabledBorder: inputBorder(AppColor.disabledBorder),
    ),
    filledButtonTheme: FilledButtonThemeData(style: buttonStyle),
    elevatedButtonTheme: ElevatedButtonThemeData(style: buttonStyle),
    outlinedButtonTheme: OutlinedButtonThemeData(style: buttonStyle),
  );
}
