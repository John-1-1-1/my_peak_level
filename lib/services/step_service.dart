import 'package:pedometer/pedometer.dart';
import 'package:permission_handler/permission_handler.dart';

class StepService {
  // Стрим, который будет отдавать нам количество шагов
  static Stream<StepCount> getStepCountStream() {
    return Pedometer.stepCountStream;
  }

  // Проверка и запрос разрешений
  static Future<bool> requestPermission() async {
    var status = await Permission.activityRecognition.request();
    return status.isGranted;
  }
}