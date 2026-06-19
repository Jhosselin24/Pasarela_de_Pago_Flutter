import 'package:flutter/material.dart';
import '../models/producto.dart';
import '../utils/neon_theme.dart';
import '../widgets/neon_box.dart';
import '../widgets/glow_text.dart';
import '../widgets/neon_button.dart';
import 'productos_page.dart';

class ResultadoPage extends StatefulWidget {
  final String estado;
  final Producto producto;
  final double total;
  final String ultimos4;

  const ResultadoPage({
    super.key,
    required this.estado,
    required this.producto,
    required this.total,
    required this.ultimos4,
  });

  @override
  State<ResultadoPage> createState() => _ResultadoPageState();
}

class _ResultadoPageState extends State<ResultadoPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _pulse;

  bool get _aprobado => widget.estado == 'APROBADO';
  Color get _color => _aprobado ? NeonColors.success : NeonColors.error;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
    _pulse = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final icon = _aprobado ? Icons.check_circle_outline : Icons.cancel_outlined;
    final msg  = _aprobado ? 'PAGO APROBADO' : 'PAGO RECHAZADO';

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Ícono pulsante
              AnimatedBuilder(
                animation: _pulse,
                builder: (_, __) => Transform.scale(
                  scale: _pulse.value,
                  child: Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: _color, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: _color.withOpacity(0.4 * _pulse.value),
                          blurRadius: 40,
                          spreadRadius: 10,
                        ),
                      ],
                    ),
                    child: Icon(icon, color: _color, size: 64),
                  ),
                ),
              ),

              const SizedBox(height: 32),

              GlowText(
                msg,
                glowColor: _color,
                style: TextStyle(
                  color: _color,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 32),

              NeonBox(
                color: _color,
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    _row('Producto', widget.producto.nombre),
                    const SizedBox(height: 12),
                    _row('Total', '\$${widget.total.toStringAsFixed(2)}'),
                    const SizedBox(height: 12),
                    _row('Tarjeta', '**** **** **** ${widget.ultimos4}'),
                    const SizedBox(height: 12),
                    _row('Estado', widget.estado,
                        valueColor: _aprobado ? NeonColors.success : NeonColors.error),
                    const SizedBox(height: 12),
                    _row('Fecha', DateTime.now().toLocal().toString().substring(0, 16)),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                child: NeonButton(
                  label: 'NUEVA COMPRA',
                  onPressed: () => Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const ProductosPage()),
                    (_) => false,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _row(String label, String value, {Color? valueColor}) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: NeonColors.textMuted, fontSize: 13)),
          Text(
            value,
            style: TextStyle(
              color: valueColor ?? NeonColors.textWhite,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      );
}