// 1. THIRD-PARTY PACKAGES (Sorted for readability)
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

// 2. YOUR PROJECT'S FILES
import 'package:ecommerce_app/providers/cart_provider.dart';
import 'package:ecommerce_app/screens/auth_wrapper.dart';
import 'firebase_options.dart';


// --- APP COLOR PALETTE (Unchanged) ---
const Color kRichBlack = Color(0xFF1D1F24); // Dark black
const Color kBrown = Color(0xFF8B5E3C); // Main coffee brown
const Color kLightBrown = Color(0xFFD2B48C); // Lighter tan
const Color kOffWhite = Color(0xFFF8F4F0); // Background off-white

void main() async {
  // --- STEP 1: NATIVE INITIALIZATION ---
  // Ensure bindings are ready before any async operations.
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();

  // Preserve the native splash screen while the app initializes.
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  // Initialize Firebase.
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // --- STEP 2: RUN THE APP WITH PROVIDERS ---
  // This is the cleanest way to set up your app with state management.
  runApp(
    MultiProvider(
      providers: [
        // Let the provider create the CartProvider instance.
        // The cascade operator (..) immediately calls initializeAuthListener after creation.
        ChangeNotifierProvider(
          create: (_) => CartProvider()..initializeAuthListener(),
        ),
        // You can add other providers here in the future.
        // ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      child: const MyApp(),
    ),
  );

  // --- STEP 3: REMOVE SPLASH SCREEN ---
  // Now that the app's first frame is ready to be drawn, remove the splash screen.
  FlutterNativeSplash.remove();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'eCommerce App',
      theme: ThemeData(
        useMaterial3: true, // Keep using Material 3 design
        colorScheme: ColorScheme.fromSeed(
          seedColor: kBrown,
          brightness: Brightness.light,
          primary: kBrown,
          onPrimary: Colors.white,
          secondary: kLightBrown,
          background: kOffWhite,
        ),
        scaffoldBackgroundColor: kOffWhite,
        textTheme: GoogleFonts.latoTextTheme(Theme.of(context).textTheme),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kBrown,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey[400]!),
          ),
          labelStyle: TextStyle(color: kBrown.withOpacity(0.8)),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: kBrown, width: 2.0),
          ),
        ),
        cardTheme: CardThemeData(
          elevation: 1,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          clipBehavior: Clip.antiAlias,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: kRichBlack,
          elevation: 0,
          centerTitle: true,
        ),
      ),
      // The AuthWrapper will correctly handle showing the login/signup or home screen
      home: const AuthWrapper(),
    );
  }
}
