import 'package:bem_estar/componentes/btn_shape.dart';
import 'package:bem_estar/componentes/desafio_list.dart';
import 'package:flutter/material.dart';
import 'package:bem_estar/componentes/custom_header.dart';

class DesafiosCScreen extends StatelessWidget {
  const DesafiosCScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Column(
        children: [
          const Header(title: 'Desafios Concluídos'),

          const SizedBox(height: 10),

          Container(
            decoration: BoxDecoration(
              color: theme.surface,
              border: Border.all(color: theme.onSurface),
              borderRadius: BorderRadius.circular(16),
            ),
            height: size.height * 0.05,
            width: size.width * 0.7,
            child: Center(
              child: Text(
                'Resumo do progresso geral',
                style: TextStyle(
                  fontSize: size.height * 0.02,
                  color: theme.onSurface,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          const Expanded(child: DesafiosList()),

          Padding(
            padding: const EdgeInsets.only(bottom: 60),
            child: CustomBtn(
              title: 'Voltar para home',
              onpress: () {
                Navigator.pushReplacementNamed(context, '/home');
              },
            ),
          ),
        ],
      ),
    );
  }
}
