import 'package:flutter/material.dart';
import 'package:gsflutter_space/navigation/app_routes.dart';
import 'package:gsflutter_space/ui/components/space_top_bar.dart';


class ResumoScreen extends StatelessWidget {
  const ResumoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const SpaceTopBar(titulo: 'Resumo'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  'assets/images/resumo_planet.png',
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            SizedBox(height: 24),

            Text('O que é lixo espacial?',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            
            SizedBox(height: 8),
            
            Text(
              'Lixo espacial são todos os objetos artificiais abandonados que continuam '
              'orbitando a Terra sem nenhuma função. Isso inclui satélites inativos, '
              'estágios de foguetes descartados e fragmentos gerados por colisões ou explosões.',
              style: TextStyle(fontSize: 14, height: 1.6),
            ),

            SizedBox(height: 20),

            Text('Por que é um problema?',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            
            SizedBox(height: 8),
            
            Text(
              'Esses objetos viajam a cerca de 28.000 km/h em órbita baixa. '
              'Nessa velocidade, até um parafuso pode perfurar a parede de uma nave espacial. '
              'Quando dois detritos colidem, geram centenas de novos fragmentos — '
              'esse efeito em cadeia é chamado de Síndrome de Kessler.',
              style: TextStyle(fontSize: 14, height: 1.6),
            ),

            SizedBox(height: 20),

            Text('Como afeta a sua vida?',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            
            SizedBox(height: 8),

            _ItemLista(icone: '📍', texto: 'GPS pode falhar, afetando transporte e logística'),
            _ItemLista(icone: '🌐', texto: 'Internet via satélite pode ser interrompida'),
            _ItemLista(icone: '🌤', texto: 'Previsão do tempo e alertas de desastres comprometidos'),
            _ItemLista(icone: '📡', texto: 'Comunicações e TV via satélite podem cair'),

            SizedBox(height: 20),

            Text('Em números',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(child: _NumeroCard(numero: '27.000+', label: 'objetos rastreáveis')),
                
                SizedBox(width: 10),
                
                Expanded(child: _NumeroCard(numero: '500.000+', label: 'fragmentos > 1 cm')),
              ],
            ),
            
            SizedBox(height: 10),

            Row(
              children: [
                Expanded(child: _NumeroCard(numero: '28.000', label: 'km/h de velocidade')),
                
                SizedBox(width: 10),
                
                Expanded(child: _NumeroCard(numero: '60 anos', label: 'de acúmulo')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ItemLista extends StatelessWidget {
  final String icone;
  final String texto;
  const _ItemLista({required this.icone, required this.texto});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(icone, style: const TextStyle(fontSize: 16)),
          
          SizedBox(width: 8),

          Expanded(child: Text(texto, style: const TextStyle(fontSize: 14, height: 1.5))),
        ],
      ),
    );
  }
}

class _NumeroCard extends StatelessWidget {
  final String numero;
  final String label;
  const _NumeroCard({required this.numero, required this.label});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Text(numero, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontSize: 12), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
