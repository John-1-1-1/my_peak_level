import 'package:flutter/material.dart';
import '../services/storage_service.dart';
import 'home_screen.dart'; // Обязательно импортируем

class PaywallScreen extends StatefulWidget {
  const PaywallScreen({super.key});

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen> {
  int _selectedPlan = 1;

  // Метод для перехода на главный экран (общий для всех кнопок)
  void _navigateToHome() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => HomeScreen()),
    );
  }

  // lib/screens/paywall_screen.dart

  void _simulatePurchase() async {
    // 1. Сохраняем статус покупки в память устройства
    await StorageService.setSubscribed(true);

    if (!mounted) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        // ... ваш код диалога ...
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Закрыть диалог
              _navigateToHome(); // Перейти в Home
            },
            child: const Text('Отлично'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false, // Убираем стандартную стрелку назад
        actions: [
          // КНОПКА ПРОПУСТИТЬ
          TextButton(
            onPressed: _navigateToHome,
            child: const Text(
              'Пропустить',
              style: TextStyle(color: Colors.white54, fontSize: 16),
            ),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          children: [
            const Icon(Icons.workspace_premium, size: 80, color: Colors.amber),
            const SizedBox(height: 24),
            Text(
              'Разблокируй Максимум',
              style: Theme.of(context).textTheme.displayLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            const Text(
              'Получите доступ к закрытым уровням и подробной статистике прогресса.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 40),

            _buildPlanCard(
              index: 0,
              title: '1 Месяц',
              price: '499 ₽',
              subtitle: 'Гибкий план',
            ),

            const SizedBox(height: 16),

            _buildPlanCard(
              index: 1,
              title: '1 Год',
              price: '2 990 ₽',
              subtitle: 'Экономия 50%',
              isBestValue: true,
            ),

            const Spacer(),

            // КНОПКА ПОДПИСАТЬСЯ
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _simulatePurchase,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text('ПОДПИСАТЬСЯ',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Отмена в любое время в настройках профиля',
                style: TextStyle(fontSize: 12, color: Colors.white38)),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  // Виджет карточки (остается без изменений)
  Widget _buildPlanCard({
    required int index,
    required String title,
    required String price,
    required String subtitle,
    bool isBestValue = false,
  }) {
    bool isSelected = _selectedPlan == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedPlan = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected ? Colors.amber.withOpacity(0.1) : Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.amber : Colors.white10,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: isSelected ? Colors.amber : Colors.white38,
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text(subtitle, style: const TextStyle(color: Colors.white60)),
              ],
            ),
            const Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(price, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                if (isBestValue)
                  const Text('ВЫГОДНО', style: TextStyle(color: Colors.amber, fontSize: 10, fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}