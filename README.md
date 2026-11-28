# LSM Research

## SURK-VII · границы познания и расширение выразительности

Принята математическая основа главы и подготовлен проект доказательств для Codex Sol High. В рабочей ветке `surk-vii` находятся [математический текст](SURK-VII-v1.0/FOUNDATIONS.md), [план доказательств](SURK-VII-v1.0/PROOF_PLAN.md), [задачи](SURK-VII-v1.0/OBLIGATIONS.md) и [карта покрытия](SURK-VII-v1.0/VALIDATION.md). Точный снимок передачи указан в [HANDOFF.md](HANDOFF.md).

LSM Research — независимый исследовательский репозиторий проекта Layer State Machine. Он объединяет авторские тексты GSF и SURK-I–VII, математические формализации на Rocq и результаты их проверки.

Текущее состояние работы описано в [RESEARCH_STATUS.md](RESEARCH_STATUS.md). Для продолжения исследования начните с [HANDOFF.md](HANDOFF.md).

## Научный корпус

Исходная редакция от 24 ноября 2026 года хранится в [SURK-III-v1.0](SURK-III-v1.0/README.md). В таблице каждому разделу сопоставлены его авторский текст и соответствующая библиотека Rocq.

| Раздел | Авторский текст | Формализация |
|---|---|---|
| GSF | [Математические основания системности](SURK-III-v1.0/docs/01_GSF_foundations.md) и [теоремы](SURK-III-v1.0/docs/02_GSF_theorems.md) | [formal/rocq](SURK-III-v1.0/formal/rocq/) |
| SURK-I | [Двойственная определимость систем](SURK-III-v1.0/docs/08_SURK_I_foundations.md) | [formal/surk](SURK-III-v1.0/formal/surk/) |
| SURK-II | [Алгебра интерпретаций](SURK-III-v1.0/docs/11_SURK_II_foundations.md) | [formal/surk2](SURK-III-v1.0/formal/surk2/) |
| SURK-III | [Структурное подобие и доказательный перенос](SURK-III-v1.0/docs/14_SURK_III_foundations.md) | [formal/surk3](SURK-III-v1.0/formal/surk3/) |
| SURK-IV | [Структурные инварианты](SURK-IV-v1.0/FOUNDATIONS.md) | [formal](SURK-IV-v1.0/formal/) |
| SURK-V | [Эпистемическое дополнение](SURK-V-v1.0/FOUNDATIONS.md) | [formal](SURK-V-v1.0/formal/) |

Авторские гипотезы собраны в [реестре гипотез](SURK-III-v1.0/docs/03_hypothesis_registry.md). Для SURK-IV в архиве есть [постановка задачи о структурных инвариантах](SURK-III-v1.0/docs/16_SURK_IV_next.md).

## Учёт исследования

| Документ | Что в нём искать |
|---|---|
| [RESEARCH_STATUS.md](RESEARCH_STATUS.md) | Текущий этап и состояние каждой библиотеки |
| [VERIFICATION_REPORT.md](VERIFICATION_REPORT.md) | Версия Rocq, проверенный коммит, команды и диагностика |
| [THEOREM_REGISTRY.md](THEOREM_REGISTRY.md) | Имена формальных утверждений и статус их проверки |
| [AXIOM_REGISTRY.md](AXIOM_REGISTRY.md) | Аксиомы, локальные предпосылки теорем и результаты аудита зависимостей |
| [OPEN_PROBLEMS.md](OPEN_PROBLEMS.md) | Открытые математические вопросы и пробелы формализации |
| [CHANGELOG.md](CHANGELOG.md) | История изменений репозитория |
| [HANDOFF.md](HANDOFF.md) | Доказанные результаты, ошибки, исправления и вопросы для следующего исследователя |

## Материалы проверок

[Архивные проверки](SURK-III-v1.0/checks/) содержат сценарии конечного перебора и результаты, переданные вместе с корпусом. [Журналы первичной сборки LSM Research](verification/baseline/) содержат вывод Rocq по четырём библиотекам. Последняя [проверка шести библиотек](verification/surk-v/rocq.txt) охватывает GSF и SURK-I–V. Команды воспроизведения приведены в [отчёте проверки](VERIFICATION_REPORT.md).

После каждого этапа научной проверки обновляются семь документов учёта. В отчёте и HANDOFF указывается SHA проверенных исходников. Изменения фиксируются в Git и отправляются в закрытый репозиторий.


## SURK-IV · структурные инварианты

[Математическая глава](SURK-IV-v1.0/FOUNDATIONS.md) · [Валидация](SURK-IV-v1.0/VALIDATION.md). В Rocq проверены 56 утверждений SURK-IV и 73 утверждения предыдущих библиотек. [Журнал проверки](verification/surk-iv/rocq.txt)

## SURK-V · эпистемическое дополнение

Проверены 70 утверждений об обновлении знаний, сертификатах, будущих наблюдениях и ревизии. [Математическая глава](SURK-V-v1.0/FOUNDATIONS.md) · [Валидация](SURK-V-v1.0/VALIDATION.md) · [Журнал проверки шести библиотек](verification/surk-v/rocq.txt)


## SURK-VI · структурная взаимодополняемость

Проверены VI-T01–T11 и C01–C06. [Теория](SURK-VI-v1.0/FOUNDATIONS.md) · [Валидация](SURK-VI-v1.0/VALIDATION.md).
