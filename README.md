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

La galería (`/galeria`) muestra los átomos y las moléculas del sistema de
diseño. Todos los colores salen del tema: no hay ningún `Colors.algo`
escrito a mano. Desde la Tarea 3 también incluye los organismos nuevos.

Componentes incluidos:

- **Átomos:** `StatusBadge` (con `StatusBadge.stock` y `StatusBadge.movimiento`),
  `AppButton` (filled, tonal, outlined y text, con icono opcional y estado
  deshabilitado) y `AppTextField`.
- **Moléculas:** `SearchField`, `FilterChipsRow<T>` y `showAppSnackBar`.
- **Organismos (Tarea 3):** `ProductoCard`, `MovimientoCard`, `EstadoView`,
  `showConfirmDialog` y `SkeletonCard`.

Galería en modo claro:

![Galería de componentes en modo claro](docs/galeria-clara.png)

Galería en modo oscuro:

![Galería de componentes en modo oscuro](docs/galeria-oscura.png)

## Mis pantallas

1. **Iniciar sesión:** correo y contraseña con validación; entra a Productos.
2. **Registro de usuario:** nombre, correo y contraseña; el rol es BODEGUERO.
3. **Productos:** lista con búsqueda, filtro por estado de stock y botón "Agregar".
4. **Detalle de producto:** datos del producto, sus movimientos y acciones para
   editar o eliminar.
5. **Formulario de producto:** crear o editar código, nombre, descripción, precio,
   stock mínimo y categoría. El stock solo cambia con movimientos.
6. **Categorías:** nombre, descripción y cantidad de productos de cada una.
7. **Movimientos:** entradas y salidas separadas con un `SegmentedButton`.
8. **Perfil:** usuario y rol, acceso a la galería y cierre de sesión.
9. **Galería de diseño:** catálogo de átomos, moléculas y organismos.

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

## Pantallas y rutas (Tarea 3)

La app ya es un prototipo navegable con `go_router` y datos falsos. Las
pestañas (Productos, Categorías, Movimientos y Perfil) viven dentro del
`AppShell`; el detalle y el formulario se abren a pantalla completa.

| Ruta | Pantalla | Descripción |
|---|---|---|
| `/login` | `LoginPage` | Correo y contraseña con validación. Al entrar va a `/productos`. |
| `/registro` | `RegistroPage` | Crear cuenta (nombre, correo y contraseña). |
| `/galeria` | `GaleriaPage` | Catálogo de átomos, moléculas y organismos. |
| `/productos` | `ProductosPage` | Lista con búsqueda, filtro por estado de stock y botón "Agregar". |
| `/productos/nuevo` | `ProductoFormPage` | Formulario para crear un producto. |
| `/productos/:id` | `ProductoDetallePage` | Datos del producto y sus movimientos. |
| `/productos/:id/editar` | `ProductoFormPage` | El mismo formulario, con los datos cargados. |
| `/categorias` | `CategoriasPage` | Categorías con la cantidad de productos de cada una. |
| `/movimientos` | `MovimientosPage` | Entradas y salidas separadas con un `SegmentedButton`. |
| `/perfil` | `PerfilPage` | Datos del usuario, acceso a la galería y cierre de sesión. |

### Alineación con Figma

Las pantallas, los colores, los espacios y las tarjetas siguen el archivo de
Figma. Algunos elementos se ajustan al alcance de la Tarea 3: el filtro visible
es por `EstadoStock` (el de categorías está en el botón de filtros), Movimientos
usa `SegmentedButton`, la tarjeta de producto agrega el chevron y Categorías
muestra cuántos productos tiene cada una.

## Capturas del prototipo

Login:

![Login](docs/login.png)

Lista de productos:

![Lista de productos](docs/productos.png)

Detalle de producto:

![Detalle de producto](docs/detalle-producto.png)

Movimientos:

![Movimientos](docs/movimientos.png)

## Preguntas de la clase 3

1. **¿Cuál es la diferencia entre un organismo y una página? Da un ejemplo de tu app.**
   El organismo es una sección de interfaz que recibe sus datos por parámetros y
   no navega ni busca nada; por ejemplo `ProductoCard`. La página une plantilla,
   organismos y datos, y sí conoce su ruta; por ejemplo `ProductosPage`.

2. **¿Cuál es la diferencia entre context.go y context.push? ¿Cuándo usarías cada uno?**
   `go` reemplaza la pantalla actual (login → productos, sin flecha atrás). `push`
   apila una pantalla encima y permite volver; lo uso para abrir el detalle o el
   formulario desde la lista.

3. **¿Por qué la ruta /productos/nuevo debe ir antes que /productos/:id?**
   Porque `:id` capturaría "nuevo" como si fuera un identificador y mostraría el
   "Producto no encontrado" en lugar del formulario. Primero va la ruta fija.

4. **¿Para qué sirve dispose() en un TextEditingController?**
   Libera el controlador y sus recursos cuando la pantalla se destruye. Si no se
   llama, queda memoria ocupada y el controlador sigue escuchando cambios.

5. **¿Qué hace un validator y qué devuelve?**
   Revisa el valor de un campo y devuelve un mensaje de error si no es válido, o
   `null` si está bien. `Form.validate()` ejecuta el de todos los campos.

6. **¿Qué problema tiene que el filtro de productos viva dentro de la pantalla con setState?**
   Que solo existe en `ProductosPage`: el detalle y el formulario no pueden leerlo
   y se pierde al navegar. En la clase 4 ese estado compartido pasa a un Provider.

## Arquitectura con Provider (Tarea 4)

La app ya no guarda los datos en las pantallas: cada lista tiene su provider y
su repositorio. Las páginas solo dibujan y llaman métodos.

```text
Página (context.watch / context.read)
   ↓
Provider (ProductosProvider, CategoriasProvider, MovimientosProvider)
   ↓ depende del contrato, no del Mock
Repositorio abstracto (ProductosRepository)
   ↑ implementa
MockProductosRepository → simularRed() → datos falsos
```

`AppProviders` registra `DemoSettings`, los tres repositorios por su contrato y
los tres providers con carga perezosa. `CargaNotifier<T>` resuelve el ciclo
cargando → datos / error y evita notificar después de `dispose()`.

Estados de carga, error y datos:

Skeletons mientras responde el repositorio falso:

![Skeletons de carga](docs/carga-skeletons.png)

Error con el botón "Reintentar":

![Error con Reintentar](docs/error-reintentar.png)

Lista cargada:

![Lista de productos cargada](docs/productos.png)

Para probarlo a mano: **Perfil → "Simular error de red"**, abre Categorías (o
reintenta Productos) y verás el error; apaga el interruptor y pulsa
**Reintentar**.

## Preguntas de la clase 4

1. **¿Por qué setState no alcanza cuando varias pantallas comparten datos?**
   Porque el estado vive dentro de un solo `State`: otra pantalla no puede leerlo
   y se pierde al navegar. Provider lo mantiene por encima del router.

2. **¿Qué diferencia hay entre context.watch, context.read y context.select? Un ejemplo de tu app de cada uno.**
   `watch` reconstruye al cambiar el provider (lo uso en `ProductosPage`); `read`
   solo lee una vez (en `ProductoFormPage.initState`); `select` escucha un campo,
   por ejemplo solo `filtroEstado`.

3. **¿Qué hace notifyListeners()?**
   Avisa a todos los widgets suscritos con `watch` que el estado cambió y los
   vuelve a construir con los datos nuevos.

4. **¿Qué ventaja tiene que el provider reciba el CONTRATO (ProductosRepository) y no la clase Mock?**
   Cumple la D de SOLID: el provider depende de una abstracción. Puedo cambiar
   el Mock por el repositorio con Dio sin tocar providers ni pantallas, y las
   pruebas usan su propio repositorio falso.

5. **¿Por qué el filtrado de productos está en el provider y no en la página?**
   Porque así cualquier pantalla ve el mismo resultado, el filtro sobrevive a la
   navegación y se puede probar sin construir widgets.

6. **¿Qué es un provider "perezoso" (lazy) y qué efecto tiene en cuándo empieza a cargar una lista?**
   Es un provider que no se crea hasta que alguien lo lee. Por eso cada lista
   empieza a cargar al abrir su pestaña y no todo al iniciar la app.

7. **¿Qué pasaría si CargaNotifier llamara a notifyListeners() después de dispose()?**
   Flutter lanzaría el error "A ChangeNotifier was used after being disposed".
   Por eso `CargaNotifier` guarda `_disposed` y no avisa después de destruirse.

## Estructura del proyecto

Sigue los niveles de Atomic Design vistos en clase:

```text
lib/
  main.dart                          # solo llama a runApp
  app.dart                           # AppProviders + MaterialApp.router
  core/errors/app_exception.dart     # AppException con mensaje legible
  core/router/app_router.dart        # rutas y AppShell
  core/theme/spacing.dart            # Spacing y Radii
  core/theme/app_theme.dart          # AppTheme claro y oscuro
  core/utils/formatters.dart         # formatFecha y formatMoneda
  data/models/enums.dart             # EstadoStock y TipoMovimiento (api + label)
  data/models/categoria.dart         # id, nombre, descripción
  data/models/producto.dart          # datos + getter estadoStock
  data/models/movimiento.dart        # producto, tipo, cantidad, fecha
  data/mock/mock_data.dart           # 4 categorías, 8 productos, 5 movimientos
  data/mock/demo_settings.dart       # interruptor "simular error"
  data/repositories/simulated_network.dart # latencia y fallo simulados
  data/repositories/productos_repository.dart    # contrato + Mock
  data/repositories/categorias_repository.dart   # contrato + Mock
  data/repositories/movimientos_repository.dart  # contrato + Mock
  state/carga_notifier.dart          # EstadoCarga y CargaNotifier<T>
  state/productos_provider.dart      # buscar, filtrarPorEstado, filtrados, porId
  state/categorias_provider.dart
  state/movimientos_provider.dart    # filtro Entradas / Salidas y delProducto
  state/app_providers.dart           # MultiProvider de toda la app
  ui/atoms/status_badge.dart         # StatusBadge.stock / .movimiento
  ui/atoms/app_button.dart           # 4 estilos + icono + deshabilitado
  ui/atoms/app_text_field.dart       # campo de texto del tema
  ui/molecules/search_field.dart     # barra de búsqueda (SearchBar)
  ui/molecules/filter_chips_row.dart # FilterChipsRow<T>
  ui/molecules/app_snack_bar.dart    # showAppSnackBar
  ui/organisms/producto_card.dart    # tarjeta de producto
  ui/organisms/movimiento_card.dart  # tarjeta de movimiento
  ui/organisms/estado_view.dart      # EstadoView.vacio / .error
  ui/organisms/carga_view.dart       # skeleton / error / datos
  ui/organisms/confirm_dialog.dart   # showConfirmDialog
  ui/organisms/skeleton_card.dart    # marcador de posición
  ui/templates/lista_template.dart   # AppBar + top + body + FAB
  ui/templates/app_shell.dart        # NavigationBar de 4 destinos
  ui/pages/login_page.dart
  ui/pages/registro_page.dart
  ui/pages/productos_page.dart
  ui/pages/producto_detalle_page.dart
  ui/pages/producto_form_page.dart
  ui/pages/categorias_page.dart
  ui/pages/movimientos_page.dart
  ui/pages/perfil_page.dart
  ui/pages/galeria_page.dart         # galería de componentes
docs/
  captura-producto.png               # captura de la Parte C de la Tarea 1
  galeria-clara.png                  # galería en modo claro
  galeria-oscura.png                 # galería en modo oscuro
  login.png                          # captura del login
  productos.png                      # captura de la lista cargada
  detalle-producto.png               # captura del detalle
  movimientos.png                    # captura de movimientos
  carga-skeletons.png                # skeletons de la Tarea 4
  error-reintentar.png               # error con el botón Reintentar
```

## Entrega

- **Tarea 1:** rama `tarea-01-tema` (tema Material 3 y pantalla de inicio).
- **Tarea 2:** rama `tarea-02-atomos` (átomos, moléculas y galería).
- **Tarea 3:** rama `tarea-03-prototipo` (organismos, plantillas, páginas,
  `go_router` y datos falsos). Se abre el Pull Request desde GitHub para la
  revisión del profesor, sin hacer merge hasta que lo apruebe.
- **Tarea 4:** rama `tarea-04-provider` (Provider, repositorios falsos,
  `CargaView` y pruebas del provider), apilada sobre `tarea-03-prototipo`.

Ninguna tarea se trabaja directamente sobre `main`.
