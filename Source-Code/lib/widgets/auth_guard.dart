import 'package:material_ui/material_ui.dart';

/// Route/widget guard that restricts access to authenticated sessions.
class AuthGuard extends StatelessWidget {
  const AuthGuard({
    super.key,
    required this.isAuthenticated,
    required this.child,
    required this.fallback,
  });

  final bool isAuthenticated;
  final Widget child;
  final Widget fallback;

  @override
  Widget build(BuildContext context) {
    return isAuthenticated ? child : fallback;
  }
}
