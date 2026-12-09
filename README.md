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

## Galería de componentes (Tarea 2)

La pantalla de inicio es una galería con los átomos y las moléculas del sistema
de diseño. Todos los colores salen del tema: no hay ningún `Colors.algo`
escrito a mano.

Componentes incluidos:

- **Átomos:** `StatusBadge` (con `StatusBadge.stock` y `StatusBadge.movimiento`),
  `AppButton` (filled, tonal, outlined y text, con icono opcional y estado
  deshabilitado) y `AppTextField`.
- **Moléculas:** `SearchField`, `FilterChipsRow<T>` y `showAppSnackBar`.

Galería en modo claro:

![Galería de componentes en modo claro](docs/galeria-clara.png)

Galería en modo oscuro:

![Galería de componentes en modo oscuro](docs/galeria-oscura.png)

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

## Preguntas de la clase 2

1. **¿Qué es Atomic Design? Menciona los 5 niveles y un ejemplo de tu app para cada uno.**
   Es construir la interfaz de lo más pequeño a lo más grande. En mi app:
   átomo = `StatusBadge`; molécula = `SearchField`; organismo = la futura tarjeta
   o lista de productos; plantilla = la estructura con AppBar y cuerpo; página =
   la pantalla de Productos con datos reales.

2. **¿Por qué el color de un botón lo decide el tema y no cada pantalla?**
   Porque así hay una sola fuente de verdad: todos los botones se ven iguales.
   Si cambia la semilla o se activa el modo oscuro, el color se actualiza solo y
   no hay que tocar cada pantalla.

3. **¿Qué ventaja tiene que `StatusBadge.stock` reciba un `EstadoStock` y no un texto suelto?**
   El tipo impide valores inválidos o mal escritos y el analizador avisa si falta
   un estado en el `switch`. Además, la etiqueta y el tono se definen en un solo
   lugar y no se repiten por la app.

4. **¿Qué significa que un widget tenga "una sola responsabilidad"? Da un ejemplo de tu app.**
   Que hace una sola cosa y tiene una sola razón para cambiar. `StatusBadge` solo
   dibuja una etiqueta con el tono que recibe; no sabe de la API, de listas ni de
   pantallas.

5. **En `FilterChipsRow<T>`, ¿qué significa el `<T>`?**
   Es un parámetro de tipo genérico: el widget funciona con cualquier tipo de
   clave (`EstadoStock?`, `String`, otro enum). Quien lo usa decide el tipo, por
   ejemplo `FilterChipsRow<EstadoStock?>` para poder incluir `null` = "Todos".

6. **¿Qué pasa si agregas un valor nuevo al enum `BadgeTono` y no lo pones en el `switch`? ¿Por qué eso es bueno?**
   El analizador marca un error porque el `switch` deja de cubrir todos los
   valores. Es bueno porque obliga a decidir los colores del tono nuevo y evita
   que un caso quede sin manejar en silencio (principio abierto/cerrado).

## Estructura del proyecto

Sigue los niveles de Atomic Design vistos en clase:

```text
lib/
  main.dart                          # solo llama a runApp
  app.dart                           # MaterialApp con tema claro y oscuro
  core/theme/spacing.dart            # Spacing y Radii
  core/theme/app_theme.dart          # AppTheme claro y oscuro
  data/models/enums.dart             # EstadoStock y TipoMovimiento (api + label)
  ui/atoms/status_badge.dart         # StatusBadge.stock / .movimiento
  ui/atoms/app_button.dart           # 4 estilos + icono + deshabilitado
  ui/atoms/app_text_field.dart       # campo de texto del tema
  ui/molecules/search_field.dart     # barra de búsqueda (SearchBar)
  ui/molecules/filter_chips_row.dart # FilterChipsRow<T>
  ui/molecules/app_snack_bar.dart    # showAppSnackBar
  ui/pages/galeria_page.dart         # galería de componentes (pantalla de inicio)
docs/
  captura-producto.png               # captura de la Parte C de la Tarea 1
  galeria-clara.png                  # galería en modo claro
  galeria-oscura.png                 # galería en modo oscuro
```

## Entrega

- **Tarea 1:** rama `tarea-01-tema` (tema Material 3 y pantalla de inicio).
- **Tarea 2:** rama `tarea-02-atomos` (átomos, moléculas y galería). Se abre el
  Pull Request desde GitHub para la revisión del profesor, sin hacer merge
  hasta que lo apruebe.

Ninguna tarea se trabaja directamente sobre `main`.
