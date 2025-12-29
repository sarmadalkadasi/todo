import 'package:flutter/material.dart';
import 'package:todo/screens/tasks.dart';

main() => runApp(const Todo());

const Color kPrimaryColor = Color.fromARGB(255, 46, 204, 113);
ColorScheme kLightColorScheme = ColorScheme.fromSeed(
  seedColor: kPrimaryColor,
  brightness: Brightness.light,
);
ColorScheme kDarkColorScheme = ColorScheme.fromSeed(
  seedColor: kPrimaryColor,
  brightness: Brightness.dark,
);

class Todo extends StatelessWidget {
  const Todo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "ToDo",
      theme: ThemeData().copyWith(
        colorScheme: kLightColorScheme,
        appBarTheme: AppBarTheme(
          backgroundColor: kLightColorScheme.primary,
          foregroundColor: kLightColorScheme.surface,
        ),
        scaffoldBackgroundColor: kDarkColorScheme.surface,
      ),
      darkTheme: ThemeData().copyWith(
        colorScheme: kDarkColorScheme,
        appBarTheme: AppBarTheme(
          backgroundColor: kDarkColorScheme.primary,
          foregroundColor: kDarkColorScheme.surface,
        ),
        scaffoldBackgroundColor: kDarkColorScheme.surface,
      ),
      themeMode: ThemeMode.light,
      home: const TasksScreen(),
    );
  }
}
