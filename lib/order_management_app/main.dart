import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:payment_integration_e_commerce/firebase_options.dart';
import 'package:payment_integration_e_commerce/order_management_app/pages/login_page.dart';
import 'package:payment_integration_e_commerce/order_management_app/pages/order_page.dart';
import 'package:payment_integration_e_commerce/order_management_app/providers/order_provider.dart';
import 'package:payment_integration_e_commerce/order_management_app/services/auth_service.dart';
import 'package:provider/provider.dart';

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
      providers: [ChangeNotifierProvider(create: (_) => OrderProvider())],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const AuthWrapper(),
      ),
    );
  }
}

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  final AuthService _auth = AuthService();
  bool isLoading = true;
  bool isVerified = false;

  @override
  void initState() {
    super.initState();
    checkUser();
  }

  Future<void> checkUser() async {
    final user = _auth.getUserId();

    if (user.isNotEmpty) {
      isVerified = await _auth.isEmailVerified();
    }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (isVerified) {
      return const OrderPage();
    } else {
      return const LoginPage();
    }
  }
}
