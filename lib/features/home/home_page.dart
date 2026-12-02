import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    const swatches = <String, Color>{
      'Primario': AppColors.primary,
      'Oscuro': AppColors.primaryDark,
      'Texto': AppColors.textNavy,
      'Dorado': AppColors.gold,
      'Éxito': AppColors.success,
      'Alerta': AppColors.warning,
      'Error': AppColors.danger,
    };

    return Scaffold(
      appBar: AppBar(title: const Text('Clinify')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: Image.asset('assets/images/logo_diente.png', height: 110),
          ),
          const SizedBox(height: 16),
          Text(
            'Paso 1 listo ✓',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final e in swatches.entries)
                Chip(
                  backgroundColor: e.value,
                  side: BorderSide.none,
                  label: Text(
                    e.key,
                    style: TextStyle(
                      color: e.value == AppColors.gold
                          ? AppColors.textNavy
                          : Colors.white,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 24),
          const TextField(
            decoration: InputDecoration(labelText: 'Campo de prueba'),
          ),
          const SizedBox(height: 16),
          FilledButton(onPressed: () {}, child: const Text('Botón de prueba')),
        ],
      ),
    );
  }
}
