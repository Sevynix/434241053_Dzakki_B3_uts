import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../config/app_routes.dart';
import '../../widgets/primary_button.dart';

class CreatePasswordScreen extends StatefulWidget {
  const CreatePasswordScreen({super.key});
  @override
  State<CreatePasswordScreen> createState() => _CreatePasswordScreenState();
}

class _CreatePasswordScreenState extends State<CreatePasswordScreen> {
  final _newPwController = TextEditingController();
  final _confirmPwController = TextEditingController();
  bool _obscure1 = true, _obscure2 = true;

  @override
  void dispose() { _newPwController.dispose(); _confirmPwController.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(children: [
          Container(width: double.infinity, padding: const EdgeInsets.fromLTRB(0,60,0,40), decoration: const BoxDecoration(gradient: AppColors.headerGradient)),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 24), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const SizedBox(height: 32),
            Text('Create a\nNew Password', style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 8),
            Text('Enter your new password', style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 32),
            Text('New Password', style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            TextField(controller: _newPwController, obscureText: _obscure1, decoration: InputDecoration(hintText: 'Enter new password', suffixIcon: IconButton(icon: Icon(_obscure1 ? Icons.visibility_off_outlined : Icons.visibility_outlined), onPressed: () => setState(()=> _obscure1 = !_obscure1)))),
            const SizedBox(height: 16),
            Text('Confirm Password', style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            TextField(controller: _confirmPwController, obscureText: _obscure2, decoration: InputDecoration(hintText: 'Confirm your password', suffixIcon: IconButton(icon: Icon(_obscure2 ? Icons.visibility_off_outlined : Icons.visibility_outlined), onPressed: () => setState(()=> _obscure2 = !_obscure2)))),
            const SizedBox(height: 32),
            PrimaryButton(text: 'Confirm', onPressed: () => Navigator.pushNamed(context, AppRoutes.success, arguments: {'message': 'Your password is successfully created!', 'nextRoute': AppRoutes.login})),
          ])),
        ]),
      ),
    );
  }
}
