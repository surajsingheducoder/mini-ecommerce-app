import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class PasswordTextField extends StatefulWidget {
  final String hint;
  final TextEditingController controller;

  const PasswordTextField({
    super.key,
    required this.hint,
    required this.controller,
  });

  @override
  State<PasswordTextField> createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends State<PasswordTextField> {
  bool _isObscure = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: _isObscure,
      validator: (value) {
        if (value!.isEmpty) return "Password is required";
        if (value.length < 6) return "Min 6 characters";
        return null;
      },
      decoration: InputDecoration(
        hintText: widget.hint,
        filled: true,
        fillColor: AppColors.white,
        contentPadding:
        const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
        suffixIcon: IconButton(
          icon: Icon(
            _isObscure
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
          ),
          onPressed: () {
            setState(() {
              _isObscure = !_isObscure;
            });
          },
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
