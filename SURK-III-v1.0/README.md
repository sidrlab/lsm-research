# SURK-III v1.0 — структурное подобие и ассоциируемость

Накопительный научный корпус от 24.11.2026: GSF, SURK-I, SURK-II, SURK-III. Не программный проект агента и не MVP. Rust — целевой язык LSM; Rocq — математическая спецификация; Node — только инструмент конечных проверок.

## Новые материалы

- [Математические основания SURK-III](docs/14_SURK_III_foundations.md): 10 результатов с ручными доказательствами, 7 контрмоделей, библиография.
- [Отчёт о валидации](docs/15_SURK_III_validation.md): воспроизводимые проверки, карта формализации, инструкции Fedora.
- [SURK-IV: постановка следующего исследования](docs/16_SURK_IV_next.md).
- `formal/surk3/`: Maps, Logic, Quotient, Countermodels, Audit.
- `checks/surk-iii.mjs`, `checks/surk-iii-results.json`.
- [Предыдущая редакция SURK-II](docs/00_SURK_II_readme.md); все прежние файлы сохранены, кроме расширенного корневого README и CI. Ссылки в архивных README могут относиться к прежнему корню.

## Проверка

```sh
node checks/finite.mjs
node checks/surk-i.mjs
node checks/surk-ii.mjs
node checks/surk-iii.mjs
make -C formal/rocq all
make -C formal/surk all
make -C formal/surk2 all
make -C formal/surk3 all
```

Конечные проверки SURK-III выполнены; Rocq отсутствует в среде подготовки, сборка не завершилась. GitHub CI не запускался. Не объявлять исходники сертифицированными до локальной проверки. Сильные онтологические гипотезы остаются отдельными от математических теорем. Следующий научный раздел — SURK-IV. Создание программного проекта и агента отложено до консолидации теории и LSM.
