/*
  Ejercicio 1: dividir la cuenta de un restaurante aplicando
  un cupón de descuento, el IVA y una propina opcional.
*/

import 'package:material_ui/material_ui.dart';

class Ejercicio1 extends StatefulWidget {
  const Ejercicio1({super.key});

  @override
  State<Ejercicio1> createState() => _Ejercicio1State();
}

class _Ejercicio1State extends State<Ejercicio1> {
  final subtotal = TextEditingController();
  final cupon = TextEditingController();
  final personas = TextEditingController();
  final propina = TextEditingController();
  final porcentaje = TextEditingController();

  @override
  void dispose() {
    subtotal.dispose();
    cupon.dispose();
    personas.dispose();
    propina.dispose();
    porcentaje.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        // Imagen LOCAL con bordes redondeados
        Center(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset(
              "assets/images/descarga.jpg",
              width: 150,
              height: 150,
            ),
          ),
        ),
        TextField(
          controller: subtotal,
          decoration: InputDecoration(labelText: "Subtotal del consumo"),
        ),
        TextField(
          controller: cupon,
          decoration: InputDecoration(labelText: "Cupón (DESC10, DESC20 o vacío)"),
        ),
        TextField(
          controller: personas,
          decoration: InputDecoration(labelText: "Número de personas"),
        ),
        TextField(
          controller: propina,
          decoration: InputDecoration(labelText: "¿Agregar propina? (si / no)"),
        ),
        TextField(
          controller: porcentaje,
          decoration: InputDecoration(labelText: "Porcentaje de propina"),
        ),
        SizedBox(height: 16),
        FilledButton(onPressed: () => calcular(), child: Text("Calcular")),
        OutlinedButton(onPressed: () => limpiar(), child: Text("Limpiar")),
      ],
    );
  }

  void limpiar() {
    subtotal.clear();
    cupon.clear();
    personas.clear();
    propina.clear();
    porcentaje.clear();
  }

  Future<void> calcular() async {
    // 1. Campos vacíos
    if (subtotal.text.isEmpty || personas.text.isEmpty || propina.text.isEmpty) {
      _alerta(context, "Error", "Por favor, complete todos los campos.");
      return;
    }

    // 2. Campos numéricos
    final sub = double.tryParse(subtotal.text);
    final per = int.tryParse(personas.text);
    if (sub == null || per == null) {
      _alerta(context, "Error", "El subtotal y las personas deben ser números.");
      return;
    }

    final respuesta = propina.text;
    if (respuesta != "si" && respuesta != "no") {
      _alerta(context, "Error", "En propina escriba «si» o «no».");
      return;
    }

    double por = 0;
    if (respuesta == "si") {
      final valor = double.tryParse(porcentaje.text);
      if (valor == null) {
        _alerta(context, "Error", "Ingrese un porcentaje de propina numérico.");
        return;
      }
      por = valor;
    }

    // 3. Condiciones
    if (por < 0 || por > 30 || per < 1) {
      _alerta(
        context,
        "Error",
        "La propina debe estar entre 0 y 30 y las personas deben ser al menos 1.",
      );
      return;
    }

    // 4. Cupón
    double tasa = 0;
    final codigo = cupon.text;

    if (codigo == "DESC10") {
      tasa = 0.10;
    } else if (codigo == "DESC20" && sub >= 50) {
      tasa = 0.20;
    } else if (codigo != "") {
      // Cupón inexistente o DESC20 con menos de $50: avisa y sigue sin descuento
      await _alerta(context, "Aviso", "Cupón no válido");
    }

    // 5. Fórmulas
    final descuento = sub * tasa;
    final base = sub - descuento;
    final iva = base * 0.15;
    final valorPropina = base * por / 100;
    final total = base + iva + valorPropina;
    final cuota = total / per;

    _alerta(
      context,
      "Resultado",
      "Descuento: \$${descuento.toStringAsFixed(2)}\n"
      "IVA: \$${iva.toStringAsFixed(2)}\n"
      "Propina: \$${valorPropina.toStringAsFixed(2)}\n"
      "Total a pagar: \$${total.toStringAsFixed(2)}\n"
      "Cuota por persona: \$${cuota.toStringAsFixed(2)}",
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
