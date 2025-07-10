import 'package:flutter/material.dart';

class GenderSelector extends StatelessWidget {
  final String? selectedGender;
  final void Function(String?) onChanged;
  final bool showError;

  const GenderSelector({
    super.key,
    required this.selectedGender,
    required this.onChanged,
    this.showError = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Genre'),
        Row(
          children: [
            Radio<String>(
              value: 'Homme',
              groupValue: selectedGender,
              onChanged: onChanged,
            ),
            const Text('Homme'),
            const SizedBox(width: 16),
            Radio<String>(
              value: 'Femme',
              groupValue: selectedGender,
              onChanged: onChanged,
            ),
            const Text('Femme'),
          ],
        ),
        if (showError)
          const Padding(
            padding: EdgeInsets.only(left: 8),
            child: Text(
              'Veuillez sélectionner un genre',
              style: TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),
      ],
    );
  }
}
