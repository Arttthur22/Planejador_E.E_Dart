import 'package:flutter/material.dart';
import '../widgets/painel_previsao.dart';
import 'resumo_page.dart';

class ConfiguracaoPage extends StatefulWidget {
  const ConfiguracaoPage({super.key});

  @override
  State<ConfiguracaoPage> createState() =>
      _ConfiguracaoPageState();
}

class _ConfiguracaoPageState
    extends State<ConfiguracaoPage> {
  final nome = TextEditingController();
  final responsavel = TextEditingController();
  final local = TextEditingController();

  String? tipo;
  double duracao = 60;
  double pessoas = 25;

  bool projetor = false;
  bool computadores = false;
  bool som = false;
  bool internet = false;
  bool mesas = false;

  String get classificacao {
    if (pessoas <= 20) return 'Pequena';
    if (pessoas <= 50) return 'Média';
    return 'Grande';
  }

  String tempo() {
    int m = duracao.toInt();
    int h = m ~/ 60;
    int min = m % 60;

    if (h == 0) return '$min min';
    if (min == 0) return '$h h';
    return '$h h $min min';
  }

  void analisar() {
    if (nome.text.isEmpty ||
        responsavel.text.isEmpty ||
        local.text.isEmpty ||
        tipo == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Preencha os campos obrigatórios.'),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ResumoPage(
          nome: nome.text,
          responsavel: responsavel.text,
          local: local.text,
          tipo: tipo!,
          duracao: duracao,
          pessoas: pessoas,
          classificacao: classificacao,
          projetor: projetor,
          computadores: computadores,
          som: som,
          internet: internet,
          mesas: mesas,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Planejador de Evento'),
      ),

      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              child: Text(
                'Feira Escolar',
                style: TextStyle(fontSize: 22),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.delete),
              title: const Text('Limpar'),
              onTap: () {
                nome.clear();
                responsavel.clear();
                local.clear();
                Navigator.pop(context);
                setState(() {});
              },
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Configuração',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: nome,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(
                labelText: 'Nome da atividade',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: responsavel,
              decoration: const InputDecoration(
                labelText: 'Responsável',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: local,
              decoration: const InputDecoration(
                labelText: 'Local',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Tipo',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            Wrap(
              spacing: 8,
              children: [
                'Oficina',
                'Palestra',
                'Exposição',
                'Competição',
                'Apresentação cultural',
              ].map((item) {
                return ChoiceChip(
                  label: Text(item),
                  selected: tipo == item,
                  onSelected: (_) {
                    setState(() {
                      tipo = item;
                      if (item == 'Palestra') {
                        projetor = true;
                      }
                    });
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 20),

            Text(
              'Duração: ${tempo()}',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            Slider(
              value: duracao,
              min: 15,
              max: 180,
              divisions: 33,
              onChanged: (v) {
                setState(() => duracao = v);
              },
            ),

            if (tipo == 'Competição' &&
                duracao < 60)
              const Text(
                'Competição deve ter pelo menos 60 min.',
              ),

            const SizedBox(height: 10),

            ExpansionTile(
              title: const Text('Recursos'),
              children: [
                SwitchListTile(
                  title: const Text('Projetor'),
                  value: projetor,
                  onChanged: (v) =>
                      setState(() => projetor = v),
                ),
                SwitchListTile(
                  title: const Text('Computadores'),
                  value: computadores,
                  onChanged: (v) =>
                      setState(() => computadores = v),
                ),
                SwitchListTile(
                  title: const Text('Sistema de som'),
                  value: som,
                  onChanged: (v) =>
                      setState(() => som = v),
                ),
                SwitchListTile(
                  title: const Text('Internet'),
                  value: internet,
                  onChanged: (v) =>
                      setState(() => internet = v),
                ),
                SwitchListTile(
                  title: const Text('Mesas'),
                  value: mesas,
                  onChanged: (v) =>
                      setState(() => mesas = v),
                ),
              ],
            ),

            const SizedBox(height: 15),

            Text(
              'Participantes: ${pessoas.toInt()}',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            Slider(
              value: pessoas,
              min: 5,
              max: 100,
              divisions: 95,
              onChanged: (v) {
                setState(() => pessoas = v);
              },
            ),

            Text(
              'Classificação: $classificacao',
            ),

            const SizedBox(height: 20),

            PainelPrevisao(
              nome: nome.text,
              tipo: tipo ?? 'Não selecionado',
              duracao: tempo(),
              pessoas: pessoas.toInt(),
            ),

            const SizedBox(height: 80),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: analisar,
        icon: const Icon(Icons.analytics),
        label: const Text('Analisar'),
      ),
    );
  }
}