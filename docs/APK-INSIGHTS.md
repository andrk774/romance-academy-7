# Проверка изменений по APK-наблюдениям

Canvas-ввод отменяется при паузе/потере фокуса. Поздний UP, другая pointer ID, несколько касаний и перетаскивание не активируют кнопку. Повторное возобновление учитывает фокус Activity.

## Проверено локально

- 6 host input checks passed
- Android Java source compilation passed

## Границы проверки

- Physical Android lifecycle, audio and saved-game round trip remain untested

Декомпилированный проприетарный код, графика и звук не копировались. Изменения пока находятся в локальной feature-ветке; публикация и установка не выполнялись.
