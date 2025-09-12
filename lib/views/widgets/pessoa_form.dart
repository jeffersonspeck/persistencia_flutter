import 'package:flutter/material.dart';
import '../../models/pessoa.dart';

class PessoaForm extends StatefulWidget {
  final Pessoa? pessoa;
  final bool isSaving;
  final Function(String, int) onSave;
  final VoidCallback onCancel;
  
  const PessoaForm({
    Key? key,
    this.pessoa,
    required this.isSaving,
    required this.onSave,
    required this.onCancel,
  }) : super(key: key);

  @override
  State<PessoaForm> createState() => _PessoaFormState();
}

class _PessoaFormState extends State<PessoaForm> {
  final _formKey = GlobalKey<FormState>();
  final _nomeCtrl = TextEditingController();
  final _idadeCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.pessoa != null) {
      _nomeCtrl.text = widget.pessoa!.nome;
      _idadeCtrl.text = widget.pessoa!.idade.toString();
    }
  }

  @override
  void dispose() {
    _nomeCtrl.dispose();
    _idadeCtrl.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      final nome = _nomeCtrl.text.trim();
      final idade = int.parse(_idadeCtrl.text.trim());
      widget.onSave(nome, idade);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.pessoa != null;

    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            controller: _nomeCtrl,
            decoration: const InputDecoration(
              labelText: 'Nome',
              border: OutlineInputBorder(),
            ),
            textInputAction: TextInputAction.next,
            validator: (v) {
              if (v == null || v.trim().isEmpty) {
                return 'Informe o nome';
              }
              if (v.trim().length < 2) {
                return 'Nome muito curto';
              }
              return null;
            },
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _idadeCtrl,
            decoration: const InputDecoration(
              labelText: 'Idade',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
            validator: (v) {
              if (v == null || v.trim().isEmpty) {
                return 'Informe a idade';
              }
              final n = int.tryParse(v.trim());
              if (n == null || n < 0 || n > 150) {
                return 'Idade inválida';
              }
              return null;
            },
            onFieldSubmitted: (_) {
              if (!widget.isSaving) _submitForm();
            },
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: widget.isSaving ? null : _submitForm,
                  icon: widget.isSaving ? const SizedBox(
                    width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2),
                  ) : Icon(isEditing ? Icons.save : Icons.add),
                  label: Text(isEditing ? 'Salvar alterações' : 'Adicionar'),
                ),
              ),
              const SizedBox(width: 12),
              if (isEditing)
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: widget.onCancel,
                    icon: const Icon(Icons.close),
                    label: const Text('Cancelar edição'),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}