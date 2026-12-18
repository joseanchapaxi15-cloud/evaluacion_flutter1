import 'package:material_ui/material_ui.dart';
import 'package:parcial_01/screens/ejercicio3.dart';

class Detalle extends StatelessWidget {
  const Detalle({super.key, required this.ciudad});

  final Ciudad ciudad;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(ciudad.nombre),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Image.network(ciudad.imagen),
          SizedBox(height: 16),
          Text(ciudad.descripcion),
          SizedBox(height: 16),
          Text("Altitud: ${ciudad.altitud}"),
          Text("Latitud: ${ciudad.latitud}"),
          Text("Longitud: ${ciudad.longitud}"),
          SizedBox(height: 16),
          Text(
            "Atracciones turísticas",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Wrap(
            spacing: 8,
            children: [
              for (var atraccion in ciudad.atracciones) Chip(label: Text(atraccion)),
            ],
          ),
        ],
      ),
    );
  }
}
