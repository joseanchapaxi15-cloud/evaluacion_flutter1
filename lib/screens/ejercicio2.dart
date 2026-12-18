/*
  Ejercicio 2: velocidad final y distancia recorrida de un objeto
  con aceleración constante, e indicar si acelera o frena.
*/

import 'package:material_ui/material_ui.dart';

class Ejercicio2 extends StatefulWidget {
  const Ejercicio2({super.key});

  @override
  State<Ejercicio2> createState() => _Ejercicio2State();
}

class _Ejercicio2State extends State<Ejercicio2> {
  final velocidad = TextEditingController();
  final aceleracion = TextEditingController();
  final tiempo = TextEditingController();

  @override
  void dispose() {
    velocidad.dispose();
    aceleracion.dispose();
    tiempo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        TextField(
          controller: velocidad,
          decoration: InputDecoration(labelText: "Velocidad inicial (m/s)"),
        ),
        TextField(
          controller: aceleracion,
          decoration: InputDecoration(labelText: "Aceleración (m/s²)"),
        ),
        TextField(
          controller: tiempo,
          decoration: InputDecoration(labelText: "Tiempo (s)"),
        ),
        SizedBox(height: 16),
        FilledButton(onPressed: () => calcular(), child: Text("Calcular")),
        OutlinedButton(onPressed: () => limpiar(), child: Text("Limpiar")),
      ],
    );
  }

  void limpiar() {
    velocidad.clear();
    aceleracion.clear();
    tiempo.clear();
  }

  Future<void> calcular() async {
    // 1. Campos vacíos
    if (velocidad.text.isEmpty || aceleracion.text.isEmpty || tiempo.text.isEmpty) {
      _alerta(context, "Error", "Por favor, complete todos los campos.");
      return;
    }

    // 2. Campos numéricos
    final vi = double.tryParse(velocidad.text);
    final a = double.tryParse(aceleracion.text);
    final t = double.tryParse(tiempo.text);
    if (vi == null || a == null || t == null) {
      _alerta(context, "Error", "Todos los campos deben ser números.");
      return;
    }

    // 3. Tiempo mayor a 0
    if (t <= 0) {
      _alerta(context, "Error", "Error: el tiempo debe ser mayor a 0.");
      return;
    }

    // 4. Fórmulas
    final vf = vi + a * t;
    final d = vi * t + 0.5 * a * t * t;

    String estado = "Velocidad constante";
    if (a > 0) {
      estado = "Acelerando";
    } else if (a < 0) {
      estado = "Frenando";
    }

    // 5. Frenando y la velocidad final sale negativa
    if (a < 0 && vf < 0) {
      final tFrenado = -vi / a;
      final dFrenado = (vi * vi) / (-2 * a);

      await _alerta(
        context,
        "Aviso",
        "El objeto se detuvo antes de ese tiempo.\n"
        "Tiempo de frenado: ${tFrenado.toStringAsFixed(2)} s\n"
        "Distancia hasta detenerse: ${dFrenado.toStringAsFixed(2)} m",
      );
    }

    _alerta(
      context,
      "Resultado",
      "Velocidad final: ${vf.toStringAsFixed(2)} m/s\n"
      "Distancia recorrida: ${d.toStringAsFixed(2)} m\n"
      "Estado: $estado",
    );
  }
}

Future<void> _alerta(BuildContext context, String titulo, String mensaje) {
  return showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(titulo),
      content: Text(mensaje),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text("Cerrar"),
        ),
      ],
    ),
  );
}
