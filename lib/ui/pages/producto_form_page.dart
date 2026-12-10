import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/spacing.dart';
import '../../data/mock/mock_data.dart';
import '../../data/models/producto.dart';
import '../atoms/app_button.dart';
import '../atoms/app_text_field.dart';
import '../molecules/app_snack_bar.dart';

/// Crear (id == null) o editar un producto. En el prototipo solo valida
/// y muestra el mensaje; guardar de verdad llega con la API.
class ProductoFormPage extends StatefulWidget {
  const ProductoFormPage({super.key, this.id});

  final int? id;

  @override
  State<ProductoFormPage> createState() => _ProductoFormPageState();
}

class _ProductoFormPageState extends State<ProductoFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final _codigo = TextEditingController(text: _producto?.codigo);
  late final _nombre = TextEditingController(text: _producto?.nombre);
  late final _descripcion = TextEditingController(text: _producto?.descripcion);
  late final _precio = TextEditingController(
    text: _producto?.precio.toStringAsFixed(2),
  );
  late final _stockMinimo = TextEditingController(
    text: _producto?.stockMinimo.toString(),
  );
  late int? _categoriaId = _producto?.categoria.id;

  Producto? get _producto => productoPorId(widget.id);

  @override
  void dispose() {
    _codigo.dispose();
    _nombre.dispose();
    _descripcion.dispose();
    _precio.dispose();
    _stockMinimo.dispose();
    super.dispose();
  }

  String? _requerido(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Este campo es obligatorio' : null;

  String? _numeroOpcional(String? v) {
    if (v == null || v.trim().isEmpty) return null;
    return double.tryParse(v.replaceAll(',', '.')) == null
        ? 'Ingresa un número válido'
        : null;
  }

  void _guardar() {
    if (!_formKey.currentState!.validate()) return;
    showAppSnackBar(context, 'Producto guardado', actionLabel: 'Deshacer');
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final editando = widget.id != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(editando ? 'Editar producto' : 'Nuevo producto'),
        scrolledUnderElevation: 0,
        toolbarHeight: 64,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(Spacing.lg),
          children: [
            Column(
              spacing: Spacing.md,
              children: [
                AppTextField(
                  label: 'Código',
                  controller: _codigo,
                  validator: _requerido,
                  textInputAction: TextInputAction.next,
                ),
                AppTextField(
                  label: 'Nombre',
                  controller: _nombre,
                  validator: _requerido,
                  textInputAction: TextInputAction.next,
                ),
                AppTextField(
                  label: 'Descripción',
                  controller: _descripcion,
                  textInputAction: TextInputAction.next,
                ),
                AppTextField(
                  label: 'Precio',
                  controller: _precio,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  textInputAction: TextInputAction.next,
                  validator: _numeroOpcional,
                ),
                AppTextField(
                  label: 'Stock mínimo',
                  controller: _stockMinimo,
                  helper: 'El stock cambia solo con movimientos.',
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  validator: _numeroOpcional,
                ),
                DropdownButtonFormField<int>(
                  initialValue: _categoriaId,
                  decoration: const InputDecoration(labelText: 'Categoría'),
                  items: [
                    for (final c in categoriasMock)
                      DropdownMenuItem(value: c.id, child: Text(c.nombre)),
                  ],
                  validator: (v) =>
                      v == null ? 'Selecciona una categoría' : null,
                  onChanged: (v) => setState(() => _categoriaId = v),
                ),
                const SizedBox(height: Spacing.sm),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  spacing: Spacing.sm,
                  children: [
                    AppButton(
                      label: 'Cancelar',
                      style: AppButtonStyle.outlined,
                      onPressed: () => context.canPop()
                          ? context.pop()
                          : context.go('/productos'),
                    ),
                    AppButton(label: 'Guardar', onPressed: _guardar),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
