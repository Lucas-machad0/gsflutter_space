import 'package:flutter/material.dart';
import 'package:gsflutter_space/model/detrito.dart';
import 'package:gsflutter_space/navigation/app_routes.dart';
import 'package:gsflutter_space/repository/detrito_repository.dart';
import 'package:gsflutter_space/ui/components/detrito_card.dart';
import 'package:gsflutter_space/ui/components/space_top_bar.dart';

class ListaScreen extends StatefulWidget {
  const ListaScreen({super.key});

  @override
  State<ListaScreen> createState() => _ListaScreenState();
}

class _ListaScreenState extends State<ListaScreen> {
  late List<Detrito> _lista;
  String _filtro = 'Todos';

  final _tipos = ['Todos', 'Satélite', 'Foguete', 'Fragmento', 'Ativo'];

  @override
  void initState() {
    super.initState();
    _lista = getTodosDetritos();
  }

  void _aplicarFiltro(String tipo) {
    setState(() {
      _filtro = tipo;
      _lista = tipo == 'Todos' ? getTodosDetritos() : getDetritosPorTipo(tipo);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SpaceTopBar(titulo: 'Detritos Espaciais'),
      body: Column(
        children: [
          SizedBox(
            height: 48,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              itemCount: _tipos.length,
              separatorBuilder: (_, __) => const SizedBox(width: 6),
              itemBuilder: (context, index) {
                final tipo = _tipos[index];
                return ChoiceChip(
                  label: Text(tipo, style: const TextStyle(fontSize: 13)),
                  selected: _filtro == tipo,
                  onSelected: (_) => _aplicarFiltro(tipo),
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  labelPadding: const EdgeInsets.symmetric(horizontal: 6),
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  visualDensity: VisualDensity.compact,
                );
              },
            ),
          ),

          Expanded(
            child: _lista.isEmpty
                ? Center(child: Text('Nenhum detrito encontrado'))
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    itemCount: _lista.length,
                    itemBuilder: (context, index) {
                      final detrito = _lista[index];
                      return DetritoCard(
                        detrito: detrito,
                        onClick: (d) => Navigator.pushNamed(
                          context,
                          AppRoutes.detalhe,
                          arguments: d,
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
