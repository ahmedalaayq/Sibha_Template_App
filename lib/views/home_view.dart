import 'package:flutter/material.dart';
import 'package:sibha/views/sadqa_item.dart';

import 'counter_box.dart';
import 'sibha_actions.dart';
import 'sibha_item.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final ValueNotifier<int> _counter = ValueNotifier(0);
  final ValueNotifier<int> _currentIndex = ValueNotifier(-1);

  @override
  Widget build(BuildContext context) {
    debugPrint('Build');
    return Scaffold(
      backgroundColor: const Color(0xFF0f1629),
      appBar: AppBar(
        backgroundColor: Colors.blue.shade800,
        title: const Text(
          'مسبحة الكترونية',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.dark_mode_outlined)),
        ],
        leading: IconButton(
          onPressed: () {
            _currentIndex.value = -1;
          },
          icon: Icon(Icons.restore_outlined),
        ),
      ),
      body: ValueListenableBuilder(
        valueListenable: _currentIndex,
        builder: (context, updatedIndex, _) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22.0),
          child: Column(
            children: [
              const SizedBox(height: 20),

              /// Title
              Center(
                child: Text(
                  'اختر الذكر',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 25,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              /// Azkar List
              ...List.generate(
                5,
                (int index) => InkWell(
                  onTap: () {
                    _currentIndex.value = index;
                    _counter.value = 0;
                  },
                  overlayColor: .all(Colors.transparent),
                  child: SibhaItem(updatedIndex: updatedIndex, index: index),
                ),
              ),

              const SizedBox(height: 20),

              _currentIndex.value < 0
                  ? SadqaItem()
                  :
                    // todo: Counter Box
                    CounterBox(updatedIndex: updatedIndex, counter: _counter),

              const SizedBox(height: 20),

              //! Buttons
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                switchInCurve: Curves.easeOut,
                switchOutCurve: Curves.easeIn,
                transitionBuilder: (child, animation) {
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 0.3),
                        end: Offset.zero,
                      ).animate(animation),
                      child: child,
                    ),
                  );
                },
                child: updatedIndex >= 0
                    ? SibhaActions(
                        key: const ValueKey('actions'),
                        counter: _counter,
                      )
                    : const SizedBox(key: ValueKey('empty')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
