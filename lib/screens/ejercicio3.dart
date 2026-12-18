

import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:http/http.dart' as http;
import 'package:parcial_01/screens/detalle.dart';

class Ejercicio3 extends StatelessWidget {
  const Ejercicio3({super.key});

  @override
  Widget build(BuildContext context) {
    return lista();
  }
}

// Clase modelo (lo pide el PDF)
class Ciudad {
  String nombre;
  String provincia;
  String descripcion;
  String imagen;
  int poblacion;
  String altitud;
  double latitud;
  double longitud;
  List atracciones;

  Ciudad(
    this.nombre,
    this.provincia,
    this.descripcion,
    this.imagen,
    this.poblacion,
    this.altitud,
    this.latitud,
    this.longitud,
    this.atracciones,
  );

  // Recibe una ciudad del JSON (igual que "cancion" en app_08)
  factory Ciudad.fromJson(Map ciudad) {
    return Ciudad(
      ciudad['nombre'],
      ciudad['provincia'],
      ciudad['descripcion'],
      ciudad['informacion']['imagen'],
      ciudad['informacion']['poblacion'],
      ciudad['informacion']['altitud'],
      ciudad['informacion']['latitud'],
      ciudad['informacion']['longitud'],
      ciudad['informacion']['atracciones_turisticas'],
    );
  }
}

// Lee el JSON externo
Future<List<Ciudad>> leerCiudades(String url) async {
  final respuesta = await http.get(Uri.parse(url));
  final datos = json.decode(respuesta.body)['ciudades'];

  List<Ciudad> ciudades = [];
  for (var ciudad in datos) {
    ciudades.add(Ciudad.fromJson(ciudad));
  }
  return ciudades;
}

// 2769643 -> 2.769.643
String separarMiles(int numero) {
  String texto = numero.toString();
  String resultado = "";
  int contador = 0;

  for (int i = texto.length - 1; i >= 0; i--) {
    resultado = texto[i] + resultado;
    contador++;
    if (contador % 3 == 0 && i > 0) {
      resultado = "." + resultado;
    }
  }
  return resultado;
}

// Widget lista
Widget lista() {
  String url = "https://jritsqmet.github.io/web-api/ciudades2.json";

  return FutureBuilder(
    future: leerCiudades(url),
    builder: (context, snapshot) {
      // Error
      if (snapshot.hasError) {
        return Center(
          child: Text("Ocurrió un error al cargar las ciudades. Por favor, intente más tarde."),
        );
      }

      // Datos listos
      if (snapshot.hasData) {
        final data = snapshot.data!;

        int total = 0;
        for (var ciudad in data) {
          total = total + ciudad.poblacion;
        }

        return Column(
          children: [
            Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                "Total de habitantes: ${separarMiles(total)}",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: data.length,
                itemBuilder: (context, index) {
                  final ciudad = data[index];

                  return Card(
                    child: ListTile(
                      leading: Image.network(ciudad.imagen, width: 70),
                      title: Text(ciudad.nombre),
                      subtitle: Text(
                        "Provincia: ${ciudad.provincia}\n"
                        "Población: ${separarMiles(ciudad.poblacion)}",
                      ),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Detalle(ciudad: ciudad),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      }

      // Cargando
      return Center(child: CircularProgressIndicator());
    },
  );
}
