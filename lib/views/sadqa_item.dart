import 'package:flutter/material.dart';

class SadqaItem extends StatelessWidget {
  const SadqaItem({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      padding: .all(12),
      alignment: .center,
      decoration: BoxDecoration(
        borderRadius: .circular(20),
        border: Border.all(color: Colors.white54, width: 2.0),
      ),
      duration: Duration(milliseconds: 500),
      child: Column(
        spacing: 12,
        children: [
          Text(
            'مرحبا بك في تطبيق المسبحة الإلكترونية',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: .bold),
          ),
          Text(
            'صدقة جارية على روح: الشيخ صادق علي العايق',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: .bold,
              fontSize: 14,
              color: Colors.pink.shade200,
            ),
          ),
          Text(
            'فقط اضغط على الذكر لبدء استخدام التطبيق',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: .bold,
              fontSize: 14,
              color: Colors.yellowAccent.shade700,
            ),
          ),
        ],
      ),
    );
  }
}
