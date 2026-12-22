import 'package:flutter/material.dart';
import 'package:arclauncher/l10n/app_localizations.dart';


class DhikrCard extends StatefulWidget {
  const DhikrCard({super.key});

  @override
  State<DhikrCard> createState() => _DhikrCardState();
}

class _DhikrCardState extends State<DhikrCard> {
  int _selected = 0;
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final labels = [l10n.dhikrSubhanallah, l10n.dhikrAlhamdulillah, l10n.dhikrAllahuakbar];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              const Icon(Icons.favorite_outline),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.dhikrTitle, style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        for (var i = 0; i < labels.length; i++)
                          ChoiceChip(
                            label: Text(labels[i]),
                            selected: _selected == i,
                            onSelected: (_) => setState(() { _selected = i; _count = 0; }),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              FilledButton.tonalIcon(
                autofocus: false,
                onPressed: () => setState(() => _count++),
                icon: const Icon(Icons.add),
                label: Text('$_count'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
