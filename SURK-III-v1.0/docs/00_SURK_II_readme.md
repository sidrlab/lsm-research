# SURK-II v1.0 — алгебра интерпретаций

Кумулятивный исследовательский комплект от 24 ноября 2026. Содержит GSF, SURK-I, SURK-II, ручные математические доказательства и исходники Rocq. Не является программным проектом агента или MVP. Rust остаётся целевым языком будущего LSM; Node используется исключительно для конечных математических проверок.

## Новые материалы
- [SURK-II: математические основания](docs/11_SURK_II_foundations.md): 10 результатов, 5 контрмоделей.
- [Отчёт о валидации и инструкции Fedora](docs/12_SURK_II_validation.md).
- [Следующий раздел SURK-III](docs/13_SURK_III_next.md).
- `formal/surk2/`: Interpretations, Common, Dynamics, Countermodels, Audit.
- `checks/surk-ii.mjs`, `checks/surk-ii-results.json`.
- Предыдущая редакция: [SURK-I](docs/00_SURK_I_readme.md) (ссылки из старого README относились к прежнему корню); все предыдущие документы и исходники сохранены.

## Проверка

```sh
node checks/finite.mjs
node checks/surk-i.mjs
node checks/surk-ii.mjs
make -C formal/rocq all
make -C formal/surk all
make -C formal/surk2 all
```

Проверки SURK-II выполнены в Node v22.16.0. Rocq отсутствует в среде подготовки; все формальные исходники требуют локальной сборки и аудита. CI не запускался. Исследовательские гипотезы, ручные доказательства, конечные проверки и машинная сертификация имеют разные статусы. Не начинаем проект агента до консолидации научного корпуса и LSM.
