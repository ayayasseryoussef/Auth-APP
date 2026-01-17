import 'package:auth_app/features/auth/view_model/auth_view_model.dart';
import 'package:auth_app/shared/widgets/custom_app_bar.dart';
import 'package:auth_app/shared/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeView extends ConsumerWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authViewModelProvider).value;

    return Scaffold(
      appBar: customAppBar('Home'),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Center(
          child: Column(mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Logged in as: ${user?.email ?? ''}'),
              const SizedBox(height: 20),
              PrimaryButton(title: 'Logout',
                onPressed: () =>
                    ref.read(authViewModelProvider.notifier).logout(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}