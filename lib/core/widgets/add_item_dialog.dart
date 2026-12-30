import 'package:flutter/material.dart';

class AddItemField {
  final String key;
  final String label;
  final String? hint;
  final bool required;
  final int maxLines;
  final TextInputType keyboardType;

  const AddItemField({
    required this.key,
    required this.label,
    this.hint,
    this.required = false,
    this.maxLines = 1,
    this.keyboardType = TextInputType.text,
  });
}

class AddItemDialog extends StatefulWidget {
  final String title;
  final List<AddItemField> fields;
  final String submitText;
  final Map<String, String>? initialValues;

  const AddItemDialog({
    super.key,
    required this.title,
    required this.fields,
    this.submitText = 'Save',
    this.initialValues,
  });

  @override
  State<AddItemDialog> createState() => _AddItemDialogState();
}

class _AddItemDialogState extends State<AddItemDialog> {
  final _formKey = GlobalKey<FormState>();

  final Map<String, TextEditingController> _controllers = {};

  @override
  void initState() {
    super.initState();

    for (final field in widget.fields) {
      _controllers[field.key] = TextEditingController(
        text: widget.initialValues?[field.key] ?? '',
      );
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final result = <String, String>{};

    for (final entry in _controllers.entries) {
      result[entry.key] = entry.value.text.trim();
    }

    Navigator.pop(context, result);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: widget.fields.map((field) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: TextFormField(
                  controller: _controllers[field.key],
                  maxLines: field.maxLines,
                  keyboardType: field.keyboardType,
                  decoration: InputDecoration(
                    labelText: field.label,
                    hintText: field.hint,
                    border: const OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (field.required &&
                        (value == null || value.trim().isEmpty)) {
                      return '${field.label} is required';
                    }
                    return null;
                  },
                ),
              );
            }).toList(),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(onPressed: _submit, child: Text(widget.submitText)),
      ],
    );
  }
}
