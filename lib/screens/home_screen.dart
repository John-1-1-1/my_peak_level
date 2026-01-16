import 'package:flutter/material.dart';
import 'package:my_peak_level/widgets/premium_modal.dart';
import 'package:my_peak_level/widgets/step_banner.dart';
import 'package:pedometer/pedometer.dart';
import '../models/level_model.dart';
import '../services/step_service.dart';
import '../services/storage_service.dart';
import '../widgets/level_card.dart';
import '../mocks/level_mocks.dart';
import 'settings_screen.dart';
// Импортируем наши новые кусочки

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

String _getGreeting(String name) {
  final hour = DateTime.now().hour; // Получаем текущий час (0-23)

  if (hour >= 5 && hour < 12) {
    return 'Доброе утро, $name ☀️';
  } else if (hour >= 12 && hour < 18) {
    return 'Добрый день, $name 🏃‍♂️';
  } else if (hour >= 18 && hour < 23) {
    return 'Добрый вечер, $name 🌙';
  } else {
    return 'Доброй ночи, $name 😴';
  }
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isPremium = false;
  String _steps = '0';

  String _userName = 'Атлет'; // Значение по умолчанию

// Обновляем метод проверки данных
  Future<void> _checkSubscription() async {
    final status = await StorageService.isSubscribed();
    final name = await StorageService.getUserName(); // Загружаем имя
    setState(() {
      _isPremium = status;
      _userName = name;
    });
  }

  @override
  void initState() {
    super.initState();
    _checkSubscription();
    _initPedometer();
  }


  void _initPedometer() async {
    bool granted = await StepService.requestPermission();
    if (granted) {
      StepService.getStepCountStream().listen(
            (StepCount event) {
          setState(() => _steps = event.steps.toString());
        },
        onError: (error) => setState(() => _steps = "Ошибка"),
      );
    } else {
      setState(() => _steps = "Нет доступа");
    }
  }

  void _showPremiumAlert() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E1E1E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => PremiumModal(onPremiumPurchased: _checkSubscription),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildAppBar(),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: StepBanner(steps: _steps), // Используем наш виджет
            ),
          ),
          _buildLevelsList(),
        ],
      ),
    );
  }

  // Внутренний метод для чистоты кода
  Widget _buildAppBar() {
    return SliverAppBar(
      expandedHeight: 120.0,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        title: Text(
          _getGreeting(_userName),
          style: const TextStyle(fontSize: 18),
        ),
        centerTitle: true,
        background: Container(color: Colors.black),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.settings),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const SettingsScreen()),
          ).then((_) => _checkSubscription()),
        ),
      ],
    );
  }

  Widget _buildLevelsList() {
    // Превращаем строку шагов в число для расчетов
    int currentStepsCount = int.tryParse(_steps) ?? 0;

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
              (context, index) {
            final levelTemplate = LevelMocks.levels[index];

            // РАССЧЕТ ПРОГРЕССА:
            // текущие шаги / цель уровня (не более 1.0)
            double calculatedProgress = currentStepsCount / levelTemplate.stepGoal;
            if (calculatedProgress > 1.0) calculatedProgress = 1.0;

            // ПРОВЕРКА БЛОКИРОВКИ:
            // 1. Проверка Premium (после 2 уровня)
            // 2. Проверка прохождения предыдущего уровня (опционально)
            final bool isPremiumLocked = !_isPremium && index > 1;

            return GestureDetector(
              onTap: isPremiumLocked ? _showPremiumAlert : null,
              child: Opacity(
                opacity: isPremiumLocked ? 0.5 : 1.0,
                child: LevelCard(
                  level: LevelMocks.levels[index],
                  currentSteps: int.tryParse(_steps) ?? 0,
                  isPremium: _isPremium,
                ),
              ),
            );
          },
          childCount: LevelMocks.levels.length,
        ),
      ),
    );
  }
}