import 'package:flutter/material.dart';

class DesafioCardAtual extends StatelessWidget {
  final String texto;

  const DesafioCardAtual({super.key, required this.texto});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Text(
        texto,
        style: TextStyle(
          color: theme.onSurface,
          fontSize: 20,
        ),
      ),
    );
  }
}