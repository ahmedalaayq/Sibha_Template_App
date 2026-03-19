import 'package:flutter/material.dart';

import '../core/functions/get_sibha_title.dart';

class SibhaItem extends StatelessWidget {
  const SibhaItem({super.key, required this.updatedIndex, required this.index});
  final int updatedIndex;
  final int index;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(top: 16),
      alignment: Alignment.center,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: updatedIndex == index ? Colors.blue.shade400 : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: updatedIndex == index ? Colors.blue : Colors.grey,
          width: 1.5,
        ),
      ),
      child: Text(
        getSibhaTitle(index),
        style: TextStyle(
          color: updatedIndex == index ? Colors.white : Colors.black,
          fontSize: 23,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
