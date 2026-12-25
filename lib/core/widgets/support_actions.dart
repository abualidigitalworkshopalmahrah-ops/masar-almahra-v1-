import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../config/app_config.dart';

class SupportActions extends StatelessWidget {
  const SupportActions({super.key});

  Future<void> _launch(Uri uri) async {
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        OutlinedButton.icon(
          onPressed: () => _launch(Uri.parse('tel:${AppConfig.supportPhone}')),
          icon: const Icon(Icons.phone),
          label: const Text('اتصال'),
        ),
        const SizedBox(width: 12),
        OutlinedButton.icon(
          onPressed: () => _launch(
            Uri.parse(
              'https://wa.me/${AppConfig.whatsappPhone.replaceAll('+', '')}',
            ),
          ),
          icon: const Icon(Icons.chat),
          label: const Text('واتساب'),
        ),
      ],
    );
  }
}
