
import 'package:material_ui/material_ui.dart';
import 'home.dart';

void main() {
  runApp(ConversionApp());
}

class ConversionApp extends StatefulWidget {
  const ConversionApp({super.key});

  @override
  State<ConversionApp> createState() =>
      _ConversionAppState();
}

class _ConversionAppState extends State<ConversionApp> {

  bool isDarkMode = true;

  void changeTheme(bool value) {
    setState(() {
      isDarkMode = value;
    });
  }

  @override
  Widget build(BuildContext context) {

    Color background =
    isDarkMode ? Colors.black : Colors.white;

    Color foreground =
    isDarkMode ? Colors.white : Colors.black;

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(

        brightness: isDarkMode
            ? Brightness.dark
            : Brightness.light,

        scaffoldBackgroundColor: background,

        colorScheme: isDarkMode
            ? ColorScheme.dark(
          primary: foreground,
          secondary: foreground,
          surface: background,
          onSurface: foreground,
        )
            : ColorScheme.light(
          primary: foreground,
          secondary: foreground,
          surface: background,
          onSurface: foreground,
        ),

        appBarTheme: AppBarTheme(
          backgroundColor: background,
          foregroundColor: foreground,
          elevation: 0,
          centerTitle: true,
          surfaceTintColor: Colors.transparent,
        ),

        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: foreground,
            backgroundColor: background,
            minimumSize: Size(0, 65),

            side: BorderSide(
              color: foreground,
              width: 2,
            ),

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),

            textStyle: TextStyle(fontSize: 22),
          ),
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: foreground,
            foregroundColor: background,
            minimumSize: Size(0, 60),

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),

            textStyle: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        inputDecorationTheme: InputDecorationTheme(

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: foreground,
            ),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: foreground,
              width: 2,
            ),
          ),

          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: Colors.grey,
            ),
          ),
        ),
      ),

      home: HomePage(isDarkMode, changeTheme),
    );
  }
}
