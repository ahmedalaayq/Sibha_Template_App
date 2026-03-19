import 'package:flutter/material.dart';

class SibhaActions extends StatelessWidget {
  const SibhaActions({super.key, required this.counter});

  final ValueNotifier<int> counter;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Flexible(
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(150, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              backgroundColor: Colors.blue.shade700,
            ),
            icon: const Icon(Icons.add, color: Colors.white, size: 22),
            onPressed: () {
              counter.value++;
            },
            label: Text(
              'تسبيح',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),
        ),
        const SizedBox(width: 24),
        Flexible(
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(150, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              backgroundColor: Colors.red.shade700,
            ),
            icon: const Icon(
              Icons.restart_alt_sharp,
              color: Colors.white,
              size: 22,
            ),
            onPressed: () {
              counter.value = 0;
            },
            label: Text(
              'تصفير',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
