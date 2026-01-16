import 'package:flutter/material.dart';

class StepBanner extends StatelessWidget {
  final String steps;

  const StepBanner({super.key, required this.steps});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.deepPurple, Colors.blueGrey.shade900],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'ШАГИ ЗА СЕГОДНЯ',
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
              Text(
                steps,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const Icon(Icons.directions_run, size: 40, color: Colors.white24),
        ],
      ),
    );
  }
}