import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:profile_explorer/presentation/providers/riverpod.dart';

class CountryFilterDialog extends ConsumerWidget {
  final List<String> countries;
  final String? selectedCountry;

  const CountryFilterDialog({
    super.key,
    required this.countries,
    this.selectedCountry,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AlertDialog(
      title: const Text('Filter by City'),
      content: SizedBox(
        width: double.maxFinite,
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: countries.length + 1, // +1 for the "All" option
          itemBuilder: (context, index) {
            if (index == 0) {
              // The "All Cities" option
              return RadioListTile<String?>(
                title: const Text('All Cities'),
                value: null,
                groupValue: selectedCountry,
                onChanged: (value) {
                  ref.read(userNotifierProvider.notifier).filterByCountry(null);
                  Navigator.of(context).pop();
                },
              );
            }
            final country = countries[index - 1];
            return RadioListTile<String>(
              title: Text(country),
              value: country,
              groupValue: selectedCountry,
              onChanged: (value) {
                ref.read(userNotifierProvider.notifier).filterByCountry(value);
                Navigator.of(context).pop();
              },
            );
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Close'),
        ),
      ],
    );
  }
}
