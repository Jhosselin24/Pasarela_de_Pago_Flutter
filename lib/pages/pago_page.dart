import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/producto.dart';
import '../services/pago_service.dart';
import '../utils/neon_theme.dart';
import '../utils/simulacion.dart';
import '../widgets/glow_text.dart';
import '../widgets/neon_box.dart';
import '../widgets/neon_button.dart';
import '../widgets/neon_input.dart';
import 'resultado_page.dart';

class PagoPage extends StatefulWidget {
  final Producto producto;
  const PagoPage({super.key, required this.producto});

  @override
  State<PagoPage> createState() => _PagoPageState();
}

class _PagoPageState extends State<PagoPage> {
  final _formKey       = GlobalKey<FormState>();
  final _titularCtrl   = TextEditingController();
  final _tarjetaCtrl   = TextEditingController();
  final _expiracionCtrl = TextEditingController();
  final _cvvCtrl       = TextEditingController();
  bool _loading = false;

  double get _total => widget.producto.precio * 1.12;

  @override
  void dispose() {
    _titularCtrl.dispose();
    _tarjetaCtrl.dispose();
    _expiracionCtrl.dispose();
    _cvvCtrl.dispose();
    super.dispose();
  }

  Future<void> _pagar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);

    final estado = simularPago();

    try {
      await PagoService.guardarPago(
        producto: widget.producto.nombre,
        total: _total,
        titular: _titularCtrl.text,
        tarjeta: _tarjetaCtrl.text,
        estado: estado,
      );
    } catch (e) {
      debugPrint('Error guardando pago: $e');
    }

    if (!mounted) return;
    setState(() => _loading = false);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ResultadoPage(
          estado: estado,
          producto: widget.producto,
          total: _total,
          ultimos4: _tarjetaCtrl.text.substring(_tarjetaCtrl.text.length - 4),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const GlowText(
          'DATOS DE PAGO',
          style: TextStyle(color: NeonColors.textWhite, fontSize: 16, letterSpacing: 4),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Resumen del pedido
              NeonBox(
                color: NeonColors.accent,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(widget.producto.nombre,
                        style: const TextStyle(color: NeonColors.textWhite, fontSize: 14)),
                    GlowText(
                      '\$${_total.toStringAsFixed(2)}',
                      glowColor: NeonColors.accent,
                      style: const TextStyle(
                        color: NeonColors.textWhite,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),
              _label('TITULAR DE LA TARJETA'),
              const SizedBox(height: 10),
              NeonInput(
                controller: _titularCtrl,
                label: 'Nombre completo',
                hint: 'Como aparece en la tarjeta',
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'Campo obligatorio' : null,
              ),

              const SizedBox(height: 20),
              _label('NÚMERO DE TARJETA'),
              const SizedBox(height: 10),
              NeonInput(
                controller: _tarjetaCtrl,
                label: 'Número de tarjeta',
                hint: '0000000000000000',
                keyboardType: TextInputType.number,
                maxLength: 16,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Campo obligatorio';
                  if (v.length < 16) return 'Debe tener 16 dígitos';
                  return null;
                },
              ),

              const SizedBox(height: 20),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _label('EXPIRACIÓN'),
                        const SizedBox(height: 10),
                        NeonInput(
                          controller: _expiracionCtrl,
                          label: 'MM/AA',
                          hint: '12/27',
                          keyboardType: TextInputType.number,
                          maxLength: 5,
                          validator: (v) {
                            if (v == null || v.isEmpty) return 'Obligatorio';
                            if (!RegExp(r'^\d{2}/\d{2}$').hasMatch(v)) return 'Formato MM/AA';
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _label('CVV'),
                        const SizedBox(height: 10),
                        NeonInput(
                          controller: _cvvCtrl,
                          label: 'CVV',
                          hint: '•••',
                          keyboardType: TextInputType.number,
                          obscureText: true,
                          maxLength: 3,
                          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                          validator: (v) {
                            if (v == null || v.isEmpty) return 'Obligatorio';
                            if (v.length < 3) return '3 dígitos';
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),
              Row(
                children: [
                  const Icon(Icons.lock_outline, color: NeonColors.textMuted, size: 13),
                  const SizedBox(width: 6),
                  Text(
                    'Solo se guardan los últimos 4 dígitos',
                    style: TextStyle(color: NeonColors.textMuted, fontSize: 11),
                  ),
                ],
              ),

              const SizedBox(height: 36),
              SizedBox(
                width: double.infinity,
                child: NeonButton(
                  label: 'PAGAR AHORA',
                  onPressed: _pagar,
                  loading: _loading,
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _label(String text) => Text(
        text,
        style: const TextStyle(
          color: NeonColors.textMuted,
          fontSize: 10,
          letterSpacing: 2.5,
        ),
      );
}