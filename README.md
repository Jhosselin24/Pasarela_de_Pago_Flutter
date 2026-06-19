# 💳Simulador de Pagos Flutter

Aplicación móvil desarrollada en Flutter que simula un flujo de compra completo con registro de transacciones en la nube.
> Proyecto de taller académico. No procesa tarjetas reales ni realiza cobros.

---

## 📱 Pantallas

| # | Pantalla | Descripción |
|---|----------|-------------|
| 1 | **Productos** | Grid de productos disponibles con precio |
| 2 | **Resumen** | Detalle del producto, subtotal, IVA 12% y total |
| 3 | **Formulario de pago** | Ingreso de datos de tarjeta con validaciones |
| 4 | **Resultado** | Muestra si el pago fue APROBADO o RECHAZADO |

<img width="720" height="1610" alt="Screenshot_20260618_220116_com_example_flutter_application_7_MainActivity" src="https://github.com/user-attachments/assets/25ab0da1-1f45-4ec1-9519-df1937038ce2" />

<img width="720" height="1610" alt="Screenshot_20260618_220123_com_example_flutter_application_7_MainActivity" src="https://github.com/user-attachments/assets/e336370d-9d79-4104-94f2-633c526422d8" />

<img width="720" height="1610" alt="Screenshot_20260618_220228_com_example_flutter_application_7_MainActivity" src="https://github.com/user-attachments/assets/9c77f8f6-2acb-4a69-bae8-7e03cda0446a" />

<img width="720" height="1610" alt="Screenshot_20260618_215144_com_example_flutter_application_7_MainActivity" src="https://github.com/user-attachments/assets/e6f40dc8-8362-4ce4-b269-4ae4943f524c" />

<img width="720" height="1610" alt="Screenshot_20260618_215103_com_example_flutter_application_7_MainActivity" src="https://github.com/user-attachments/assets/3531536b-3f54-4caa-aac0-f4e656bd747a" />

---

## 🗂️ Estructura del proyecto

```
neon_pay/
├── pubspec.yaml
└── lib/
    ├── main.dart                        # Punto de entrada, inicialización
    ├── models/
    │   └── producto.dart                # Clase Producto y lista de productos
    ├── services/
    │   └── pago_service.dart            # Lógica de guardado en Supabase / Firebase
    ├── utils/
    │   ├── neon_theme.dart              # Paleta de colores y ThemeData global
    │   └── simulacion.dart             # Función simularPago()
    ├── widgets/
    │   ├── neon_box.dart               # Contenedor con borde y resplandor neon
    │   ├── glow_text.dart              # Texto con efecto de luz
    │   ├── neon_button.dart            # Botón animado con pulso de luz
    │   └── neon_input.dart             # Campo de texto con borde neon
    └── pages/
        ├── productos_page.dart         # Pantalla 1 — catálogo
        ├── resumen_page.dart           # Pantalla 2 — resumen del pedido
        ├── pago_page.dart              # Pantalla 3 — formulario de pago
        └── resultado_page.dart         # Pantalla 4 — resultado de la transacción
```

---

## ⚙️ Requisitos

- Flutter SDK `>=3.0.0`
- Dart SDK `>=3.0.0`
- Cuenta en **Supabase**

---

## ☁️ Conexión con backend

El proyecto viene listo para conectarse a **Supabase**

---

### Opción A — Supabase

#### 1. Crear la tabla en Supabase

En el **SQL Editor** de Supabase:

```sql
create table pagos_simulados (
  id        uuid primary key default gen_random_uuid(),
  producto  text not null,
  total     numeric not null,
  titular   text not null,
  ultimos4  text not null,
  estado    text not null,
  fecha     timestamptz default now()
);
```

#### 2. Agregar la dependencia en `pubspec.yaml`

```yaml
dependencies:
  supabase_flutter: ^2.5.0
```

Luego ejecuta:

```bash
flutter pub get
```

#### 3. Inicializar en `main.dart`

```dart
import 'package:supabase_flutter/supabase_flutter.dart';

await Supabase.initialize(
  url: 'TU_SUPABASE_URL',
  anonKey: 'TU_SUPABASE_ANON_KEY',
);
```


#### 4. Activar el guardado en `pago_service.dart`

```dart
import 'package:supabase_flutter/supabase_flutter.dart';

final supabase = Supabase.instance.client;
await supabase.from('pagos_simulados').insert({
  'producto': producto,
  'total': total,
  'titular': titular,
  'ultimos4': ultimos4,
  'estado': estado,
});
```
---

## ✅ Validaciones del formulario

Implementadas en `pago_page.dart`:

| Campo | Regla |
|-------|-------|
| Titular | Obligatorio |
| Número de tarjeta | Obligatorio, mínimo 16 dígitos, solo números |
| Fecha de expiración | Obligatorio, formato `MM/AA` |
| CVV | Obligatorio, exactamente 3 dígitos, oculto al escribir |

> **Seguridad:** nunca se guarda el número completo de tarjeta ni el CVV. Solo se almacenan los últimos 4 dígitos.

---

## 🎲 Simulación de pagos

La función en `lib/utils/simulacion.dart` decide el resultado de forma aleatoria:

```dart
String simularPago() => Random().nextBool() ? 'APROBADO' : 'RECHAZADO';
```

### Forzar un resultado para pruebas

**Siempre aprobado:**
```dart
String simularPago() => 'APROBADO';
```

**Siempre rechazado:**
```dart
String simularPago() => 'RECHAZADO';
```

> Recuerda volver a `Random().nextBool()` cuando termines de probar.

---

## 🔒 Datos que se guardan

| Campo | Descripción |
|-------|-------------|
| `producto` | Nombre del producto seleccionado |
| `total` | Monto total con IVA incluido |
| `titular` | Nombre ingresado en el formulario |
| `ultimos4` | Últimos 4 dígitos de la tarjeta |
| `estado` | `APROBADO` o `RECHAZADO` |
| `fecha` | Timestamp automático del servidor |

**No se guarda:** número completo de tarjeta, fecha de expiración, CVV.

---

## 📦 Dependencias

| Paquete | Versión | Uso |
|---------|---------|-----|
| `flutter` | SDK | Framework base |
| `supabase_flutter` *(opcional)* | `^2.5.0` | Backend con PostgreSQL |
| `firebase_core` *(opcional)* | `^3.1.0` | Inicialización de Firebase |
| `cloud_firestore` *(opcional)* | `^5.1.0` | Base de datos NoSQL |
