# Кав’ярня «Зерно» — лабораторна робота 3-5

Виконав: **Chernik М.**, група **ІПЗ-41**.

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
flutter analyze
flutter test
flutter run
```

## Скріншоти

1. Результат Flutter Doctor

![Результат Flutter Doctor](screenshots/01_flutter_doctor.png)

2. Android Studio з проєктом і емулятором

![Android Studio з проєктом і емулятором](screenshots/02_android_studio.png)

3. Екран «Меню»

![Екран «Меню»](screenshots/03_menu.png)

4. Екран «Деталі товару»

![Екран «Деталі товару»](screenshots/04_details.png)

5. Додавання в кошик: SnackBar і лічильник

![Додавання в кошик](screenshots/05_added_to_cart.png)

6. Фільтр категорії

![Фільтр категорії](screenshots/06_filter.png)

7. Кошик із трьома товарами

![Кошик](screenshots/07_cart.png)

8. Кошик після видалення свайпом

![Кошик після видалення](screenshots/08_dismissible.png)

9. Помилки валідації форми

![Помилки валідації](screenshots/09_validation.png)

10. Успішне оформлення

![Успішне оформлення](screenshots/10_success.png)

11. Альбомна орієнтація — 3 стовпці

![Альбомна орієнтація](screenshots/11_landscape.png)

12. Flutter Inspector

![Flutter Inspector](screenshots/12_inspector.png)

