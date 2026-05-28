import 'package:flutter/material.dart';
import 'package:gsflutter_space/model/detrito.dart';
import 'package:gsflutter_space/navigation/app_routes.dart';
import 'package:gsflutter_space/ui/components/space_top_bar.dart';

class DetalheScreen extends StatelessWidget {
  final Detrito detrito;

  const DetalheScreen({super.key, required this.detrito});

  Color _corRisco() {
    if (detrito.risco == 'Alto') return Colors.red;
    if (detrito.risco == 'Médio') return Colors.orange;
    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SpaceTopBar(titulo: detrito.nome),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Chip(label: Text(detrito.tipo)),
                
                SizedBox(width: 8),

                Chip(
                  label: Text(detrito.risco, style: const TextStyle(color: Colors.white)),
                  backgroundColor: _corRisco(),
                ),
              ],
            ),
            SizedBox(height: 16),

            Text('Sobre este objeto', style: Theme.of(context).textTheme.titleMedium),
            
            SizedBox(height: 8),
            
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(detrito.descricao, style: Theme.of(context).textTheme.bodyMedium),
              ),
            ),
          ],
        ),
      ),
    );
  }
}