class Product {
  // Atributos
  String name;
  String email; 
  String pass;

  // Constructor
  Product({required this.name, required this.email, required this.pass});
}


Product miProducto = Product(
  name: 'Tomas Contreras', 
  email: 'tomicontreras2008@gmail.com', 
  pass: 'ORT1234',
);
