import 'package:flutter/material.dart';

class Pagina2 extends StatelessWidget {
  const Pagina2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1A2E),
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Perfil Profesional",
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
                  colors: [Color(0xFF11998E), Color(0xFF38EF7D)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF11998E).withOpacity(0.4),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.person_rounded, color: Colors.white, size: 40),
                  SizedBox(height: 12),
                  Text(
                    "Haniel Ramirez",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "Análisis y Desarrollo de Software",
                    style: TextStyle(fontSize: 13, color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            _seccion("Sobre mí", Icons.info_outline_rounded),
            const SizedBox(height: 12),
            _item(
              "👨‍💻 Estudiante de Análisis y Desarrollo de Software",
              const Color(0xFF11998E),
            ),
            _item(
              "💡 Interés en desarrollo de aplicaciones móviles",
              const Color(0xFF1ABC9C),
            ),
            _item(
              "🧠 Capacidad de aprendizaje continuo",
              const Color(0xFF16A085),
            ),
            _item(
              "🤝 Trabajo en equipo y comunicación",
              const Color(0xFF0E8C7A),
            ),
            _item(
              "🚀 Enfocado en crecimiento profesional",
              const Color(0xFF0D7A6A),
            ),

            const SizedBox(height: 28),

            _seccion("Lenguajes", Icons.code_rounded),
            const SizedBox(height: 12),
            Row(
              children: [
                _chip("Dart", const Color(0xFF0553B1)),
                const SizedBox(width: 10),
                _chip("HTML", const Color(0xFFE44D26)),
                const SizedBox(width: 10),
                _chip("CSS", const Color(0xFF264DE4)),
              ],
            ),

            const SizedBox(height: 28),

            _seccion("Herramientas", Icons.build_rounded),
            const SizedBox(height: 12),
            Row(
              children: [
                _chip("VS Code", const Color(0xFF007ACC)),
                const SizedBox(width: 10),
                _chip("Git", const Color(0xFFF05032)),
                const SizedBox(width: 10),
                _chip("Flutter", const Color(0xFF54C5F8)),
              ],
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

  Widget _chip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.6), width: 1.5),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}
