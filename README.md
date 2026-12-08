# Inventarios

App móvil de inventarios de bodega construida con Flutter y Material 3.
Permite iniciar sesión, administrar productos y categorías, y registrar entradas y salidas de stock.

## Cómo ejecutarla

```bash
flutter pub get
flutter run -d chrome
```

Para correr las verificaciones:

```bash
flutter analyze
flutter test
```

## Tema y color

El tema usa Material 3 con el color semilla del diseño de Figma:

- **Semilla:** `#00695C` (verde azulado)

`ColorScheme.fromSeed` genera la paleta completa. Algunos colores resultantes:

- `primary`: `#006B5E`
- `primaryContainer`: `#9FF2E1`
- `surface`: `#F4FBF8`

La app define tema **claro y oscuro** y sigue la preferencia del sistema
(`ThemeMode.system`).

## Mis pantallas

1. **Iniciar sesión:** correo, contraseña y accesos de prueba (ADMIN / BODEGUERO).
2. **Registro de usuario:** nombre, correo y contraseña para crear una cuenta.
3. **Productos:** lista paginada con nombre, SKU, categoría, stock, precio y estado
   (Disponible, Stock bajo o Agotado); incluye búsqueda y filtros por categoría.
4. **Detalle de producto:** SKU, categoría, stock actual, stock mínimo, precio y
   estado; acciones para editar, eliminar o registrar un movimiento.
5. **Formulario de producto:** crear o editar nombre, SKU, categoría, precio y
   stock mínimo. El stock solo cambia mediante movimientos.
6. **Categorías:** listado con nombre, descripción y cantidad de productos.
7. **Formulario de categoría:** crear o editar el nombre y la descripción.
8. **Movimientos:** historial paginado y filtrable de entradas y salidas con
   producto, motivo, fecha y cantidad.
9. **Registrar movimiento:** elegir producto, tipo (entrada o salida), cantidad y
   motivo; pide confirmación y valida que haya stock suficiente.
10. **Perfil:** usuario y rol, resumen de productos/categorías/movimientos,
    cambio de tema y cierre de sesión.

## Captura del ejercicio (Parte C)

Tarjeta de producto armada solo con `Row`, `Column`, `Text`, `Icon` y `TextStyle`:

![Tarjeta de producto del ejercicio](docs/captura-producto.png)

## Preguntas de la clase 1

1. **¿Qué es un widget? ¿Qué diferencia hay entre un Row y un Column?**
   Un widget es la pieza básica con la que se construye la interfaz en Flutter.
   `Row` acomoda a sus hijos en horizontal y `Column` los acomoda en vertical.

2. **¿Qué hace MainAxisAlignment y qué hace CrossAxisAlignment?**
   `MainAxisAlignment` distribuye los hijos a lo largo del eje principal (horizontal
   en `Row`, vertical en `Column`). `CrossAxisAlignment` los alinea en el eje
   perpendicular.

3. **¿Qué diferencia hay entre StatelessWidget y StatefulWidget?**
   Un `StatelessWidget` no cambia después de construirse. Un `StatefulWidget` tiene
   un `State` que puede cambiar con `setState` y volver a construir la interfaz.

4. **¿Para qué sirve ColorScheme.fromSeed y qué ventaja tiene frente a escribir los colores a mano?**
   Genera una paleta Material 3 completa y coherente a partir de un solo color
   semilla, incluyendo variantes para modo claro y oscuro. Así se evitan colores
   sueltos y se mantiene el contraste accesible.

5. **¿Qué significa que Flutter sea "declarativo"?**
   Significa que describes cómo debe verse la interfaz para un estado determinado.
   Cuando el estado cambia, Flutter vuelve a construir la vista; no se modifican
   los widgets manualmente paso a paso.

6. **¿Qué hace la palabra const delante de un widget?**
   Le dice al compilador que el widget es constante y se puede crear en tiempo de
   compilación. Eso evita reconstruirlo y ahorra trabajo en cada render.

## Estructura del proyecto

La estructura sigue el código de ejemplo de la semana 1: `App`, `InicioPage`,
`AppTheme`, `Spacing` y `Radii`.

```text
lib/
  main.dart                  # solo llama a runApp
  app.dart                   # MaterialApp con tema claro y oscuro
  core/theme/spacing.dart    # Spacing y Radii
  core/theme/app_theme.dart  # AppTheme claro y oscuro
  ui/pages/inicio_page.dart  # pantalla de inicio
docs/
  captura-producto.png       # captura de la Parte C
```

## Entrega

El trabajo de esta tarea está en la rama `tarea-01-tema` (nunca en `main`).
El Pull Request se abre desde GitHub para la revisión del profesor.
