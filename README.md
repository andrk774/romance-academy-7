# Romance Academy 7 — Java и Android

Разбор сборки Romance Academy 7 v0.2.3 и её перенос на Java для Windows/Linux/macOS и Android. Сохранены оригинальные изображения, анимации, музыка и диалоги на четырёх языках. Исправлены ошибки, найденные при разборе байткода.

## Скачать

Готовые сборки находятся в **[Releases](https://github.com/andrk774/romance-academy-7/releases/latest)**:

| Файл | Назначение |
| --- | --- |
| `RomanceAcademy7-android.apk` | Android 8.0+, установка напрямую |
| `RomanceAcademy7-desktop.zip` | Java 8+, JAR и запуск через `run.bat` |
| `RomanceAcademy7-original-windows.zip` | Исходная Windows-сборка v0.2.3 |
| `SHA256SUMS.txt` | Контрольные суммы файлов релиза |

Для Android скопируйте APK на телефон и откройте его. Для настольной версии распакуйте ZIP и запустите `run.bat` либо `java -Xmx512m -jar RomanceAcademy7.jar`. На Linux/macOS используется команда Java.

## Скриншоты Java-версии

![Меню](docs/screenshots/menu.png)

![Игровая сцена](docs/screenshots/game.png)

## Состав проекта

- [java-port](java-port/README.ru.md): исходники Java/Swing, игровые ресурсы, сборка и тесты.
- [android-port](android-port/README.ru.md): Android/Canvas, сенсорное управление, звук и сохранения.
- [bytecode-review](bytecode-review/REPORT.ru.md): отчёт, 295 восстановленных блоков GML, 295 файлов ASM, метаданные комнат и объектов.
- [docs/verification](docs/verification/): результаты проверок подготовленных сборок.
- `Misc`, `options.ini`, `splash.png`: небольшие файлы исходной Windows-сборки; EXE, DLL и `data.win` доступны в архиве релиза.

Всего перенесены 45 спрайтов / 651 кадр, 28 WAV-файлов и девять текстовых блоков демо. Включены обе сюжетные ветки, дополнительные разговоры, секретная сцена, очки, здоровье и сохранения.

## Сборка

В PowerShell из корня репозитория:

```powershell
# Настольная версия: нужен JDK 8 или новее
powershell -NoProfile -ExecutionPolicy Bypass -File .\java-port\build.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File .\java-port\test.ps1

# Android: JDK 17+, Android SDK Platform 36+ и Build Tools 36+
powershell -NoProfile -ExecutionPolicy Bypass -File .\android-port\build.ps1
```

Скрипты используют установленные инструменты, без скачивания зависимостей Maven/Gradle. Все игровые ресурсы для сборки портов уже находятся в репозитории; декомпилятор и оригинальный `data.win` для этого не нужны.

## Проверка и ограничения

Настольная версия прошла **1069 проверок на Java 8**: игровые ветки, четыре языка, сохранения, импорт INI, ресурсы и отрисовка девяти снимков. В APK проверены подпись v2/v3, выравнивание, DEX, манифест и совпадение всех 684 игровых файлов с исходниками. **Запуск APK на телефоне или эмуляторе пока не проверен.**

Порты воспроизводят поведение демо, но не являются побитовой копией раннера GameMaker. Внешние BAT/DLL-вызовы заменены интерфейсом Java/Android; технические тестовые комнаты не включены в пользовательское прохождение. Подробности находятся в документации каждого порта.

Оригинальные медиаресурсы и Windows-сборка сохраняют права своих авторов. Этот репозиторий не заявляет новую лицензию на сторонние материалы.


Локальные изменения и границы проверки: [APK insights](docs/APK-INSIGHTS.md).
