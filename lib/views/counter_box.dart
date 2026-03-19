import 'package:flutter/material.dart';

import '../core/functions/get_sibha_title.dart';

class CounterBox extends StatelessWidget {
  const CounterBox({super.key, required this.updatedIndex, required this.counter});
  final int updatedIndex;
  final ValueNotifier<int> counter;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(24),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white54, width: 2.0),
      ),
      child: Column(
        children: [
          Text(
            getSibhaTitle(updatedIndex),
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          /// Counter
          ValueListenableBuilder(
            valueListenable: counter,
            builder: (context, updatedCounter, _) => Text(
              updatedCounter.toString(),
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.blue.shade700,
                fontWeight: FontWeight.bold,
                fontSize: 25,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
