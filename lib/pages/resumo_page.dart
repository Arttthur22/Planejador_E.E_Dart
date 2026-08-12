import 'package:flutter/material.dart';

class ResumoPage extends StatelessWidget {
  final String nome;
  final String responsavel;
  final String local;
  final String tipo;
  final double duracao;
  final double pessoas;
  final String classificacao;

  final bool projetor;
  final bool computadores;
  final bool som;
  final bool internet;
  final bool mesas;

  const ResumoPage({
    super.key,
    required this.nome,
    required this.responsavel,
    required this.local,
    required this.tipo,
    required this.duracao,
    required this.pessoas,
    required this.classificacao,
    required this.projetor,
    required this.computadores,
    required this.som,
    required this.internet,
    required this.mesas,
  });

  String tempo() {
    int m = duracao.toInt();
    int h = m ~/ 60;
    int min = m % 60;

    if (h == 0) return '$min min';
    if (min == 0) return '$h h';
    return '$h h $min min';
  }

  List<String> get alertas {
    List<String> a = [];

    if (tipo == 'Competição' && duracao < 60) {
      a.add('Competição com menos de 60 minutos.');
    }

    if (computadores && pessoas > 30) {
      a.add('Muitos participantes usando computadores.');
    }

    if (tipo == 'Apresentação cultural' && !som) {
      a.add('Apresentação cultural sem sistema de som.');
    }

    if (classificacao == 'Grande' && !mesas) {
      a.add('Atividade grande sem mesas adicionais.');
    }

    return a;
  }

  @override
  Widget build(BuildContext context) {
    bool atencao = alertas.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resumo e análise'),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(
                      atencao
                          ? Icons.warning
                          : Icons.check_circle,
                      size: 50,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      atencao
                          ? 'Requer atenção'
                          : 'Pronta para cadastro',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            const LinearProgressIndicator(
              value: 1,
            ),

            const SizedBox(height: 20),

            DataTable(
              columns: const [
                DataColumn(label: Text('Item')),
                DataColumn(label: Text('Valor')),
              ],
              rows: [
                DataRow(cells: [
                  const DataCell(Text('Atividade')),
                  DataCell(Text(nome)),
                ]),
                DataRow(cells: [
                  const DataCell(Text('Responsável')),
                  DataCell(Text(responsavel)),
                ]),
                DataRow(cells: [
                  const DataCell(Text('Local')),
                  DataCell(Text(local)),
                ]),
                DataRow(cells: [
                  const DataCell(Text('Tipo')),
                  DataCell(Text(tipo)),
                ]),
                DataRow(cells: [
                  const DataCell(Text('Duração')),
                  DataCell(Text(tempo())),
                ]),
                DataRow(cells: [
                  const DataCell(Text('Participantes')),
                  DataCell(
                    Text(pessoas.toInt().toString()),
                  ),
                ]),
                DataRow(cells: [
                  const DataCell(Text('Classificação')),
                  DataCell(Text(classificacao)),
                ]),
              ],
            ),

            const SizedBox(height: 20),

            if (atencao)
              Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Avisos',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  ...alertas.map(
                    (a) => Card(
                      child: ListTile(
                        leading: const Icon(
                          Icons.warning,
                        ),
                        title: Text(a),
                      ),
                    ),
                  ),
                ],
              ),

            const SizedBox(height: 20),

            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Voltar'),
            ),
          ],
        ),
      ),
    );
  }
}