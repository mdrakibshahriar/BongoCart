import 'package:flutter/material.dart';

enum ItemAction { edit, delete }

Future<ItemAction?> showItemActionDialog(
  BuildContext context, {
  required String itemName,
}) {
  return showDialog<ItemAction>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        title: Text(itemName),
        content: const Text('What would you like to do?'),
        actions: [
          TextButton.icon(
            onPressed: () {
              Navigator.pop(dialogContext, ItemAction.edit);
            },
            icon: const Icon(Icons.edit_outlined),
            label: const Text('Edit'),
          ),
          TextButton.icon(
            onPressed: () {
              Navigator.pop(dialogContext, ItemAction.delete);
            },
            icon: const Icon(Icons.delete_outline, color: Colors.red),
            label: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      );
    },
  );
}
