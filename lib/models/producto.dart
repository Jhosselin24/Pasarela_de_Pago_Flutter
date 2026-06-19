class Producto {
  final String nombre;
  final double precio;
  final String emoji;

  const Producto({
    required this.nombre,
    required this.precio,
    required this.emoji,
  });
}

final List<Producto> productos = [
  const Producto(nombre: 'Audífonos Bluetooth', precio: 25, emoji: '🎧'),
  const Producto(nombre: 'Teclado Mecánico',    precio: 45, emoji: '⌨️'),
  const Producto(nombre: 'Mouse Gamer',          precio: 30, emoji: '🖱️'),
  const Producto(nombre: 'Webcam HD',            precio: 55, emoji: '📷'),
  const Producto(nombre: 'Pad de carga',         precio: 20, emoji: '⚡'),
  const Producto(nombre: 'Hub USB-C',            precio: 35, emoji: '🔌'),
];