import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'firebase_options.dart';
import 'services/auth_service.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/register_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/employee_list_screen.dart';
import 'screens/employee_form_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthService()),
      ],
      child: MaterialApp(
        title: 'Construcción App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorSchemeSeed: const Color(0xFFF57C00), // Naranja construcción
          useMaterial3: true,
          brightness: Brightness.light,
          textTheme: GoogleFonts.nunitoTextTheme(),
        ),
        darkTheme: ThemeData(
          colorSchemeSeed: const Color(0xFFF57C00),
          useMaterial3: true,
          brightness: Brightness.dark,
          textTheme: GoogleFonts.nunitoTextTheme(ThemeData.dark().textTheme),
        ),
        themeMode: ThemeMode.system,
        initialRoute: '/login',
        routes: {
          '/login': (_) => const LoginScreen(),
          '/register': (_) => const RegisterScreen(),
          '/forgot-password': (_) => const ForgotPasswordScreen(),
          '/home': (_) => const HomeScreen(),
          '/employees': (_) => const EmployeeListScreen(),
          '/employee-form': (_) => const EmployeeFormScreen(),
        },
      ),
    );
  }
}
