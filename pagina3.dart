import 'package:flutter/material.dart';

class Pagina3 extends StatelessWidget {
  const Pagina3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1A2E),
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Mis Metas",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // CABECERA
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFC4A1A), Color(0xFFF7B733)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFC4A1A).withOpacity(0.4),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.flag_rounded, color: Colors.white, size: 40),
                  SizedBox(height: 12),
                  Text(
                    "Hacia dónde me dirijo",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "Metas a corto y largo plazo",
                    style: TextStyle(fontSize: 13, color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            _seccion("A corto plazo", Icons.access_time_rounded),
            const SizedBox(height: 12),
            _item(
              "💼 Conseguir mi primer empleo como desarrollador",
              const Color(0xFFF7B733),
            ),
            _item(
              "📱 Crear aplicaciones móviles completas",
              const Color(0xFFE67E22),
            ),
            _item(
              "📚 Seguir aprendiendo nuevas tecnologías",
              const Color(0xFFD35400),
            ),

            const SizedBox(height: 28),

            _seccion("A largo plazo", Icons.rocket_launch_rounded),
            const SizedBox(height: 12),
            _item(
              "🎯 Convertirme en desarrollador profesional",
              const Color(0xFFFC4A1A),
            ),
            _item(
              "🌎 Trabajar en proyectos internacionales",
              const Color(0xFFE74C3C),
            ),
            _item(
              "🚀 Crear mi propio emprendimiento digital",
              const Color(0xFFC0392B),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _seccion(String titulo, IconData icono) {
    return Row(
      children: [
        Icon(icono, color: Colors.white70, size: 20),
        const SizedBox(width: 8),
        Text(
          titulo,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white70,
          ),
        ),
      ],
    );
  }

  Widget _item(String texto, Color acento) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF16213E),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: acento.withOpacity(0.4), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: acento.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 30,
            decoration: BoxDecoration(
              color: acento,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              texto,
              style: const TextStyle(fontSize: 15, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
