import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class PagoService {
  /// Guarda un pago simulado en el backend configurado.
  /// Solo almacena los últimos 4 dígitos de la tarjeta; nunca el número completo ni el CVV.
  static Future<void> guardarPago({
    required String producto,
    required double total,
    required String titular,
    required String tarjeta,
    required String estado,
  }) async {
    final ultimos4 = tarjeta.substring(tarjeta.length - 4);

  //SUPABASE
    final supabase = Supabase.instance.client;
    await supabase.from('pagos_simulados').insert({
    'producto': producto,
    'total': total,
    'titular': titular,
    'ultimos4': ultimos4,
    'estado': estado,
    });

    // ── Simulado (log de consola) ─────────────────────────
    debugPrint('💾 Pago guardado → $estado | $producto | \$$total | ****$ultimos4 | $titular');
    await Future.delayed(const Duration(milliseconds: 600));
  }
}