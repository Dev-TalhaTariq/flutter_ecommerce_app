import 'package:flutter/material.dart';
import '../../../../core/widgets/bottom_navigation.dart';
import '../../../../core/session_controllers.dart';

class SignedInShell extends StatefulWidget {
  const SignedInShell({super.key});

  @override
  State<SignedInShell> createState() => _SignedInShellState();
}

class _SignedInShellState extends State<SignedInShell> {
  static int _activeShells = 0;

  @override
  void initState() {
    super.initState();
    _activeShells++;
    SessionControllers.register();
  }

  @override
  void dispose() {
    _activeShells--;
    if (_activeShells == 0) SessionControllers.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => const BottomNavigation();
}
