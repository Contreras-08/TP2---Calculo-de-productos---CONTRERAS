import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tp1_login_contreras/modals.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  TextEditingController campoNombre = TextEditingController();
  TextEditingController campoDescripcion = TextEditingController();
  TextEditingController campoPrecio = TextEditingController();
  TextEditingController campoCantidad = TextEditingController();

  String mensaje = '';
  int totalProductos = 0;


  String nombreMasCaro = '';
  String descripcionMasCaro = '';
  double precioMasCaro = 0;


  String nombreMasBarato = '';
  String descripcionMasBarato = '';
  double precioMasBarato = 0;

 
  String nombreMayorCantidad = '';
  String descripcionMayorCantidad = '';
  int mayorCantidad = 0;


  String nombreMenorCantidad = '';
  String descripcionMenorCantidad = '';
  int menorCantidad = 0;


  double sumaPrecio = 0;


  void cargarProducto() {
    String nombre = campoNombre.text.trim();
    String descripcion = campoDescripcion.text.trim();
    String precioTexto = campoPrecio.text.trim();
    String cantidadTexto = campoCantidad.text.trim();

    if (nombre.isEmpty ||
        descripcion.isEmpty ||
        precioTexto.isEmpty ||
        cantidadTexto.isEmpty) {
      setState(() {
        mensaje = 'Completá todos los campos';
      });
      return;
    }


    double? precio = double.tryParse(precioTexto);
    int? cantidad = int.tryParse(cantidadTexto);

    if (precio == null || cantidad == null) {
      setState(() {
        mensaje = 'Precio y cantidad deben ser números válidos';
      });
      return;
    }

    if (precio <= 0 || cantidad <= 0) {
      setState(() {
        mensaje = 'Precio y cantidad deben ser mayores a 0';
      });
      return;
    }


    Product nuevoProducto = Product(
      nombre: nombre,
      descripcion: descripcion,
      precio: precio,
      cantidad: cantidad,
    );

    setState(() {
      totalProductos = totalProductos + 1;
      sumaPrecio = sumaPrecio + nuevoProducto.precio;


      if (totalProductos == 1) {
        nombreMasCaro = nuevoProducto.nombre;
        descripcionMasCaro = nuevoProducto.descripcion;
        precioMasCaro = nuevoProducto.precio;

        nombreMasBarato = nuevoProducto.nombre;
        descripcionMasBarato = nuevoProducto.descripcion;
        precioMasBarato = nuevoProducto.precio;

        nombreMayorCantidad = nuevoProducto.nombre;
        descripcionMayorCantidad = nuevoProducto.descripcion;
        mayorCantidad = nuevoProducto.cantidad;

        nombreMenorCantidad = nuevoProducto.nombre;
        descripcionMenorCantidad = nuevoProducto.descripcion;
        menorCantidad = nuevoProducto.cantidad;
      } else {

        if (nuevoProducto.precio > precioMasCaro) {
          nombreMasCaro = nuevoProducto.nombre;
          descripcionMasCaro = nuevoProducto.descripcion;
          precioMasCaro = nuevoProducto.precio;
        }

        if (nuevoProducto.precio < precioMasBarato) {
          nombreMasBarato = nuevoProducto.nombre;
          descripcionMasBarato = nuevoProducto.descripcion;
          precioMasBarato = nuevoProducto.precio;
        }

        if (nuevoProducto.cantidad > mayorCantidad) {
          nombreMayorCantidad = nuevoProducto.nombre;
          descripcionMayorCantidad = nuevoProducto.descripcion;
          mayorCantidad = nuevoProducto.cantidad;
        }

        if (nuevoProducto.cantidad < menorCantidad) {
          nombreMenorCantidad = nuevoProducto.nombre;
          descripcionMenorCantidad = nuevoProducto.descripcion;
          menorCantidad = nuevoProducto.cantidad;
        }
      }

      mensaje = 'Producto "$nombre" cargado correctamente';
    });

    campoNombre.clear();
    campoDescripcion.clear();
    campoPrecio.clear();
    campoCantidad.clear();
  }

  void irAResultados() {
    if (totalProductos == 0) {
      setState(() {
        mensaje = 'Cargá al menos un producto antes de calcular';
      });
      return;
    }

    double precioPromedio = sumaPrecio / totalProductos;

    Map<String, dynamic> datos = {
      'totalProductos': totalProductos,
      'nombreMasCaro': nombreMasCaro,
      'descripcionMasCaro': descripcionMasCaro,
      'precioMasCaro': precioMasCaro,
      'nombreMasBarato': nombreMasBarato,
      'descripcionMasBarato': descripcionMasBarato,
      'precioMasBarato': precioMasBarato,
      'nombreMayorCantidad': nombreMayorCantidad,
      'descripcionMayorCantidad': descripcionMayorCantidad,
      'mayorCantidad': mayorCantidad,
      'nombreMenorCantidad': nombreMenorCantidad,
      'descripcionMenorCantidad': descripcionMenorCantidad,
      'menorCantidad': menorCantidad,
      'precioPromedio': precioPromedio,
    };

    context.go('/resultados', extra: datos);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cargar productos')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Productos cargados: $totalProductos',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: campoNombre,
              decoration: const InputDecoration(
                labelText: 'Nombre',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: campoDescripcion,
              decoration: const InputDecoration(
                labelText: 'Descripción',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: campoPrecio,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Precio',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: campoCantidad,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Cantidad',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: cargarProducto,
                child: const Text('Ingresar producto'),
              ),
            ),
            const SizedBox(height: 12),

            // Mensaje de estado
            Text(
              mensaje,
              style: TextStyle(
                color: mensaje.contains('correctamente')
                    ? Colors.green
                    : Colors.red,
              ),
            ),
            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: irAResultados,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Calcular'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}