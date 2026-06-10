class User {
  String usuario;
  String pass;

  User({required this.usuario, required this.pass});
}

User usuarioCorrecto = User(
  usuario: 'tomas',
  pass: 'ORT1234',
);

class Product {
  String nombre;
  String descripcion;
  double precio;
  int cantidad;

  Product({
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.cantidad,
  });
}