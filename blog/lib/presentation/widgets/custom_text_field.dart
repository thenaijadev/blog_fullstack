import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

enum TextFieldType {
  email,
  password,
  name,
  text,
}

class CustomTextField extends HookWidget {
  final String labelText;
  final String hintText;
  final TextFieldType type;
  final TextEditingController controller;
  final bool enabled;
  final String? Function(String?)? validator;
  final TextInputAction textInputAction;
  final VoidCallback? onSubmitted;
  final bool showClearButton;

  const CustomTextField({
    super.key,
    required this.labelText,
    required this.hintText,
    required this.type,
    required this.controller,
    this.enabled = true,
    this.validator,
    this.textInputAction = TextInputAction.next,
    this.onSubmitted,
    this.showClearButton = false,
  });

  @override
  Widget build(BuildContext context) {
    final obscurePassword = useState(type == TextFieldType.password);
    final hasText = useState(controller.text.isNotEmpty);

    useEffect(() {
      void listener() {
        hasText.value = controller.text.isNotEmpty;
      }

      controller.addListener(listener);
      return () => controller.removeListener(listener);
    }, [controller]);

    final IconData prefixIcon = switch (type) {
      TextFieldType.email => Icons.email_outlined,
      TextFieldType.password => Icons.lock_outlined,
      TextFieldType.name => Icons.person_outlined,
      TextFieldType.text => Icons.text_fields_outlined,
    };
    
    Widget? suffixIcon;

    switch (type) {
      case TextFieldType.email:
        if (showClearButton && hasText.value) {
          suffixIcon = IconButton(
            icon: const Icon(Icons.clear, size: 20),
            onPressed: enabled
                ? () {
                    controller.clear();
                    hasText.value = false;
                  }
                : null,
          );
        }
        break;
      case TextFieldType.password:
        suffixIcon = IconButton(
          icon: Icon(
            obscurePassword.value
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
          ),
          onPressed: enabled
              ? () {
                  obscurePassword.value = !obscurePassword.value;
                }
              : null,
        );
        break;
      case TextFieldType.name:
      case TextFieldType.text:
        break;
    }

    return TextFormField(
      controller: controller,
      keyboardType: _getKeyboardType(),
      obscureText: type == TextFieldType.password && obscurePassword.value,
      textInputAction: textInputAction,
      enabled: enabled,
      onFieldSubmitted: onSubmitted != null ? (_) => onSubmitted!() : null,
      onChanged: (_) {
        hasText.value = controller.text.isNotEmpty;
      },
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        prefixIcon: Icon(prefixIcon),
        suffixIcon: suffixIcon,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
      validator: validator,
    );
  }

  TextInputType _getKeyboardType() {
    switch (type) {
      case TextFieldType.email:
        return TextInputType.emailAddress;
      case TextFieldType.name:
        return TextInputType.name;
      case TextFieldType.password:
      case TextFieldType.text:
        return TextInputType.text;
    }
  }
}

