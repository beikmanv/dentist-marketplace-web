import 'package:dental_marketplace_mvp/core/i18n.dart';
import 'package:dental_marketplace_mvp/utils/show_snack_bar.dart';
import 'package:flutter/material.dart';

class FilesTab extends StatelessWidget {
  const FilesTab({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(t('detail.tabs.files'), style: const TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        Card(
          child: ListTile(
            leading: const Icon(Icons.upload_file),
            title: const Text('Dosya yükleme (Upload) — Demo'),
            subtitle: const Text('Full: STL/PLY/DICOM upload, preview, versioning'),
            trailing: FilledButton.tonal(
              onPressed: () => showSnackBar(context, 'Upload disabled (demo)'),
              child: const Text('Upload'),
            ),
          ),
        ),
      ],
    );
  }
}