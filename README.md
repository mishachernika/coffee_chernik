# Кав’ярня «Зерно» — лабораторна робота 3-5

Виконав: **Chernik**, група **ІПЗ-41**.

## Реалізовано

- меню з `GridView.builder`, адаптивними 2/3 колонками й фільтрами `ChoiceChip`;
- екран деталей із `Hero`, кількістю товару, `SnackBar` і передаванням `Product` через конструктор;
- спільний кошик, `Badge`, `Dismissible`, підсумок через `RichText`;
- форма оформлення з валідацією телефону, доставкою та `AnimatedContainer`;
- `ThemeData` / `ColorScheme.fromSeed`, `Semantics` та `tooltip`;
- шість власних PNG-зображень з `assets/images/`.

## Ресурси

Зображення для товарів згенеровані для цього навчального проєкту за допомогою OpenAI image generation 1 грудня 2026 року. Вони не містять сторонніх логотипів або тексту.

## Запуск

```bash
flutter pub get
flutter run
```

Перед першим запуском Flutter SDK має бути встановлено. Коли SDK доступний, у корені проєкту виконай також:

```bash
flutter create --platforms=android .
```

## Скріншоти для здачі

Зберігати у `screenshots/`: `01_flutter_doctor.png`, `02_android_studio.png`, `03_menu.png`, `04_details.png`, `05_added_to_cart.png`, `06_filter.png`, `07_cart.png`, `08_dismissible.png`, `09_validation.png`, `10_success.png`, `11_landscape.png`, `12_inspector.png`.
