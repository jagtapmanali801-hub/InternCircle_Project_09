import 'package:flutter/material.dart';

void main() => runApp(const AuthDemoApp());

const navy = Color(0xFF172554);
const blue = Color(0xFF2563EB);
const bg = Color(0xFFF4F7FC);

String? validateEmail(String? value) {
  final v = (value ?? '').trim();
  if (v.isEmpty) return 'Please enter your email address';
  final ok = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v);
  return ok ? null : 'Enter a valid email address';
}

String? validatePassword(String? value) {
  final v = value ?? '';
  if (v.isEmpty) return 'Please enter your password';
  if (v.length < 8) return 'Use at least 8 characters';
  return null;
}

int passwordStrength(String p) {
  var score = 0;
  if (p.length >= 8) score++;
  if (p.length >= 12) score++;
  if (RegExp(r'[a-z]').hasMatch(p) && RegExp(r'[A-Z]').hasMatch(p)) score++;
  if (RegExp(r'[0-9]').hasMatch(p)) score++;
  if (RegExp(r'[^A-Za-z0-9]').hasMatch(p)) score++;
  return score;
}

class AuthDemoApp extends StatelessWidget {
  const AuthDemoApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Login & Signup UI',
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: blue),
      scaffoldBackgroundColor: bg,
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFFF8FAFF),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: blue, width: 1.5),
        ),
      ),
    ),
    home: const AuthPage(),
  );
}

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});
  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  bool isSignup = false;
  bool hidePassword = true;
  bool hideConfirm = true;
  bool acceptedTerms = false;
  String currentPassword = '';

  final loginKey = GlobalKey<FormState>();
  final signupKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  void showResult(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          backgroundColor: const Color(0xFF166534),
        ),
      );
  }

  void submitLogin() {
    FocusScope.of(context).unfocus();
    if (loginKey.currentState!.validate()) {
      showResult('Login form is valid. Demo only — no account was accessed.');
    }
  }

  void submitSignup() {
    FocusScope.of(context).unfocus();
    if (!signupKey.currentState!.validate()) return;
    if (!acceptedTerms) {
      showResult('Please accept the terms to continue.');
      return;
    }
    showResult('Signup form is valid. Demo only — no data was sent or saved.');
  }

  @override
  Widget build(BuildContext context) {
    final strength = passwordStrength(currentPassword);
    final labels = [
      'Very weak',
      'Weak',
      'Fair',
      'Good',
      'Strong',
      'Very strong',
    ];
    final strengthColor = strength <= 1
        ? const Color(0xFFDC2626)
        : strength <= 3
        ? const Color(0xFFF59E0B)
        : const Color(0xFF16A34A);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 470),
              child: Column(
                children: [
                  Container(
                    height: 66,
                    width: 66,
                    decoration: BoxDecoration(
                      color: blue,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: blue.withValues(alpha: .22),
                          blurRadius: 20,
                          offset: const Offset(0, 9),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.lock_person_rounded,
                      color: Colors.white,
                      size: 34,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Welcome to SecureSpace',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w800,
                      color: navy,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 7),
                  Text(
                    isSignup
                        ? 'Create your profile to get started'
                        : 'Sign in to continue to your account',
                    style: const TextStyle(
                      color: Color(0xFF64748B),
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 25),
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8EEF8),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      children: [
                        _tab(
                          'Login',
                          !isSignup,
                          () => setState(() {
                            isSignup = false;
                            currentPassword = '';
                          }),
                        ),
                        _tab(
                          'Sign up',
                          isSignup,
                          () => setState(() {
                            isSignup = true;
                            currentPassword = '';
                          }),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF1E3A8A).withValues(alpha: .07),
                          blurRadius: 28,
                          offset: const Offset(0, 12),
                        ),
                      ],
                    ),
                    child: isSignup
                        ? Form(
                            key: signupKey,
                            child: _signupForm(strength, labels, strengthColor),
                          )
                        : Form(key: loginKey, child: _loginForm()),
                  ),
                  const SizedBox(height: 17),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.shield_outlined,
                        size: 16,
                        color: Color(0xFF64748B),
                      ),
                      SizedBox(width: 7),
                      Flexible(
                        child: Text(
                          'Practice interface only. No credentials are stored or transmitted.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 11,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _tab(String label, bool selected, VoidCallback onTap) => Expanded(
    child: InkWell(
      borderRadius: BorderRadius.circular(11),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(11),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: selected ? navy : const Color(0xFF64748B),
          ),
        ),
      ),
    ),
  );

  Widget _loginForm() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        'Welcome back',
        style: TextStyle(
          fontSize: 21,
          fontWeight: FontWeight.bold,
          color: navy,
        ),
      ),
      const SizedBox(height: 5),
      const Text(
        'Enter your details below.',
        style: TextStyle(color: Color(0xFF64748B)),
      ),
      const SizedBox(height: 22),
      _fieldLabel('Email address'),
      TextFormField(
        controller: emailController,
        keyboardType: TextInputType.emailAddress,
        autofillHints: const [AutofillHints.email],
        decoration: const InputDecoration(
          hintText: 'name@example.com',
          prefixIcon: Icon(Icons.mail_outline),
        ),
        validator: validateEmail,
      ),
      const SizedBox(height: 16),
      _fieldLabel('Password'),
      TextFormField(
        controller: passwordController,
        obscureText: hidePassword,
        autofillHints: const [AutofillHints.password],
        decoration: InputDecoration(
          hintText: 'Enter your password',
          prefixIcon: const Icon(Icons.lock_outline),
          suffixIcon: IconButton(
            tooltip: hidePassword ? 'Show password' : 'Hide password',
            onPressed: () => setState(() => hidePassword = !hidePassword),
            icon: Icon(
              hidePassword
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
            ),
          ),
        ),
        validator: validatePassword,
      ),
      const SizedBox(height: 22),
      _primaryButton('Login', submitLogin),
      const SizedBox(height: 12),
      Center(
        child: TextButton(
          onPressed: () => setState(() {
            isSignup = true;
            currentPassword = '';
          }),
          child: const Text('New here? Create an account'),
        ),
      ),
    ],
  );

  Widget _signupForm(int strength, List<String> labels, Color strengthColor) =>
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Create account',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: navy,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Fill in the details to create your profile.',
            style: TextStyle(color: Color(0xFF64748B)),
          ),
          const SizedBox(height: 22),
          _fieldLabel('Full name'),
          TextFormField(
            controller: nameController,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(
              hintText: 'Your name',
              prefixIcon: Icon(Icons.person_outline),
            ),
            validator: (v) => (v == null || v.trim().isEmpty)
                ? 'Please enter your name'
                : null,
          ),
          const SizedBox(height: 15),
          _fieldLabel('Email address'),
          TextFormField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              hintText: 'name@example.com',
              prefixIcon: Icon(Icons.mail_outline),
            ),
            validator: validateEmail,
          ),
          const SizedBox(height: 15),
          _fieldLabel('Password'),
          TextFormField(
            controller: passwordController,
            obscureText: hidePassword,
            onChanged: (v) => setState(() => currentPassword = v),
            decoration: InputDecoration(
              hintText: 'At least 8 characters',
              prefixIcon: const Icon(Icons.lock_outline),
              suffixIcon: IconButton(
                tooltip: hidePassword ? 'Show password' : 'Hide password',
                onPressed: () => setState(() => hidePassword = !hidePassword),
                icon: Icon(
                  hidePassword
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
            ),
            validator: validatePassword,
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Password strength',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF64748B),
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                currentPassword.isEmpty ? 'Not entered' : labels[strength],
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: currentPassword.isEmpty
                      ? const Color(0xFF64748B)
                      : strengthColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          LinearProgressIndicator(
            value: currentPassword.isEmpty ? 0 : strength / 5,
            minHeight: 7,
            borderRadius: BorderRadius.circular(10),
            backgroundColor: const Color(0xFFE7ECF4),
            valueColor: AlwaysStoppedAnimation<Color>(strengthColor),
          ),
          const SizedBox(height: 15),
          _fieldLabel('Confirm password'),
          TextFormField(
            controller: confirmController,
            obscureText: hideConfirm,
            decoration: InputDecoration(
              hintText: 'Re-enter your password',
              prefixIcon: const Icon(Icons.lock_reset_outlined),
              suffixIcon: IconButton(
                tooltip: hideConfirm ? 'Show password' : 'Hide password',
                onPressed: () => setState(() => hideConfirm = !hideConfirm),
                icon: Icon(
                  hideConfirm
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
            ),
            validator: (v) {
              if (v == null || v.isEmpty) return 'Please confirm your password';
              if (v != passwordController.text) return 'Passwords do not match';
              return null;
            },
          ),
          const SizedBox(height: 12),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            value: acceptedTerms,
            onChanged: (v) => setState(() => acceptedTerms = v ?? false),
            title: const Text(
              'I agree to the terms and conditions',
              style: TextStyle(fontSize: 13),
            ),
          ),
          const SizedBox(height: 12),
          _primaryButton('Create account', submitSignup),
          const SizedBox(height: 8),
          Center(
            child: TextButton(
              onPressed: () => setState(() {
                isSignup = false;
                currentPassword = '';
              }),
              child: const Text('Already have an account? Login'),
            ),
          ),
        ],
      );

  Widget _fieldLabel(String label) => Padding(
    padding: const EdgeInsets.only(bottom: 7),
    child: Text(
      label,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w700,
        color: navy,
      ),
    ),
  );

  Widget _primaryButton(String label, VoidCallback onPressed) => SizedBox(
    width: double.infinity,
    height: 51,
    child: FilledButton(
      style: FilledButton.styleFrom(
        backgroundColor: blue,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      onPressed: onPressed,
      child: Text(
        label,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
      ),
    ),
  );
}
