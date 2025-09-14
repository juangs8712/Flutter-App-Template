import 'package:flutter/material.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class PasswordWidget extends StatefulWidget {
  const PasswordWidget({
    super.key,
    this.errorText,
    this.hintText = '*******',
    this.labelText = 'Contraseña *',
    this.controller,
    this.prefixIcon,
    this.onChanged,
    this.onFieldSubmitted,
  });

  final String? errorText;
  final String hintText;
  final String labelText;
  final Widget? prefixIcon;
  final TextEditingController? controller;
  final void Function(String value )? onChanged;
  final void Function(String value )? onFieldSubmitted;
  @override
  State<PasswordWidget> createState() => _PasswordWidgetState();
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class _PasswordWidgetState extends State<PasswordWidget> {
  bool obscureText = true;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        hintText: widget.hintText,
        labelText: widget.labelText,
        errorText: widget.errorText,
        prefixIcon: widget.prefixIcon,
        suffixIcon: IconButton(
          onPressed: () => setState(()=> obscureText = !obscureText ),
          icon: Icon(
            !obscureText
              ? Icons.lock_open_outlined
              : Icons.lock,
            color: Theme.of(context).colorScheme.secondaryContainer,
          ),
        ),
      ),
      onChanged: widget.onChanged,
      onFieldSubmitted: widget.onFieldSubmitted,
    );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~