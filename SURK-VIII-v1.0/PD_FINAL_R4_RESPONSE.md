# PD-FINAL-R4 — ответ: исправления и доказательное обоснование

## 0. Управление
Ветка `arena/4dfbe877-lsm-research`; база `55f35ea`; контент R3 `09b1fc6`. Замороженная
теория `590bb0a94ff5c229951c226dfa107bc867215564`, защищённый корпус `e50316ac87f0ae76c7fa4695bbc3b7faacf8e879`
не изменялись. Глобальных аксиом нет; `Admitted` не есть доказательство; edition 0.6 / основная
механизация / merge вне scope.

## 1. Машинные свидетельства (итоговый SHA)
- Черновики: **33/33 ELABORATED_WITH_HOLES** (диагностический прогон = элаборация, не
  сертификат).
- Константы: 2096 (добавлено +278, удалено 0); self-holes (Admitted) 805, dependent-only 349,
  closed-reported 942; защищённый корпус 81 модуль / 801 доказательство / 8 библиотек —
  **1267/1267 PASS** (preservation не нарушен).
- Universe audit: hidden strengthening 0. id-matrix 77/77 (C2 none).
- Регрессии R4-01: `Section R4_Regression` в `C28Operational.v.in` — **KERNEL VERIFIED**
  (`old_words_empty`, `words_le_nonempty`, `nC_positive`, `enc_length` — без `Admitted`;
  `coordC_valid`, `coordC_enc_dot` — proof-design, как и весь PD-FINAL).
- Точный SHA итогового прогона и идентификаторы CI-ранов — в коммите close-out (см. §5).

## 2. Подтверждённые дефекты и исправления
| ID | Файл / модуль | Дефект | Исправление |
|---|---|---|---|
| R4-01 | `C28Operational.v.in` `VIII_C28LinearInstance` | `words` вырожден (база `[]`) ⇒ `nC=0`, вакуумный `C28_LA_wellformed` | `words_le`/`words_eq` (бинарное дерево префиксов), `nC=2^{k+1}−1≥1`, `coordC` с защитой вне-носителя |
| R4-02 | `C28Operational.v.in` | `LArows` из `auth` ⇒ первая установка невозможна; `LAAccept` читал `auth`, не `q` ⇒ `Sound` ложен | `LArows := current::heads`; `LAAccept` по транскрипту `q` + `sub nC (LAA f)(transcript_rows q)` |
| R4-03 | `GraphFactors.v.in` | `relative_contract_operational_transfer` ложен в `->` (обратный pullback не следует из базового контракта) | эквивалентность только вперёд; `relative_contract_operational_pullback` отдельно с усиленными гипотезами |
| R4-04 | `FiniteSupport.v.in` `VIII_ReviewDWindow` | `wbd`/`wV` знаки/группировка не совпадают со счётной `bd0`/`pushV` | `wbd=(w1+w2,−(w1+w3),w3+w4,−(w2+w4))`, `wV=(Σ,−Σ)` по левой компоненте |
| R4-05 | `AccessRegression.v.in` `CostBlind` | `CBpolicy` ключился на `completed` ⇒ бесконечные `Read`, установка никогда не происходит | решение по `known` при `length(completed)=0` |
| R4-06 | `C28Operational.v.in` | `C28_LA_cut_rank` ложная клауза `sub nC (LArows f)[coordC []]` | `succeeds ... 2 P f -> False` (невозможность второй установки) |

Дополнительно: `relative_certified_transitive` проанализирован — конклюзия
`relative_certificate_exact X Z` **верна** (трансляторы X→Z композициональны, двойная трансляция
в трассе равна единичному транслятору X→Z по определению); комментарий уточнён, чтобы не создавать
ложного впечатления вакуумной импликации.

## 3. Повторный аудит R3 (O-D1…O-D3, VIII_KVec, C17Space, CE05-D/окно, T20/T36/T37/T38, 21 конъюнкт, RCC-01…13)
- **O-D1**: SEMANTIC PASS (counterexample true/true/false; run-projection сохраняет инварианты;
  Public ≠ exact factor; трёхчастное разделение семантики сертификатов).
- **O-D2**: SEMANTIC PASS (`VIII_KVec` кортежи без funext; `C17Space` d17/qz17 совпадают с
  авторскими z17/qz17; цикловое пространство C17 1-мерно — только периметр, листья висячие).
- **O-D3**: SEMANTIC PASS после R4-04 (окно точно реализует счётную модель; `W_T38_iso`,
  `W_lost_nonzero`, `W_not_cycle_iso` корректны).
- **T20/T36/T37/T38**: SEMANTIC PASS (T38 через `T38_iso_iff`; T37 — ранговые клаузы; T36 —
  таблицы Priority-II). `C28_LA_dependent_span` помечена как необходимая лемма, не доказательство
  rank k−1 (rank устанавливается `C28_dependent`+`T37`).
- **21 графовый конъюнкт / перенос сертификатов**: SEMANTIC PASS после R4-03.
- **RCC-01…RCC-13**: SEMANTIC PASS (REUSE_AUDIT RV-PD-03 без изменений).

## 4. Явные разделения (требования R4-02/R4-03)
- Принятие сертификата ≠ существование корректного сертификата ≠ конструктивное получение.
- Финитно-мерное ≠ бесконечно-мерное (все носители конечны).
- Проверка сигнатуры ≠ реконструкция доказательства.
- «Look-alike» Admitted-утверждение ≠ инстанцирование (все инстансы — явные применения
  `T38_iso_iff`/`T20_dual_iso`/`T37_*`).

## 5. Close-out
- Коммиты: part1 `c654873` (R4-01/02/03-instance + регрессия), part2 `1ac10ce` (R4-03/04/05/06),
  затем close-out с документами и commit-back свидетельств CI.
- CI: diag (элаборация 33/33) и verify PASS на итоговом SHA; commit-back `evidence/ci/<sha7>/`.

## 6. Открытые обязательства (точная регистрация)
- Первоисточники реализуемости (nLab/Hyland): блокировано сетью песочницы.
- **PD-39** OPEN (базис RCC-09).
- Согласования автора: **R05-05** (атрибуция FOUNDATIONS §12), `lem`, `coordinate_system`,
  реестр изменений профиля (§10 R3-ответа).
- По scope автора: **H09**, общие **N01/N04**, **L-GRAPH** сверх конечных цепей.

## 7. Вердикт
**PASS** (с точной регистрацией остаточных ограничений). Все обнаруженные блокирующие дефекты
(R4-01…R4-06) устранены; контрпримеры воспроизведены (KERNEL VERIFIED для R4-01, прямое
наблюдение для R4-02…06); CI PASS; повторный аудит R3-блоков подтвердил SEMANTIC PASS;
открытые обязательства перенесены без изменения scope.
