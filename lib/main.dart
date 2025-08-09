import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/home_screen.dart';
import 'providers/chat_provider.dart';
import 'providers/contact_provider.dart';
import 'providers/user_provider.dart';

void main() {
  runApp(const WeChatCloneApp());
}

class WeChatCloneApp extends StatelessWidget {
  const WeChatCloneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ChatProvider()),
        ChangeNotifierProvider(create: (_) => ContactProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      child: MaterialApp(
        title: 'WeChat Clone',
        theme: ThemeData(
          primarySwatch: Colors.green,
          primaryColor: const Color(0xFF07C160),
          scaffoldBackgroundColor: const Color(0xFFEDEDED),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF393A3F),
            foregroundColor: Colors.white,
            elevation: 0,
          ),
          bottomNavigationBarTheme: const BottomNavigationBarThemeData(
            backgroundColor: Color(0xFFF7F7F7),
            selectedItemColor: Color(0xFF07C160),
            unselectedItemColor: Color(0xFF999999),
            type: BottomNavigationBarType.fixed,
          ),
        ),
        home: const HomeScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}