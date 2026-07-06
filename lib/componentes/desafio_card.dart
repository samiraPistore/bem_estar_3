import 'package:flutter/material.dart';

class DesafioCard extends StatelessWidget {
  final int numeroDesafio;
  final bool isConcluido;
  final String? titulo;

  const DesafioCard({
    super.key,
    required this.numeroDesafio,
    required this.isConcluido,
    this.titulo,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: isConcluido ? theme.surface : theme.secondary,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ListTile(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),

        leading: Icon(
          isConcluido
              ? Icons.check_circle
              : Icons.radio_button_unchecked,
          color: theme.onSurface,
        ),

        title: Text(
          'Desafio $numeroDesafio: ${titulo ?? "Sem título"} - '
          '${isConcluido ? "Concluído" : "Em aberto"}',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}