import 'package:flutter/material.dart';
import 'package:gsflutter_space/navigation/app_routes.dart';
import 'package:gsflutter_space/ui/components/space_top_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SpaceTopBar(
        titulo: 'SpaceTrash 🛰️',
        actions: [
          IconButton(
            icon:  Icon(Icons.arrow_back),
            tooltip: 'Voltar à introdução',
            onPressed: () =>
                Navigator.pushReplacementNamed(context, AppRoutes.intro),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('O que você quer explorar?',
                style: Theme.of(context).textTheme.titleLarge),

             SizedBox(height: 20),

            _MenuCard(
              icone: Icons.satellite_alt,
              titulo: 'Detritos Espaciais',
              subtitulo: 'Veja a lista de objetos em órbita',
              onTap: () => Navigator.pushNamed(context, AppRoutes.lista),
            ),

             SizedBox(height: 12),
             
            _MenuCard(
              icone: Icons.info_outline,
              titulo: 'Resumo',
              subtitulo: 'Entenda o problema do lixo espacial',
              onTap: () => Navigator.pushNamed(context, AppRoutes.resumo),
            ),
          ],
        ),
      ),
    );
  }
}


class _MenuCard extends StatelessWidget {
  final IconData icone;
  final String titulo;
  final String subtitulo;
  final VoidCallback onTap;

  const _MenuCard({
    required this.icone,
    required this.titulo,
    required this.subtitulo,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icone, size: 32),
        title: Text(titulo, style:  TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitulo),
        trailing:  Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}