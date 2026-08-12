import 'package:flutter/material.dart';

class PainelPrevisao extends StatelessWidget {
  final String nome;
  final String tipo;
  final String duracao;
  final int pessoas;

  const PainelPrevisao({
    super.key,
    required this.nome,
    required this.tipo,
    required this.duracao,
    required this.pessoas,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Pré-visualização',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text('Atividade: $nome'),
            Text('Tipo: $tipo'),
            Text('Duração: $duracao'),
            Text('Participantes: $pessoas'),
          ],
        ),
      ),
    );
  }
}