# SURK-VIII — R4 delta (не копия исторического реестра R3)

Текущая ветка основана на 9da5efb и не содержала SURK-VIII. Исторический
реестр читается через `git show 55f35ea:SURK-VIII-v1.0/OBLIGATIONS.md`.
Этот файл добавляет только открытые задачи R4; не заменяет и не закрывает
обязательства другой ветки. Отчёт: [AUDIT](PD_FINAL_R4_AUDIT.md).

| Задача | Статус | Диагностика / следующий атомарный шаг |
|---|---|---|
| R4-ENV | OPEN | Ветки/базы различны. Решить автором способ переноса R4 в R3 без работы на чужой ветке в этой сессии. |
| R4-01 | OPEN (локальный кандидат) | FiniteCarrier: KERNEL VERIFIED на c3bd689 (23 claims), уровни/шары, NoDup/card/index/coordinates. Интеграция с bounded states/horizon OPEN. |
| R4-02 | OPEN (частичное ядро) | Sound ложен, первая установка невозможна. AdapterCore: KERNEL VERIFIED 5 claims на 048158c, разделены Physical/q и direct verifier; полный span verifier и CompleteLinear ещё отсутствуют. |
| R4-03 | OPEN | Все C28_LA_* перепроверить после исправления; proves runs/cost/rank, k=0/1/2, arbitrary states, policy quantifiers. |
| R4-04 | OPEN | Coordinate и span grammar разделены; построить адаптер с точной ценой и доверенными/сырыми ответами. |
| R4-05 | OPEN | Исправить state_of на хронологический fold, переутвердить run_projection и причинный перевод P. |
| R4-06 | OPEN | Исправить CBpolicy, доказать два реальных запуска Public_not_exact_factor. |
| R4-07 | OPEN | operational_transfer: отсутствующие девять условий и отражение для каждого прообраза; согласовать точный корректный тип. |
| R4-08 | OPEN | Формальная инстанциация certificate flip obstruction в полном GraphFactors; явные переводчики/композиция или локальная нормализация. |
| R4-LINES | OPEN | 204 source-level delta entries, не все reviewed; сверить также compiler-generated константы (278 additions в старом отчёте). |
| R4-GRAPH | OPEN | Для каждого из 21 условий: доказательство generator instance и транзитивности; не только decompose/recompose. |
| R4-C17 | OPEN | Проверить все proofs tuple/Space, назвать leaf sign twist; T20/T38 зависимости без admitted. |
| R4-CE05D | OPEN | Конечное окно не заменяет общий счётный Space-адаптер; blanket impossibility canonical forms не доказана. |
| R4-REUSE | OPEN | RCC-01–13: content-level correspondence; RCC-13 нельзя принимать из-за typing ложных экземпляров. |
| R4-MACHINE | OPEN | На 048158c все 47 claims kernel PASS, 33/33 reference и 801/81/8 PASS. Повтор CI на итоговом отчётном SHA; журнал и семантические ограничения не смешивать. |
| PD-39 | OPEN (carried) | VI cochain/coordinate interface, основа RCC-09. |
| PRIMARY-SOURCES | OPEN | Realizability/effective-topos meta-arguments: первичные тексты независимо не проверены. |
| AUTHOR | OPEN | R05-05, lem, coordinate_system, §10 R3 registry (включая исправление неверной мощности closed ball). |
| H09 / general N01 / general N04 | OPEN | Не расширять объём исследования и не переобъявлять закрытыми. |

**Стоп перед полной механизацией. R4 gate не достигнут.**
Ни CI PASS, ни наличие Qed в ещё не скомпилированном шаблоне не закрывают строку.
