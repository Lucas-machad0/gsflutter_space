import 'package:flutter/material.dart';
import 'package:gsflutter_space/model/detrito.dart';

class DetritoCard extends StatelessWidget {
  final Detrito detrito;
  final Function(Detrito)? onClick;

  const DetritoCard({super.key, required this.detrito, this.onClick});

  Color _corRisco() {
    if (detrito.risco == 'Alto') return Colors.red;
    if (detrito.risco == 'Médio') return Colors.orange;
    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClick != null ? () => onClick!(detrito) : null,
      child: Padding(
        padding: EdgeInsets.only(bottom: 8),
        child: Card(
          child: Padding(
            padding:  EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(detrito.nome, style: Theme.of(context).textTheme.titleMedium),
                      SizedBox(height: 4),
                      Text(detrito.tipo, style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
                Chip(
                  label: Text(detrito.risco, style: const TextStyle(color: Colors.white, fontSize: 12)),
                  backgroundColor: _corRisco(),
                  padding: EdgeInsets.zero,
                ),
                SizedBox(width: 8),
                Icon(Icons.chevron_right),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
