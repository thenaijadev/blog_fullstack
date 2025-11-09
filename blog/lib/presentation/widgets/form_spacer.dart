import 'package:flutter/material.dart';

class FormSpacer extends StatelessWidget {
  final double height;

  const FormSpacer({
    super.key,
    this.height = 20,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: height);
  }
}

