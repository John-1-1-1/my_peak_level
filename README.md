# 🏔️ My Peak Level

Интерактивное фитнес-приложение для отслеживания физической активности с элементами геймификации. Пользователи проходят уровни атлетики, которые открываются по мере достижения целей по количеству шагов.

## 🏗️ Архитектура


Проект построен на принципах Layered Architecture (Слоистая архитектура). Это обеспечивает разделение ответственности и упрощает тестирование:

    UI Layer (Виджеты и Экраны): Отвечает только за отображение данных и захват пользовательского ввода.

    Logic Layer (Stateful Widgets): Управляет состоянием экрана (например, расчет прогресса на основе шагов).

    Service Layer (Сервисы): Инкапсулирует работу с внешними ресурсами:

        StepService — работа с датчиками (педометр).

        StorageService — локальное хранилище (SharedPreferences).

    Data Layer (Модели и Моки): Определяет структуру данных (Level) и предоставляет начальные данные для тестирования.

## 📁 Структура проекта 

```
lib/
├── main.dart                 # Точка входа, инициализация SharedPreferences и запуск AppTheme
├── mocks/                    # Статические данные для прототипирования
│   ├── level_mocks.dart      # Список уровней (цели по шагам, заголовки, описание)
│   └── onboarding_mock.dart  # Тексты и изображения для экрана приветствия
├── models/                   # Plain Old Dart Objects (классы данных)
│   ├── level_model.dart      # Модель уровня атлетики
│   └── onboarding_model.dart # Модель слайда онбординга
├── screens/                  # Полноэкранные виджеты (страницы приложения)
│   ├── home_screen.dart      # Главный экран с динамическим приветствием и логикой шагов
│   ├── onboarding_screen.dart# Экран первого запуска для новых пользователей
│   ├── paywall_screen.dart   # Предложение Premium-подписки
│   └── settings_screen.dart  # Настройки профиля: смена имени и управление подпиской
├── services/                 # Инфраструктурный слой (взаимодействие с системой)
│   ├── step_service.dart     # Стрим данных с педометра и управление разрешениями Android
│   └── storage_service.dart  # Обертка над SharedPreferences для сохранения прогресса и имени
├── theme/                    # Стилизация приложения
│   └── app_theme.dart        # Централизованная настройка Dark/Light тем и цветов
└── widgets/                  # Переиспользуемые компоненты интерфейса
    ├── level_card.dart       # Карточка уровня с расчетом прогресса и золотыми звездами
    ├── premium_modal.dart    # Всплывающее окно при попытке зайти в платный контент
    └── step_banner.dart      # Градиентный виджет со счетчиком шагов реального времени
```


## Onboarding:

![Onboarding](readme_images/start_1.jpg)
![Onboarding](readme_images/start_2.jpg)
![Onboarding](readme_images/start_3.jpg)

## Paywall:

![Settings](readme_images/paywall.jpg)

## MainPage:

При первом запуске получаем разрешение 
![Onboarding](readme_images/main_page_1.jpg)
![Onboarding](readme_images/main_page.jpg)
Нет подписки
![Onboarding](readme_images/main_page_block.jpg)
Есть подписка
![Onboarding](readme_images/main_page_pro.jpg)

## Settings:

![Settings](readme_images/settings.jpg) 