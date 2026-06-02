import 'package:flutter/material.dart';
import 'package:gsflutter_space/navigation/app_routes.dart';


class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  int _currentPage = 0;

  final List<Map<String, String>> _pages = [
    {
      'image': 'assets/images/intro_planet.png',
      'title': 'O Problema Invisível',
      'description':
          'Há mais de 27.000 objetos abandonados orbitando a Terra agora mesmo. '
          'Satélites inativos, partes de foguetes e fragmentos que viajam a 28.000 km/h '
          'ameaçam o GPS, a internet e as comunicações que usamos todo dia.',
    },
    {
      'image': 'assets/images/intro2.png',
      'title': 'Por Que É Perigoso?',
      'description':
          'Um fragmento de apenas 1 cm viajando a 28.000 km/h tem energia equivalente '
          'a uma granada de mão. Colisões em cadeia podem gerar uma reação que torna '
          'certas órbitas inutilizáveis por décadas — o chamado Síndrome de Kessler.',
    },
    {
      'image': 'assets/images/intro3.png',
      'title': 'O Que Podemos Fazer?',
      'description':
          'Agências espaciais monitoram os detritos 24 horas por dia e manobram '
          'satélites para evitar colisões. Novas tecnologias de captura e remoção '
          'de lixo espacial estão sendo desenvolvidas para proteger o futuro da exploração.',
    },
  ];

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      setState(() {
        _currentPage++;
      });
    }
  }

  void _prevPage() {
    if (_currentPage > 0) {
      setState(() {
        _currentPage--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final page = _pages[_currentPage];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  page['image']!,
                  width: 280,
                  height: 280,
                  fit: BoxFit.cover,
                ),
              ),

              SizedBox(height: 32),

              Text(
                page['title']!,
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 16),

              Text(
                page['description']!,
                style: TextStyle(fontSize: 15, height: 1.6),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 24),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _pages.length,
                  (index) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: _currentPage == index ? 20 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: _currentPage == index
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
              ),
              
              
              SizedBox(height: 40),

              Row(
                children: [
                  if (_currentPage > 0)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _prevPage,
                        child: Text('Voltar'),
                      ),
                    ),


                  Expanded(
                    child: ElevatedButton(
                      onPressed: _currentPage < _pages.length - 1
                          ? _nextPage
                          : () => Navigator.pushReplacementNamed(
                              context, AppRoutes.home),
                      child: Text(
                        _currentPage < _pages.length - 1
                            ? 'Avançar'
                            : 'Explorar',
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}