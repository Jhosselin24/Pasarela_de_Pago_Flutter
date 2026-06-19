import 'dart:math';

/// Retorna 'APROBADO' o 'RECHAZADO' de forma aleatoria.
String simularPago() => Random().nextBool() ? 'APROBADO' : 'RECHAZADO';