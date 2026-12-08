// Collectra-styled sign-in / register screen — ports the mockup's
// #login / #register views: tab toggle, glass box, gradient button.
import 'package:flutter/material.dart';
import 'package:gotrue/gotrue.dart' show AuthException;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../shared/collectra_theme.dart';
import '../../shared/collectra_widgets.dart';
import 'auth_repository.dart';

class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key, this.onAuthenticated});

  /// Called after a successful sign-in/register (and on session restore).
  final VoidCallback? onAuthenticated;

  @override
  ConsumerState<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen> {
  bool _register = false;
  bool _busy = false;
  String? _error;
  final _email = TextEditingController();
  final _pass = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _pass.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final repo = ref.read(authRepositoryProvider);
      if (_register) {
        await repo.register(_email.text.trim(), _pass.text);
      } else {
        await repo.signIn(_email.text.trim(), _pass.text);
      }
      widget.onAuthenticated?.call();
    } on AuthException catch (e) {
      setState(() => _error = e.message);
    } catch (e) {
      setState(() => _error = 'Connection failed: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: GlassPanel(
            padding: const EdgeInsets.all(30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // tabs
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: CollectraColors.bg.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: CollectraColors.line),
                  ),
                  child: Row(
                    children: [
                      Expanded(child: _tab('Sign in', !_register,
                          () => setState(() => _register = false))),
                      Expanded(child: _tab('Register', _register,
                          () => setState(() => _register = true))),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                Center(
                  child: Eyebrow(_register
                      ? 'Begin your constellation'
                      : 'Welcome back'),
                ),
                const SizedBox(height: 8),
                Text(
                  _register ? 'Create your archive' : 'Enter your vault',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 6),
                Text(
                  _register
                      ? 'Catalog your pulls with cloud sync across devices.'
                      : 'Sign in to access your vault, cart, and decks anywhere.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 22),
                TextField(
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  autofillHints: const [AutofillHints.email],
                  decoration: const InputDecoration(
                    labelText: 'Email address',
                    prefixIcon: Icon(Icons.alternate_email, size: 18),
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _pass,
                  obscureText: true,
                  autofillHints: const [AutofillHints.password],
                  onSubmitted: (_) => _submit(),
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    prefixIcon: Icon(Icons.lock_outline, size: 18),
                  ),
                ),
                if (_error != null) ...[
                  const SizedBox(height: 14),
                  Text(_error!,
                      style: const TextStyle(color: Color(0xFFFCA5A5), fontSize: 13),
                      textAlign: TextAlign.center),
                ],
                const SizedBox(height: 20),
                _busy
                    ? const Center(child: CircularProgressIndicator())
                    : GradientButton(
                        label: _register ? 'Launch my vault' : 'Sign in to archive',
                        gold: _register,
                        icon: Icons.rocket_launch_outlined,
                        onPressed: _submit,
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _tab(String label, bool selected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 9),
        decoration: BoxDecoration(
          gradient: selected ? CollectraColors.buttonGradient : null,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: selected ? Colors.white : CollectraColors.silver,
          ),
        ),
      ),
    );
  }
}
