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
  late int? _categoriaId = _producto?.categoria.id;

  Producto? get _producto => productoPorId(widget.id);

  @override
  void dispose() {
    _codigo.dispose();
    _nombre.dispose();
    super.dispose();
  }

  String? _requerido(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Este campo es obligatorio' : null;

  void _guardar() {
    if (!_formKey.currentState!.validate()) return;
    showAppSnackBar(context, 'Producto guardado (demo)');
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final editando = widget.id != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(editando ? 'Editar producto' : 'Nuevo producto'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(Spacing.lg),
          children: [
            Column(
              spacing: Spacing.lg,
              children: [
                AppTextField(
                  label: 'Código',
                  controller: _codigo,
                  validator: _requerido,
                  textInputAction: TextInputAction.next,
                ),
                AppTextField(
                  label: 'Nombre del producto',
                  controller: _nombre,
                  validator: _requerido,
                  textInputAction: TextInputAction.next,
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
                SizedBox(
                  width: double.infinity,
                  child: AppButton(label: 'Guardar', onPressed: _guardar),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
