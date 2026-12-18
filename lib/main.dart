import 'package:material_ui/material_ui.dart';
import 'package:parcial_01/screens/ejercicio1.dart';
import 'package:parcial_01/screens/ejercicio2.dart';
import 'package:parcial_01/screens/ejercicio3.dart';

void main() {
  runApp(AppParcial());
}

class AppParcial extends StatelessWidget {
  const AppParcial({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Cuerpo());
  }
}

class Cuerpo extends StatefulWidget {
  const Cuerpo({super.key});

  @override
  State<Cuerpo> createState() => _CuerpoState();
}

class _CuerpoState extends State<Cuerpo> {
  int indice = 0;

  List<String> titulos = ["Cuenta del restaurante", "Movimiento", "Ciudades"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titulos[indice]),
        backgroundColor: Colors.deepPurpleAccent,
        actions: [
          IconButton(
            onPressed: () => informacion(context),
            icon: Icon(Icons.info),
          ),
        ],
      ),

      // IndexedStack: las pestañas no se destruyen, así no se pierden los datos
      body: IndexedStack(
        index: indice,
        children: const [Ejercicio1(), Ejercicio2(), Ejercicio3()],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: indice,
        selectedItemColor: Colors.deepPurpleAccent,
        onTap: (i) {
          setState(() {
            indice = i;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.restaurant), label: "Cuenta"),
          BottomNavigationBarItem(icon: Icon(Icons.speed), label: "Movimiento"),
          BottomNavigationBarItem(
            icon: Icon(Icons.location_city),
            label: "Ciudades",
          ),
        ],
      ),
    );
  }
}

void informacion(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text("Información"),
      content: Text(
        "Título: Ejercicios de Programación\n"
        "Programador: Juan Paz\n"
        "Carrera: Desarrollo de Software",
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text("Cerrar"),
        ),
      ],
    ),
  );
}
