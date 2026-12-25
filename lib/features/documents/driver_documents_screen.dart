import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'driver_documents_service.dart';

class DriverDocumentsScreen extends StatefulWidget {
  const DriverDocumentsScreen({super.key});

  @override
  State<DriverDocumentsScreen> createState() => _DriverDocumentsScreenState();
}

class _DriverDocumentsScreenState extends State<DriverDocumentsScreen> {
  final _service = DriverDocumentsService();
  final _picker = ImagePicker();
  bool _uploading = false;
  String? _statusMessage;

  Future<void> _pickAndUpload(String docType) async {
    final picked = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (picked == null) return;

    setState(() {
      _uploading = true;
      _statusMessage = null;
    });

    try {
      final bytes = await picked.readAsBytes();
      final ext = picked.name.split('.').last.toLowerCase();
      final fileName = '${docType}_${DateTime.now().millisecondsSinceEpoch}.$ext';

      await _service.uploadDocument(
        bytes: bytes,
        fileName: fileName,
        contentType: ext == 'png' ? 'image/png' : 'image/jpeg',
      );

      if (!mounted) return;
      setState(() => _statusMessage = 'تم رفع الوثيقة بنجاح.');
    } catch (_) {
      if (!mounted) return;
      setState(() => _statusMessage = 'تعذر رفع الوثيقة، تأكد من الحجم (الحد 5MB).');
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('وثائق السائق')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton.icon(
              onPressed: _uploading ? null : () => _pickAndUpload('id_card'),
              icon: const Icon(Icons.badge),
              label: const Text('رفع الهوية / الجواز'),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: _uploading ? null : () => _pickAndUpload('license'),
              icon: const Icon(Icons.directions_car),
              label: const Text('رفع رخصة القيادة'),
            ),
            if (_uploading) ...[
              const SizedBox(height: 20),
              const Center(child: CircularProgressIndicator()),
            ],
            if (_statusMessage != null) ...[
              const SizedBox(height: 16),
              Text(_statusMessage!, textAlign: TextAlign.center),
            ],
          ],
        ),
      ),
    );
  }
}
