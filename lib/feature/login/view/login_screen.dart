import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  
  bool _isLoading = false;
  bool _obscurePassword = true;



  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // 1. BRAND LOGO
                  Center(child: Icon(Icons.keyboard, size: 48)),
                  SizedBox(height: 24),

                  Text('Login', textAlign: TextAlign.center),
                  SizedBox(height: 32),

                  // 3. EMAIL INPUT FIELD
                  Text('Email Addresss'),
                  SizedBox(height: 8),
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    enabled: !_isLoading,
                    decoration: InputDecoration(
                      hintText: 'Enter your email',
                      prefixIcon: const Icon(Icons.mail_outline_rounded),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Email cannot be empty';
                      }
                      final emailRegex = RegExp(
                        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                      );
                      if (!emailRegex.hasMatch(value.trim())) {
                        return 'Please enter a valid email';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 18),

                  // 4. PASSWORD INPUT FIELD
                  Text('Password'),
                  SizedBox(height: 8),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    textInputAction: TextInputAction.done,
                    enabled: !_isLoading,
                    // onFieldSubmitted: (_) => _handleEmailLogin(),
                    onFieldSubmitted: (_) => {},
                    decoration: InputDecoration(
                      hintText: 'Enter your password',
                      prefixIcon: const Icon(Icons.lock_outline_rounded),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Password cannot be empty';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),

                  // 5. FORGOT PASSWORD
                  // Align(
                  //   alignment: Alignment.centerRight,
                  //   child: TextButton(
                  //     onPressed: _isLoading
                  //         ? null
                  //         : () {
                  //             // context.pushNamed(AppRouteName.forgotPassword);
                  //           },
                  //     style: TextButton.styleFrom(
                  //       padding: EdgeInsets.zero,
                  //       minimumSize: Size.zero,
                  //       tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  //     ),
                  //     child: Text(
                  //       context.l10n.authForgotPassword,
                  //       style: context.textTheme.labelMedium?.copyWith(
                  //         color: colorScheme.primary,
                  //         fontWeight: AppTypography.semiBold,
                  //       ),
                  //     ),
                  //   ),
                  // ),
                  // SizedBox(height: 24.h),

                  // 6. SIGN IN BUTTON
                  FilledButton(
                    // onPressed: _isLoading ? null : _handleEmailLogin,
                    onPressed: _isLoading ? null : () {},
                    child: _isLoading
                        ? SizedBox(
                            width: 20,
                            height: 20,
                            child: const CircularProgressIndicator(
                              strokeWidth: 2.2,
                              color: Colors.white,
                            ),
                          )
                        : Text('Signin'),
                  ),
                  SizedBox(height: 28),

                  // // 7. DIVIDER
                  // Row(
                  //   children: [
                  //     Expanded(
                  //       child: Divider(color: colorScheme.outlineVariant),
                  //     ),
                  //     Padding(
                  //       padding: EdgeInsets.symmetric(horizontal: 12.w),
                  //       child: Text(
                  //         context.l10n.authOrDivider,
                  //         style: context.textTheme.labelSmall?.copyWith(
                  //           color: colorScheme.outline,
                  //           letterSpacing: 0.8,
                  //         ),
                  //       ),
                  //     ),
                  //     Expanded(
                  //       child: Divider(color: colorScheme.outlineVariant),
                  //     ),
                  //   ],
                  // ),
                  // SizedBox(height: 24.h),

                  // // 8. GOOGLE SIGN-IN BUTTON
                  // OutlinedButton(
                  //   style: OutlinedButton.styleFrom(
                  //     foregroundColor: colorScheme.onSurface,
                  //     side: BorderSide(
                  //       color: colorScheme.outlineVariant.withValues(
                  //         alpha: 0.8,
                  //       ),
                  //     ),
                  //     shape: RoundedRectangleBorder(
                  //       borderRadius: BorderRadius.circular(10.r),
                  //     ),
                  //     minimumSize: Size(double.infinity, 48.h),
                  //   ),
                  //   onPressed: _isLoading ? null : _handleGoogleLogin,
                  //   child: Row(
                  //     mainAxisAlignment: MainAxisAlignment.center,
                  //     children: [
                  //       CustomPaint(
                  //         size: Size(20.w, 20.w),
                  //         painter: _GoogleIconPainter(),
                  //       ),
                  //       SizedBox(width: 12.w),
                  //       Text(
                  //         context.l10n.authBtnGoogle,
                  //         style: context.textTheme.labelLarge?.copyWith(
                  //           fontWeight: AppTypography.semiBold,
                  //         ),
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  // SizedBox(height: 32.h),

                  // 9. SIGN UP REDIRECT FOOTER
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Dont\'t have an account?'),
                      TextButton(
                        onPressed: _isLoading
                            ? null
                            : () {
                                // context.pushNamed(AppRouteName.register);
                              },
                        child: Text('Signup'),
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
}
