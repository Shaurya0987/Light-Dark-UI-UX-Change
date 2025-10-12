import 'package:darkmode/themes/theme.dart';
import 'package:darkmode/themes/themeProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode:
          themeProvider.isDark ? ThemeMode.dark : ThemeMode.light, // toggle
      home: Scaffold(
        backgroundColor: themeProvider.isDark
            ? darkTheme.colorScheme.surface
            : lightTheme.colorScheme.surface,
        body: Center(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: themeProvider.isDark
                  ? darkTheme.colorScheme.secondary
                  : lightTheme.colorScheme.secondary,
              minimumSize: const Size(150, 100),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              themeProvider.toggleTheme(); // toggle theme globally
            },
            child: Text(
              themeProvider.isDark ? "Dark Mode" : "Light Mode",
              style: const TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
        ),
      ),
    );
  }
}
