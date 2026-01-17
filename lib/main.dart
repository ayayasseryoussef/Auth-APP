import 'package:auth_app/core/theme/app_theme.dart';
import 'package:auth_app/features/auth/view/home_view.dart';
import 'package:auth_app/features/auth/view/login_view.dart';
import 'package:auth_app/features/auth/view_model/auth_view_model.dart';
import 'package:auth_app/shared/widgets/loading_widget.dart';
import 'package:auth_app/shared/widgets/show_snack_bar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/firebase/firebase_initializer.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initFirebase();

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const AuthGate(),
      theme: AppTheme.lightTheme,
    );
  }
}


class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authViewModelProvider);

    ref.listen<AsyncValue<User?>>(authViewModelProvider, (prev, next) {
      if (next.hasError) {
        customShowDialog(context, next.error.toString());
      }
    });

    return authState.when(
      loading: () => const LoadingWidget(),
      error: (_, __) => const LoginView(), 
      data: (user) => user == null ? const LoginView() : const HomeView(),
    );
  }
}