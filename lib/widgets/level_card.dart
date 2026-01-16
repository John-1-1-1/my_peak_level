import 'package:flutter/material.dart';
import '../models/level_model.dart';

class LevelCard extends StatelessWidget {
  final Level level;
  final int currentSteps;
  final bool isPremium; // Добавляем проверку премиума

  const LevelCard({
    super.key,
    required this.level,
    required this.currentSteps,
    required this.isPremium,
  });

  @override
  Widget build(BuildContext context) {
    double calculatedProgress = currentSteps / level.stepGoal;
    if (calculatedProgress > 1.0) calculatedProgress = 1.0;

    // Проверяем, является ли уровень "элитным" (например, после 2-го)
    final bool isEliteLevel = level.stepGoal >= 12000;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        // Если это элитный уровень и есть премиум — добавляем легкое золотистое свечение
        boxShadow: (isEliteLevel && isPremium)
            ? [
          BoxShadow(
            color: Colors.amber.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 1,
          )
        ]
            : [],
      ),
      child: Card(
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          // Золотая рамка для премиум-уровней
          side: BorderSide(
            color: (isEliteLevel && isPremium)
                ? Colors.amber.withOpacity(0.5)
                : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Text(
                          level.title,
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(width: 8),
                        // ДОБАВЛЯЕМ ЗВЕЗДОЧКИ для премиум-уровней
                        if (isEliteLevel)
                          Row(
                            children: const [
                              Icon(Icons.star, size: 16, color: Colors.amber),
                            ],
                          ),
                      ],
                    ),
                  ),
                  // Иконка замка, если не куплено
                  if (level.isLocked && !isPremium)
                    const Icon(Icons.lock_person, size: 22, color: Colors.amber),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                level.description,
                style: const TextStyle(color: Colors.white60, fontSize: 13),
              ),
              const SizedBox(height: 20),

              // Прогресс-бар
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: calculatedProgress,
                      minHeight: 10,
                      backgroundColor: Colors.white10,
                      // Золотой прогресс для элитных уровней
                      color: isEliteLevel ? Colors.amber : Colors.deepPurpleAccent,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${currentSteps > level.stepGoal ? level.stepGoal : currentSteps} / ${level.stepGoal}',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: isEliteLevel ? Colors.amber : Colors.white54,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}