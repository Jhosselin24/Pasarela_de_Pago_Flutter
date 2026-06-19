import 'package:flutter/material.dart';
import '../models/producto.dart';
import '../utils/neon_theme.dart';
import '../widgets/neon_box.dart';
import '../widgets/glow_text.dart';
import '../widgets/neon_button.dart';
import 'pago_page.dart';

class ResumenPage extends StatelessWidget {
  final Producto producto;
  const ResumenPage({super.key, required this.producto});

  double get _impuesto => producto.precio * 0.12;
  double get _total => producto.precio + _impuesto;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const GlowText(
          'RESUMEN',
          style: TextStyle(color: NeonColors.textWhite, fontSize: 16, letterSpacing: 4),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 16),
            NeonBox(
              padding: const EdgeInsets.all(28),
              child: Column(
                children: [
                  Text(producto.emoji, style: const TextStyle(fontSize: 64)),
                  const SizedBox(height: 16),
                  GlowText(
                    producto.nombre,
                    style: const TextStyle(
                      color: NeonColors.textWhite,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  _divider(),
                  const SizedBox(height: 20),
                  _row('Subtotal', '\$${producto.precio.toStringAsFixed(2)}'),
                  const SizedBox(height: 10),
                  _row('Impuestos (12%)', '\$${_impuesto.toStringAsFixed(2)}'),
                  const SizedBox(height: 16),
                  _divider(),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const GlowText(
                        'TOTAL',
                        style: TextStyle(
                          color: NeonColors.textWhite,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          letterSpacing: 2,
                        ),
                      ),
                      GlowText(
                        '\$${_total.toStringAsFixed(2)}',
                        glowColor: NeonColors.accent,
                        style: const TextStyle(
                          color: NeonColors.primaryGlow,
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: NeonButton(
                label: 'PROCEDER AL PAGO',
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PagoPage(producto: producto),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _divider() => Container(
        width: double.infinity,
        height: 1,
        color: NeonColors.primary.withOpacity(0.3),
      );

  Widget _row(String label, String value) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: NeonColors.textMuted, fontSize: 14)),
          Text(value, style: const TextStyle(color: NeonColors.textWhite, fontSize: 14)),
        ],
      );
}