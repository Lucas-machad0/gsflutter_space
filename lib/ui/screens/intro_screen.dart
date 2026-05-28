import 'package:flutter/material.dart';
import 'package:gsflutter_space/navigation/app_routes.dart';


class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Spacer(),

              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  'assets/images/intro_planet.png',
                  width: 280,
                  height: 280,
                  fit: BoxFit.cover,
                ),
              ),

              SizedBox(height: 32),

              Text(
                'O Problema Invisível',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 16),

              Text(
                'O SpaceTrash é o app que mostra o problema que poucos conhecem: '
                'há mais de 27.000 objetos abandonados orbitando a Terra agora mesmo. '
                'Satélites inativos, partes de foguetes e fragmentos que viajam a 28.000 km/h '
                'ameaçam o GPS, a internet e as comunicações que usamos todo dia.',
                style: TextStyle(fontSize: 15, height: 1.6),
                textAlign: TextAlign.center,
              ),

              Spacer(),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () =>
                      Navigator.pushReplacementNamed(context, AppRoutes.home),
                  child: Text('Explorar'),
                ),
              ),

              SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}