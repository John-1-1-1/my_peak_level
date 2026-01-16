import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final TextEditingController _nameController = TextEditingController();
  bool _isSubscribed = false;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  void _loadSettings() async {
    final name = await StorageService.getUserName();
    final sub = await StorageService.isSubscribed();
    setState(() {
      _nameController.text = name;
      _isSubscribed = sub;
    });
  }

  void _saveName() async {
    await StorageService.setUserName(_nameController.text);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Имя сохранено!')),
      );
    }
  }

  void _toggleSubscription(bool value) async {
    await StorageService.setSubscribed(value);
    setState(() => _isSubscribed = value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Настройки')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text('ПРОФИЛЬ', style: TextStyle(color: Colors.white54, fontSize: 12)),
          const SizedBox(height: 16),
          TextField(
            controller: _nameController,
            decoration: InputDecoration(
              labelText: 'Ваше имя',
              filled: true,
              fillColor: Colors.white.withOpacity(0.05),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              suffixIcon: IconButton(
                icon: const Icon(Icons.check, color: Colors.green),
                onPressed: _saveName,
              ),
            ),
          ),
          const SizedBox(height: 32),
          const Text('ПОДПИСКА', style: TextStyle(color: Colors.white54, fontSize: 12)),
          const SizedBox(height: 16),
          SwitchListTile(
            title: const Text('Premium статус'),
            subtitle: Text(_isSubscribed ? 'Активна' : 'Отключена'),
            value: _isSubscribed,
            activeColor: Colors.amber,
            onChanged: _toggleSubscription,
            secondary: Icon(Icons.workspace_premium, color: _isSubscribed ? Colors.amber : Colors.grey),
          ),
          const SizedBox(height: 40),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white10,
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: const Text('Назад'),
          ),
        ],
      ),
    );
  }
}