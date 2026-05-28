import 'package:gsflutter_space/model/detrito.dart';

List<Detrito> getTodosDetritos() {
  return [
    const Detrito(
      nome: 'Satélite Vanguard 1',
      tipo: 'Satélite',
      risco: 'Médio',
      descricao: 'Um dos primeiros satélites dos EUA. Parou de funcionar em 1964 e orbita a Terra até hoje sem nenhuma função.',
    ),
    const Detrito(
      nome: 'Fragmento Fengyun-1C',
      tipo: 'Fragmento',
      risco: 'Alto',
      descricao: 'Resultado de um teste antisatélite chinês em 2007. Gerou mais de 3.000 fragmentos rastreáveis.',
    ),
    const Detrito(
      nome: 'Estágio Ariane 4',
      tipo: 'Foguete',
      risco: 'Alto',
      descricao: 'Parte de um foguete europeu abandonada em órbita. Viaja a mais de 28.000 km/h.',
    ),
    const Detrito(
      nome: 'Satélite Envisat',
      tipo: 'Satélite',
      risco: 'Médio',
      descricao: 'Satélite da ESA que parou de funcionar em 2012. Tem 8 toneladas e representa risco de colisão.',
    ),
    const Detrito(
      nome: 'Fragmento Iridium-33',
      tipo: 'Fragmento',
      risco: 'Alto',
      descricao: 'Resultado da primeira colisão acidental entre dois satélites em 2009. Gerou mais de 2.000 fragmentos.',
    ),
    const Detrito(
      nome: 'ISS - Estação Espacial',
      tipo: 'Ativo',
      risco: 'Baixo',
      descricao: 'Satélite ativo habitado. Faz manobras regulares para desviar de detritos e proteger os astronautas.',
    ),
  ];
}

List<Detrito> getDetritosPorTipo(String tipo) {
  return getTodosDetritos().where((d) => d.tipo == tipo).toList();
}
