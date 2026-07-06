import 'package:bem_estar/componentes/desafio_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:bem_estar/providers/desafio_provider.dart';


class DesafiosList extends StatelessWidget {
  const DesafiosList({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DesafiosProvider>();

    final concluidos = provider.concluidos;

    return ListView.builder(
      itemCount: 5,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemBuilder: (context, index) {
        final numeroDesafio = index + 1;

        final isConcluido =
            concluidos.contains(numeroDesafio.toString());

        return DesafioCard(
          numeroDesafio: numeroDesafio,
          isConcluido: isConcluido,
        );
      },
    );
  }
}