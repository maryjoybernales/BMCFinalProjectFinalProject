// lib/screens/auth_wrapper.dart

import 'package:ecommerce_app/screens/home_screen.dart'; // Or your main app screen
import 'package:ecommerce_app/screens/login_screen.dart';
import 'package:ecommerce_app/screens/signup_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

// --- CONVERTED TO A STATEFUL WIDGET ---
class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  // This state variable tracks whether to show the login or signup page
  bool _showLoginScreen = true;

  // This function is passed to the login/signup screens to let them toggle this state
  void _toggleScreens() {
    setState(() {
      _showLoginScreen = !_showLoginScreen;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This StreamBuilder is the core of the wrapper. It listens for auth changes.
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // While checking auth state, show a loading screen
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        // If a user object exists in the stream, they are logged in.
        if (snapshot.hasData) {
          // User is logged in, so show the main application screen
          return const HomeScreen();
        } else {
          // User is not logged in, so show the authentication flow (login or signup)
          if (_showLoginScreen) {
            // Pass the toggle function to the LoginScreen
            return LoginScreen(showSignupScreen: _toggleScreens);
          } else {
            // Pass the toggle function to the SignupScreen
            return SignUpScreen(showLoginScreen: _toggleScreens);
          }
        }
      },
    );
  }
}
