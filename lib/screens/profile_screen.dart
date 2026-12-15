import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(22), children: [
    const Text('Profile', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900)),
    const SizedBox(height: 22),
    const CircleAvatar(radius: 42, backgroundColor: Color(0xFFFFE8D8), child: Icon(Icons.person, size: 48, color: AppTheme.orange)),
    const SizedBox(height: 10),
    const Center(child: Text('Welcome to Feastly', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900))),
    const Center(child: Text('Your next favourite meal is one tap away', style: TextStyle(color: Colors.grey))),
    const SizedBox(height: 22),
    FilledButton(onPressed: () => _auth(context, false), child: const Text('Login')),
    const SizedBox(height: 8),
    OutlinedButton(onPressed: () => _auth(context, true), child: const Text('Create an account')),
    const SizedBox(height: 20),
    ...['My Orders', 'Saved Addresses', 'Payment Methods', 'Offers & Coupons', 'Help & Support'].map((s) => Card(
      elevation: 0, color: Colors.white, child: ListTile(leading: const Icon(Icons.chevron_right, color: AppTheme.orange), title: Text(s), trailing: const Icon(Icons.arrow_forward_ios, size: 14)))),
  ]);
  static void _auth(BuildContext context, bool signup) => showDialog(context: context, builder: (_) {
    final email = TextEditingController(), password = TextEditingController();
    return AlertDialog(
      title: Text(signup ? 'Create your account' : 'Welcome back!'),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(controller: email, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(prefixIcon: Icon(Icons.email_outlined), hintText: 'Email address')),
        const SizedBox(height: 10),
        TextField(controller: password, obscureText: true, decoration: const InputDecoration(prefixIcon: Icon(Icons.lock_outline), hintText: 'Password')),
      ]),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')), FilledButton(onPressed: () => Navigator.pop(context), child: Text(signup ? 'Sign up' : 'Login'))],
    );
  });
}
