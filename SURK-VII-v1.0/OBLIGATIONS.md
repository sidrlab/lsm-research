# SURK-VII · Реестр обязательств

В зарегистрированном корпусе закрыты все 116 обязательств согласованной главы. Для 115 приняты исходные сигнатуры, включая все 12 вычислительных целей второго цикла. Для VII-M01-02 автор утвердил уточнённую сигнатуру с явным `stream_LPO`. Исходная безусловная конъюнкция сохранена в шаблоне как историческая задача, её эквивалентность LPO проверена отдельно. Формальные исходники второго цикла — `9488d7a91e96f886df25c6a55b199f26bfeb0b9f`. [Верификация](../VERIFICATION_REPORT.md) · [Исходные цели и воспроизведение](PROOF_PLAN_ROUND2.md)

**Срез после первого цикла Sol.** Формальные исходники проверенного снимка зафиксированы в [`e9f0190ea2281a8c3a9c943f44fdf715e93188e8`](https://github.com/sidrlab/lsm-research/commit/e9f0190ea2281a8c3a9c943f44fdf715e93188e8). Из 116 целей шаблонов 103 приняты с исходными сигнатурами, шесть оставались OPEN, семь имели статус BLOCKED. Закрытые строки ведут к доказательству и указывают SHA исходников. [Машинный отчёт](../VERIFICATION_REPORT.md#автоматический-отчёт)

Все ID ниже указывают на строку объявления с полным типом в соответствующем шаблоне. Каждый ID также стоит перед объявлением в файле. Последний столбец указывает модуль, в котором зарегистрировано доказательство. Общие определения и межмодульные импорты приведены в [архитектуре](PROOF_PLAN.md). Авторские результаты сгруппированы в [VALIDATION.md](VALIDATION.md).

**Историческая диагностика при передаче Astra.** Статическая сверка охватывает имена, типовые объявления как текст, зависимости, маркеры и карту авторских результатов. На момент передачи 114 целей были OPEN и две итоговые сборки были BLOCKED. Типы ещё не проверялись компилятором. При реализации указывать в строке актуальную диагностику, следующий шаг, SHA, полный тип и ссылку на проверку; для REJECTED требуется основание и решение по изменению профиля.

В графе зависимостей перечислены доказательства, существенные для предложенного пути. Доступ к определениям из импортируемых модулей подразумевается. Внешний аргумент в типе условного следствия передаётся в него локально, поэтому доказательство этого аргумента не является зависимостью условной задачи. Блокировка итоговой сборки не блокирует условный результат. Для возврата сложной задачи приложить сокращённый файл, контекст Rocq, команду, буквальное сообщение ошибки и уже испробованные шаги.


## L01 · Конечный синтаксис и таблицы

[Language.v.in](drafts/Language.v.in). Импорты главы — нет.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-L01-01](drafts/Language.v.in#L56) | `slots` | — | VERIFIED | [`e9f0190` · Language.v](formal/Language.v#L55). Rocq, аудит предпосылок и независимая проверка. |
| [VII-L01-02](drafts/Language.v.in#L60) | `ev_local` | — | VERIFIED | [`e9f0190` · Language.v](formal/Language.v#L67). Rocq, аудит предпосылок и независимая проверка. |
| [VII-L01-03](drafts/Language.v.in#L64) | `ev_subst` | — | VERIFIED | [`e9f0190` · Language.v](formal/Language.v#L77). Rocq, аудит предпосылок и независимая проверка. |
| [VII-L01-04](drafts/Language.v.in#L67) | `finite_horizon` | [VII-L01-02](drafts/Language.v.in#L60) | VERIFIED | [`e9f0190` · Language.v](formal/Language.v#L132). Rocq, аудит предпосылок и независимая проверка. |
| [VII-L01-05](drafts/Language.v.in#L70) | `table_formula` | — | VERIFIED | [`e9f0190` · Language.v](formal/Language.v#L194). Rocq, аудит предпосылок и независимая проверка. |
| [VII-L01-06](drafts/Language.v.in#L75) | `schedule_bounds` | — | VERIFIED | [`e9f0190` · Language.v](formal/Language.v#L201). Rocq, аудит предпосылок и независимая проверка. |
| [VII-L01-07](drafts/Language.v.in#L79) | `replace_correct` | [VII-L01-02](drafts/Language.v.in#L60) [VII-L01-03](drafts/Language.v.in#L64) | VERIFIED | [`e9f0190` · Language.v](formal/Language.v#L229). Rocq, аудит предпосылок и независимая проверка. |

## L00 · Уровни и относительные предикаты

[Semantics.v.in](drafts/Semantics.v.in). Импорты главы — Language.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [L00-SPEC](drafts/Semantics.v.in) | Определения классов, относительных покрытий и образа | типы импортов | VERIFIED | [`e9f0190` · Semantics.v](formal/Semantics.v). Определения приняты Rocq. |

## L02 · Характеризации и случаи совпадения

[Levels.v.in](drafts/Levels.v.in). Импорты главы — Semantics.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-L02-01](drafts/Levels.v.in#L6) | `t01_finite` | [VII-L01-05](drafts/Language.v.in#L70) [VII-L01-04](drafts/Language.v.in#L67) | VERIFIED | [`e9f0190` · Levels.v](formal/Levels.v#L32). Rocq, аудит предпосылок и независимая проверка. |
| [VII-L02-02](drafts/Levels.v.in#L11) | `t01_local` | — | VERIFIED | [`e9f0190` · Levels.v](formal/Levels.v#L49). Rocq, аудит предпосылок и независимая проверка. |
| [VII-L02-03](drafts/Levels.v.in#L15) | `stable_delta` | [VII-L01-04](drafts/Language.v.in#L67) | VERIFIED | [`e9f0190` · Levels.v](formal/Levels.v#L60). Rocq, аудит предпосылок и независимая проверка. |
| [VII-L02-04](drafts/Levels.v.in#L21) | `delta_stable` | [VII-L01-05](drafts/Language.v.in#L70) | VERIFIED | [`e9f0190` · Levels.v](formal/Levels.v#L102). Rocq, аудит предпосылок и независимая проверка. |
| [VII-L02-05](drafts/Levels.v.in#L27) | `t01_stable` | [VII-L02-03](drafts/Levels.v.in#L15) [VII-L02-04](drafts/Levels.v.in#L21) | VERIFIED | [`e9f0190` · Levels.v](formal/Levels.v#L151). Rocq, аудит предпосылок и независимая проверка. |
| [VII-L02-06](drafts/Levels.v.in#L31) | `t01_full` | — | VERIFIED | [`e9f0190` · Levels.v](formal/Levels.v#L157). Rocq, аудит предпосылок и независимая проверка. |
| [VII-L02-07](drafts/Levels.v.in#L37) | `t01_chain` | [VII-L01-04](drafts/Language.v.in#L67) [VII-L02-02](drafts/Levels.v.in#L11) [VII-L02-05](drafts/Levels.v.in#L27) | VERIFIED | [`e9f0190` · Levels.v](formal/Levels.v#L184). Rocq, аудит предпосылок и независимая проверка. |
| [VII-L02-08](drafts/Levels.v.in#L42) | `compact_full_stream` | — | VERIFIED | [`e9f0190` · Levels.v](formal/Levels.v#L217). Rocq, аудит предпосылок и независимая проверка. |
| [VII-L02-09](drafts/Levels.v.in#L47) | `compact_local_table` | [VII-L01-05](drafts/Language.v.in#L70) | VERIFIED | [`e9f0190` · Levels.v](formal/Levels.v#L248). Rocq, аудит предпосылок и независимая проверка. |
| [VII-L02-10](drafts/Levels.v.in#L55) | `t02_compact` | [VII-L02-09](drafts/Levels.v.in#L47) [VII-L01-04](drafts/Language.v.in#L67) | VERIFIED | [`e9f0190` · Levels.v](formal/Levels.v#L274). Rocq, аудит предпосылок и независимая проверка. |
| [VII-L02-11](drafts/Levels.v.in#L59) | `t02_countable` | [VII-L02-05](drafts/Levels.v.in#L27) [VII-L02-06](drafts/Levels.v.in#L31) | VERIFIED | [`e9f0190` · Levels.v](formal/Levels.v#L293). Rocq, аудит предпосылок и независимая проверка. |
| [VII-L02-12](drafts/Levels.v.in#L64) | `t02_finite_image` | [VII-L01-05](drafts/Language.v.in#L70) [VII-L02-06](drafts/Levels.v.in#L31) | VERIFIED | [`e9f0190` · Levels.v](formal/Levels.v#L331). Rocq, аудит предпосылок и независимая проверка. |

## E01 · Расширение и критерий T05

[Extension.v.in](drafts/Extension.v.in). Импорты главы — Levels.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-E01-01](drafts/Extension.v.in#L14) | `realized_lift` | — | VERIFIED | [`e9f0190` · Extension.v](formal/Extension.v#L15). Rocq, аудит предпосылок и независимая проверка. |
| [VII-E01-02](drafts/Extension.v.in#L20) | `open_is_stable` | [VII-L01-05](drafts/Language.v.in#L70) | VERIFIED | [`e9f0190` · Extension.v](formal/Extension.v#L35). Rocq, аудит предпосылок и независимая проверка. |
| [VII-E01-03](drafts/Extension.v.in#L24) | `pull_closed_sigma` | [VII-L02-03](drafts/Levels.v.in#L15) | VERIFIED | [`e9f0190` · Extension.v](formal/Extension.v#L70). Rocq, аудит предпосылок и независимая проверка. |
| [VII-E01-04](drafts/Extension.v.in#L28) | `pull_delta_delta` | [VII-E01-03](drafts/Extension.v.in#L24) | VERIFIED | [`e9f0190` · Extension.v](formal/Extension.v#L93). Rocq, аудит предпосылок и независимая проверка. |
| [VII-E01-05](drafts/Extension.v.in#L36) | `open_image_descent` | — | VERIFIED | [`e9f0190` · Extension.v](formal/Extension.v#L109). Rocq, аудит предпосылок и независимая проверка. |
| [VII-E01-06](drafts/Extension.v.in#L41) | `delta_image_descent` | [VII-E01-05](drafts/Extension.v.in#L36) | VERIFIED | [`e9f0190` · Extension.v](formal/Extension.v#L180). Rocq, аудит предпосылок и независимая проверка. |
| [VII-E01-07](drafts/Extension.v.in#L47) | `delta_image_pull` | — | VERIFIED | [`e9f0190` · Extension.v](formal/Extension.v#L207). Rocq, аудит предпосылок и независимая проверка. |
| [VII-E01-08](drafts/Extension.v.in#L51) | `pull_profile_equiv` | [VII-E01-01](drafts/Extension.v.in#L14) [VII-E01-05](drafts/Extension.v.in#L36) [VII-E01-06](drafts/Extension.v.in#L41) [VII-E01-07](drafts/Extension.v.in#L47) [VII-L02-05](drafts/Levels.v.in#L27) [VII-L02-07](drafts/Levels.v.in#L37) | VERIFIED | [`e9f0190` · Extension.v](formal/Extension.v#L241). Rocq, аудит предпосылок и независимая проверка. |
| [VII-E01-09](drafts/Extension.v.in#L58) | `t05_open` | [VII-E01-02](drafts/Extension.v.in#L20) [VII-E01-04](drafts/Extension.v.in#L28) [VII-L02-05](drafts/Levels.v.in#L27) [VII-L01-01](drafts/Language.v.in#L56) [VII-L01-03](drafts/Language.v.in#L64) | VERIFIED | [`e9f0190` · Extension.v](formal/Extension.v#L271). Rocq, аудит предпосылок и независимая проверка. |
| [VII-E01-10](drafts/Extension.v.in#L62) | `t05_graph` | [VII-E01-09](drafts/Extension.v.in#L58) [VII-E01-08](drafts/Extension.v.in#L51) | VERIFIED | [`e9f0190` · Extension.v](formal/Extension.v#L281). Rocq, аудит предпосылок и независимая проверка. |
| [VII-E01-11](drafts/Extension.v.in#L66) | `t04_finite` | [VII-L01-03](drafts/Language.v.in#L64) [VII-L01-01](drafts/Language.v.in#L56) [VII-L01-07](drafts/Language.v.in#L79) | VERIFIED | [`e9f0190` · Extension.v](formal/Extension.v#L309). Rocq, аудит предпосылок и независимая проверка. |
| [VII-E01-12](drafts/Extension.v.in#L70) | `t04_local` | [VII-L01-01](drafts/Language.v.in#L56) | VERIFIED | [`e9f0190` · Extension.v](formal/Extension.v#L330). Rocq, аудит предпосылок и независимая проверка. |
| [VII-E01-13](drafts/Extension.v.in#L74) | `t04_det` | [VII-L01-01](drafts/Language.v.in#L56) | VERIFIED | [`e9f0190` · Extension.v](formal/Extension.v#L352). Rocq, аудит предпосылок и независимая проверка. |
| [VII-E01-14](drafts/Extension.v.in#L78) | `t04_target` | [VII-L01-01](drafts/Language.v.in#L56) | VERIFIED | [`e9f0190` · Extension.v](formal/Extension.v#L363). Rocq, аудит предпосылок и независимая проверка. |
| [VII-E01-15](drafts/Extension.v.in#L82) | `t04_old_truth` | [VII-L01-03](drafts/Language.v.in#L64) [VII-L01-01](drafts/Language.v.in#L56) | VERIFIED | [`e9f0190` · Extension.v](formal/Extension.v#L381). Rocq, аудит предпосылок и независимая проверка. |
| [VII-E01-16](drafts/Extension.v.in#L89) | `old_consequence` | [VII-E01-15](drafts/Extension.v.in#L82) | VERIFIED | [`e9f0190` · Extension.v](formal/Extension.v#L390). Rocq, аудит предпосылок и независимая проверка. |
| [VII-E01-17](drafts/Extension.v.in#L95) | `actual_read` | — | VERIFIED | [`e9f0190` · Extension.v](formal/Extension.v#L402). Rocq, аудит предпосылок и независимая проверка. |
| [VII-E01-18](drafts/Extension.v.in#L101) | `t06_finite_extension` | [VII-L01-07](drafts/Language.v.in#L79) [VII-E01-15](drafts/Extension.v.in#L82) [VII-L01-01](drafts/Language.v.in#L56) | VERIFIED | [`e9f0190` · Extension.v](formal/Extension.v#L410). Rocq, аудит предпосылок и независимая проверка. |
| [VII-E01-19](drafts/Extension.v.in#L109) | `all_four` | [VII-E01-11](drafts/Extension.v.in#L66) [VII-E01-12](drafts/Extension.v.in#L70) [VII-E01-13](drafts/Extension.v.in#L74) [VII-L01-07](drafts/Language.v.in#L79) [VII-E01-15](drafts/Extension.v.in#L82) | VERIFIED | [`e9f0190` · Extension.v](formal/Extension.v#L434). Rocq, аудит предпосылок и независимая проверка. |

## J01 · Треугольная подстановка T07

[Substitution.v.in](drafts/Substitution.v.in). Импорты главы — Semantics.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-J01-01](drafts/Substitution.v.in#L11) | `t07_stage` | [VII-L01-06](drafts/Language.v.in#L75) [VII-L01-07](drafts/Language.v.in#L79) | VERIFIED | [`e9f0190` · Substitution.v](formal/Substitution.v#L11). Rocq, аудит предпосылок и независимая проверка. |
| [VII-J01-02](drafts/Substitution.v.in#L18) | `t07_joint_preserves` | [VII-J01-01](drafts/Substitution.v.in#L11) [VII-L01-03](drafts/Language.v.in#L64) [VII-L01-01](drafts/Language.v.in#L56) | VERIFIED | [`e9f0190` · Substitution.v](formal/Substitution.v#L35). Rocq, аудит предпосылок и независимая проверка. |
| [VII-J01-03](drafts/Substitution.v.in#L22) | `joint_implies_saturated` | [VII-L01-02](drafts/Language.v.in#L60) | VERIFIED | [`e9f0190` · Substitution.v](formal/Substitution.v#L44). Rocq, аудит предпосылок и независимая проверка. |

## J02 · Замкнутые части и полные потоки T08

[JointApprox.v.in](drafts/JointApprox.v.in). Импорты главы — Substitution, Levels.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-J02-01](drafts/JointApprox.v.in#L17) | `coherent_closed` | [VII-L01-04](drafts/Language.v.in#L67) | VERIFIED | [`e9f0190` · JointApprox.v](formal/JointApprox.v#L29). Rocq, аудит предпосылок и независимая проверка. |
| [VII-J02-02](drafts/JointApprox.v.in#L22) | `coherent_exact` | — | VERIFIED | [`e9f0190` · JointApprox.v](formal/JointApprox.v#L48). Rocq, аудит предпосылок и независимая проверка. |
| [VII-J02-03](drafts/JointApprox.v.in#L27) | `joint_cover` | [VII-J02-01](drafts/JointApprox.v.in#L17) [VII-J02-02](drafts/JointApprox.v.in#L22) | VERIFIED | [`e9f0190` · JointApprox.v](formal/JointApprox.v#L59). Rocq, аудит предпосылок и независимая проверка. |
| [VII-J02-04](drafts/JointApprox.v.in#L30) | `cover_joint` | — | VERIFIED | [`e9f0190` · JointApprox.v](formal/JointApprox.v#L71). Rocq, аудит предпосылок и независимая проверка. |
| [VII-J02-05](drafts/JointApprox.v.in#L35) | `joint_ambient` | [VII-L01-04](drafts/Language.v.in#L67) | VERIFIED | [`e9f0190` · JointApprox.v](formal/JointApprox.v#L81). Rocq, аудит предпосылок и независимая проверка. |
| [VII-J02-06](drafts/JointApprox.v.in#L39) | `ambient_joint` | [VII-L02-08](drafts/Levels.v.in#L42) [VII-L02-09](drafts/Levels.v.in#L47) | VERIFIED | [`e9f0190` · JointApprox.v](formal/JointApprox.v#L89). Rocq, аудит предпосылок и независимая проверка. |
| [VII-J02-07](drafts/JointApprox.v.in#L48) | `uniform_piece` | [VII-L01-04](drafts/Language.v.in#L67) [VII-L01-05](drafts/Language.v.in#L70) | VERIFIED | [`e9f0190` · JointApprox.v](formal/JointApprox.v#L108). Rocq, аудит предпосылок и независимая проверка. |
| [VII-J02-08](drafts/JointApprox.v.in#L55) | `t08_three_forms` | [VII-J02-03](drafts/JointApprox.v.in#L27) [VII-J02-04](drafts/JointApprox.v.in#L30) [VII-J02-05](drafts/JointApprox.v.in#L35) [VII-J02-06](drafts/JointApprox.v.in#L39) | VERIFIED | [`e9f0190` · JointApprox.v](formal/JointApprox.v#L128). Rocq, аудит предпосылок и независимая проверка. |

## K00 · Условия внешней декомпозиции

[DescriptiveSpec.v.in](drafts/DescriptiveSpec.v.in). Импорты главы — Semantics.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [K00-SPEC](drafts/DescriptiveSpec.v.in) | Контракт JRcompact, Pieces и локальный DepChoice | типы импортов | VERIFIED | [`e9f0190` · DescriptiveSpec.v](formal/DescriptiveSpec.v). Определения приняты Rocq. |

## K01 · Склейка и условная T09

[CompactBridge.v.in](drafts/CompactBridge.v.in). Импорты главы — JointApprox, DescriptiveSpec, Extension.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-K01-01](drafts/CompactBridge.v.in#L6) | `compact_closed_piece` | — | VERIFIED | [`e9f0190` · CompactBridge.v](formal/CompactBridge.v#L7). Rocq, аудит предпосылок и независимая проверка. |
| [VII-K01-02](drafts/CompactBridge.v.in#L14) | `restrict_delta` | — | VERIFIED | [`e9f0190` · CompactBridge.v](formal/CompactBridge.v#L34). Rocq, аудит предпосылок и независимая проверка. |
| [VII-K01-03](drafts/CompactBridge.v.in#L18) | `glue_compact_pair` | [VII-K01-01](drafts/CompactBridge.v.in#L6) | VERIFIED | [`e9f0190` · CompactBridge.v](formal/CompactBridge.v#L46). Rocq, аудит предпосылок и независимая проверка. |
| [VII-K01-04](drafts/CompactBridge.v.in#L26) | `flatten_pieces` | [VII-K01-03](drafts/CompactBridge.v.in#L18) [VII-K01-01](drafts/CompactBridge.v.in#L6) [VII-L02-09](drafts/Levels.v.in#L47) | VERIFIED | [`e9f0190` · CompactBridge.v](formal/CompactBridge.v#L72). Rocq, аудит предпосылок и независимая проверка. |
| [VII-K01-05](drafts/CompactBridge.v.in#L37) | `jr_to_finite_cover` | [VII-K01-02](drafts/CompactBridge.v.in#L14) [VII-K01-01](drafts/CompactBridge.v.in#L6) [VII-K01-04](drafts/CompactBridge.v.in#L26) | VERIFIED | [`e9f0190` · CompactBridge.v](formal/CompactBridge.v#L103). Rocq, аудит предпосылок и независимая проверка. |
| [VII-K01-06](drafts/CompactBridge.v.in#L44) | `t09_conditional` | [VII-E01-10](drafts/Extension.v.in#L62) [VII-K01-05](drafts/CompactBridge.v.in#L37) [VII-J02-04](drafts/JointApprox.v.in#L30) [VII-J01-02](drafts/Substitution.v.in#L18) | VERIFIED | [`e9f0190` · CompactBridge.v](formal/CompactBridge.v#L128). Rocq, аудит предпосылок и независимая проверка. |

## M01 · Потоки, хвосты и контрмодель C07

[Streams.v.in](drafts/Streams.v.in). Импорты главы — JointApprox.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-M01-01](drafts/Streams.v.in#L12) | `c01_first_gap` | [VII-L01-04](drafts/Language.v.in#L67) | VERIFIED | [`e9f0190` · Streams.v](formal/Streams.v#L44). Rocq, аудит предпосылок и независимая проверка. |
| [VII-M01-02](drafts/Streams.v.in#L17) | `c02_event` | `any_one_spec`, `c02_not_local` | VERIFIED (уточнённый профиль) | [`9488d7a` · `SURKVII.C02.c02_event_with_lpo`](formal/C02.v#L38). Автор утвердил локальный `stream_LPO`. [Историческая сигнатура эквивалентна LPO](formal/C02.v#L42). |
| [VII-M01-03](drafts/Streams.v.in#L20) | `late_zero_stage` | — | VERIFIED | [`e9f0190` · Streams.v](formal/Streams.v#L111). Rocq, аудит предпосылок и независимая проверка. |
| [VII-M01-04](drafts/Streams.v.in#L25) | `c03_inf` | [VII-M01-03](drafts/Streams.v.in#L20) [VII-L01-04](drafts/Language.v.in#L67) | VERIFIED | [`e9f0190` · Streams.v](formal/Streams.v#L149). Rocq, аудит предпосылок и независимая проверка. |
| [VII-M01-05](drafts/Streams.v.in#L32) | `c05_tails` | [VII-M01-04](drafts/Streams.v.in#L25) [VII-L01-01](drafts/Language.v.in#L56) [VII-L01-05](drafts/Language.v.in#L70) | VERIFIED | [`e9f0190` · Streams.v](formal/Streams.v#L198). Rocq, аудит предпосылок и независимая проверка. |
| [VII-M01-06](drafts/Streams.v.in#L37) | `c06_moving` | — | VERIFIED | [`e9f0190` · Streams.v](formal/Streams.v#L217). Rocq, аудит предпосылок и независимая проверка. |
| [VII-M01-07](drafts/Streams.v.in#L50) | `gap_image` | — | VERIFIED | [`e9f0190` · Streams.v](formal/Streams.v#L290). Rocq, аудит предпосылок и независимая проверка. |
| [VII-M01-08](drafts/Streams.v.in#L55) | `gap_local` | — | VERIFIED | [`e9f0190` · Streams.v](formal/Streams.v#L331). Rocq, аудит предпосылок и независимая проверка. |
| [VII-M01-09](drafts/Streams.v.in#L59) | `local_family_stable` | [VII-L02-05](drafts/Levels.v.in#L27) [VII-L01-01](drafts/Language.v.in#L56) [VII-L01-03](drafts/Language.v.in#L64) | VERIFIED | [`e9f0190` · Streams.v](formal/Streams.v#L338). Rocq, аудит предпосылок и независимая проверка. |
| [VII-M01-10](drafts/Streams.v.in#L66) | `cylinder_in_closed_cover` | [VII-M01-07](drafts/Streams.v.in#L50) | VERIFIED | [`e9f0190` · Streams.v](formal/Streams.v#L373). Rocq, аудит предпосылок и независимая проверка. |
| [VII-M01-11](drafts/Streams.v.in#L76) | `next_parity_escape` | [VII-L01-04](drafts/Language.v.in#L67) | VERIFIED | [`e9f0190` · Streams.v](formal/Streams.v#L500). Rocq, аудит предпосылок и независимая проверка. |
| [VII-M01-12](drafts/Streams.v.in#L84) | `c07_preserves_no_joint` | [VII-M01-08](drafts/Streams.v.in#L55) [VII-M01-09](drafts/Streams.v.in#L59) [VII-J02-03](drafts/JointApprox.v.in#L27) [VII-M01-10](drafts/Streams.v.in#L66) [VII-M01-11](drafts/Streams.v.in#L76) | VERIFIED | [`e9f0190` · Streams.v](formal/Streams.v#L526). Rocq, аудит предпосылок и независимая проверка. |
| [VII-M01-13](drafts/Streams.v.in#L91) | `c07_not_sigma_compact` | [VII-M01-08](drafts/Streams.v.in#L55) [VII-M01-07](drafts/Streams.v.in#L50) [VII-L02-09](drafts/Levels.v.in#L47) [VII-M01-10](drafts/Streams.v.in#L66) [VII-M01-11](drafts/Streams.v.in#L76) | VERIFIED | [`e9f0190` · Streams.v](formal/Streams.v#L540). Rocq, аудит предпосылок и независимая проверка. |
| [VII-M01-14](drafts/Streams.v.in#L98) | `c05_open_witness` | [VII-M01-04](drafts/Streams.v.in#L25) [VII-M01-05](drafts/Streams.v.in#L32) [VII-J01-02](drafts/Substitution.v.in#L18) [VII-L01-01](drafts/Language.v.in#L56) | VERIFIED | [`e9f0190` · Streams.v](formal/Streams.v#L586). Rocq, аудит предпосылок и независимая проверка. |

## M04 · Разрывы на общей модели и кванторы

[Boundaries.v.in](drafts/Boundaries.v.in). Импорты главы — Streams.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-M04-01](drafts/Boundaries.v.in#L14) | `t02_three_strict` | [VII-M01-01](drafts/Streams.v.in#L12) [VII-M01-02](drafts/Streams.v.in#L17) [VII-M01-04](drafts/Streams.v.in#L25) [VII-L01-03](drafts/Language.v.in#L64) | VERIFIED | [`e9f0190` · Boundaries.v](formal/Boundaries.v#L34). Rocq, аудит предпосылок и независимая проверка. |
| [VII-M04-02](drafts/Boundaries.v.in#L22) | `t03_witness` | — | VERIFIED | [`e9f0190` · Boundaries.v](formal/Boundaries.v#L70). Rocq, аудит предпосылок и независимая проверка. |
| [VII-M04-03](drafts/Boundaries.v.in#L28) | `t03_class` | — | VERIFIED | [`e9f0190` · Boundaries.v](formal/Boundaries.v#L85). Rocq, аудит предпосылок и независимая проверка. |
| [VII-M04-04](drafts/Boundaries.v.in#L32) | `t03_union` | — | VERIFIED | [`e9f0190` · Boundaries.v](formal/Boundaries.v#L91). Rocq, аудит предпосылок и независимая проверка. |
| [VII-M04-05](drafts/Boundaries.v.in#L40) | `c04_swap_quantifiers` | — | VERIFIED | [`e9f0190` · Boundaries.v](formal/Boundaries.v#L108). Rocq, аудит предпосылок и независимая проверка. |
| [VII-M04-06](drafts/Boundaries.v.in#L45) | `t03_cardinal` | — | VERIFIED | [`e9f0190` · Boundaries.v](formal/Boundaries.v#L121). Rocq, аудит предпосылок и независимая проверка. |
| [VII-M04-07](drafts/Boundaries.v.in#L50) | `particular_question` | [VII-L01-01](drafts/Language.v.in#L56) | VERIFIED | [`e9f0190` · Boundaries.v](formal/Boundaries.v#L128). Rocq, аудит предпосылок и независимая проверка. |
| [VII-M04-08](drafts/Boundaries.v.in#L58) | `t03_adaptive` | — | VERIFIED | [`e9f0190` · Boundaries.v](formal/Boundaries.v#L139). Rocq, аудит предпосылок и независимая проверка. |
| [VII-M04-09](drafts/Boundaries.v.in#L65) | `t03_many_targets` | [VII-L02-06](drafts/Levels.v.in#L31) | VERIFIED | [`e9f0190` · Boundaries.v](formal/Boundaries.v#L160). Rocq, аудит предпосылок и независимая проверка. |
| [VII-M04-10](drafts/Boundaries.v.in#L71) | `hidden_bit_shared` | [VII-M04-03](drafts/Boundaries.v.in#L28) | VERIFIED | [`e9f0190` · Boundaries.v](formal/Boundaries.v#L178). Rocq, аудит предпосылок и независимая проверка. |
| [VII-M04-11](drafts/Boundaries.v.in#L76) | `t03_separate_pair` | — | VERIFIED | [`e9f0190` · Boundaries.v](formal/Boundaries.v#L186). Rocq, аудит предпосылок и независимая проверка. |

## R01 · Бюджет запросов

[Resources.v.in](drafts/Resources.v.in). Импорты главы — Substitution.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-R01-01](drafts/Resources.v.in#L13) | `tree_trace_local` | — | VERIFIED | [`e9f0190` · Resources.v](formal/Resources.v#L14). Rocq, аудит предпосылок и независимая проверка. |
| [VII-R01-02](drafts/Resources.v.in#L17) | `c08_parity_queries` | [VII-R01-01](drafts/Resources.v.in#L13) [VII-L01-01](drafts/Language.v.in#L56) [VII-L01-03](drafts/Language.v.in#L64) | VERIFIED | [`e9f0190` · Resources.v](formal/Resources.v#L94). Rocq, аудит предпосылок и независимая проверка. |
| [VII-R01-03](drafts/Resources.v.in#L34) | `support_covers` | — | VERIFIED | [`e9f0190` · Resources.v](formal/Resources.v#L134). Rocq, аудит предпосылок и независимая проверка. |
| [VII-R01-04](drafts/Resources.v.in#L39) | `t10_query_budget` | [VII-R01-03](drafts/Resources.v.in#L34) | VERIFIED | [`e9f0190` · Resources.v](formal/Resources.v#L146). Rocq, аудит предпосылок и независимая проверка. |
| [VII-R01-05](drafts/Resources.v.in#L50) | `c09_budget` | [VII-L01-02](drafts/Language.v.in#L60) | VERIFIED | [`e9f0190` · Resources.v](formal/Resources.v#L171). Rocq, аудит предпосылок и независимая проверка. |
| [VII-R01-06](drafts/Resources.v.in#L61) | `c08_finite_queries` | [VII-R01-01](drafts/Resources.v.in#L13) [VII-R01-02](drafts/Resources.v.in#L17) | VERIFIED | [`e9f0190` · Resources.v](formal/Resources.v#L211). Rocq, аудит предпосылок и независимая проверка. |

## A01 · Коды программ, оракул и скачок

[MachineModel.v.in](drafts/MachineModel.v.in). Импорты главы — Semantics.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-A01-01](drafts/MachineModel.v.in#L13) | `pair_codec` | — | VERIFIED | [`e9f0190` · MachineModel.v](formal/MachineModel.v#L34). Rocq, аудит предпосылок и независимая проверка. |
| [VII-A01-02](drafts/MachineModel.v.in#L33) | `code_roundtrip` | [VII-A01-01](drafts/MachineModel.v.in#L13) | VERIFIED | [`e9f0190` · MachineModel.v](formal/MachineModel.v#L96). Rocq, аудит предпосылок и независимая проверка. |
| [VII-A01-03](drafts/MachineModel.v.in#L43) | `instruction_code` | [VII-A01-01](drafts/MachineModel.v.in#L13) | VERIFIED | [`e9f0190` · MachineModel.v](formal/MachineModel.v#L108). Rocq, аудит предпосылок и независимая проверка. |

## A02 · Эффективный перевод и условные следствия

[Machine.v.in](drafts/Machine.v.in). Импорты главы — MachineModel, Substitution.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-A02-01](drafts/Machine.v.in#L5) | `simulation_compiler` | `r_call_empty`, `r_fold_code`, `width_valid`, `guard_on_formula` | VERIFIED | [`9488d7a` · Effective.v](formal/Effective.v#L53). Компилятор выдаёт точный код `simulate` с защитой чтений матрицы вне треугольника. |
| [VII-A02-02](drafts/Machine.v.in#L13) | `old_syntax_compiler` | `r_call_empty`, `syntax_rules`, `fold_code_valid` | VERIFIED | [`9488d7a` · Effective.v](formal/Effective.v#L9). Построен индекс подстановки старых переменных. |
| [VII-A02-03](drafts/Machine.v.in#L17) | `t10_effective` | A02-01, A02-02, `t07_stage`, `eval_old` | VERIFIED | [`9488d7a` · Effective.v](formal/Effective.v#L66). Оба перевода генераторов сохраняют стабилизацию. |
| [VII-A02-04](drafts/Machine.v.in#L21) | `t11_singletons` | `eval_rules`, `singleton_generator`, `singleton_limits`, `singleton_local` | VERIFIED | [`9488d7a` · Effective.v](formal/Effective.v#L118). Построены индексы вычисления формулы и генерации одноточечной дизъюнкции. |
| [VII-A02-05](drafts/Machine.v.in#L27) | `c10_conditional` | A02-04, `haltset_reduces_self`, `jump2_not_reduces`, `haltset_not_decidable` | VERIFIED | [`9488d7a` · Effective.v](formal/Effective.v#L129). Две границы выведены из локальных контрактов исходного типа. |
| [VII-A02-06](drafts/Machine.v.in#L36) | `t11_shoenfield_conditional` | A02-04, локальный аргумент `ShoenfieldLimit` | VERIFIED | [`9488d7a` · Effective.v](formal/Effective.v#L140). Составлены эквивалентности для каждого P. |
| [VII-A02-07](drafts/Machine.v.in#L40) | `c10_no_computable_modulus` | `r_z`, `r_call_empty`, `haltset_not_decidable` | VERIFIED | [`9488d7a` · Effective.v](formal/Effective.v#L143). Индекс точного декодера вычисляет `z (m e) e`. Аргумент `JumpSeparation` закрывается доказательством XSH-10. |

## XJR · Самостоятельная теорема Джейна — Роджерса в нужном профиле

[ExternalJR.v.in](drafts/ExternalJR.v.in). Импорты главы — DescriptiveSpec.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-XJR-01](drafts/ExternalJR.v.in#L7) | `fin_not_delta` | — | VERIFIED | [`e9f0190` · ExternalJR.v](formal/ExternalJR.v#L7). Rocq, аудит предпосылок и независимая проверка. |
| [VII-XJR-02](drafts/ExternalJR.v.in#L13) | `reduced_delta` | — | VERIFIED | [`e9f0190` · ExternalJR.v](formal/ExternalJR.v#L24). Rocq, аудит предпосылок и независимая проверка. |
| [VII-XJR-03](drafts/ExternalJR.v.in#L18) | `jr_bad_reduction` | — | VERIFIED | [`e9f0190` · ExternalJR.v](formal/ExternalJR.v#L229). Rocq, аудит предпосылок и независимая проверка. |
| [VII-XJR-04](drafts/ExternalJR.v.in#L33) | `jr_compact_independent` | [VII-XJR-01](drafts/ExternalJR.v.in#L7) [VII-XJR-02](drafts/ExternalJR.v.in#L13) [VII-XJR-03](drafts/ExternalJR.v.in#L18) | VERIFIED | [`e9f0190` · ExternalJR.v](formal/ExternalJR.v#L302). Rocq, аудит предпосылок и независимая проверка. |

## XSH · Самостоятельная лемма Шёнфилда и строгость скачка

[ExternalShoenfield.v.in](drafts/ExternalShoenfield.v.in). Импорты главы — MachineModel.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-XSH-01](drafts/ExternalShoenfield.v.in#L7) | `fuel_monotone` | — | VERIFIED | [`e9f0190` · MachineTrace.v](formal/MachineTrace.v#L13). Rocq, аудит предпосылок и независимая проверка. |
| [VII-XSH-02](drafts/ExternalShoenfield.v.in#L11) | `oracle_run_ext` | — | VERIFIED | [`e9f0190` · MachineTrace.v](formal/MachineTrace.v#L26). Rocq, аудит предпосылок и независимая проверка. |
| [VII-XSH-03](drafts/ExternalShoenfield.v.in#L14) | `finite_oracle_trace` | — | VERIFIED | [`e9f0190` · MachineTrace.v](formal/MachineTrace.v#L43). Rocq, аудит предпосылок и независимая проверка. |
| [VII-XSH-04](drafts/ExternalShoenfield.v.in#L22) | `finite_halting_approx` | [VII-XSH-01](drafts/ExternalShoenfield.v.in#L7) | VERIFIED | [`e9f0190` · MachineTrace.v](formal/MachineTrace.v#L59). Rocq, аудит предпосылок и независимая проверка. |
| [VII-XSH-05](drafts/ExternalShoenfield.v.in#L27) | `parameterized_change_search` | `search_forward`, `search_sound`, `r_spec`, `special_run_iff` | VERIFIED | [`9488d7a` · Limit.v](formal/Limit.v#L13). Построен генератор индексов. Проверены оба направления остановки на собственном входе. |
| [VII-XSH-06](drafts/ExternalShoenfield.v.in#L36) | `limit_to_halting_oracle` | XSH-05, `r_until`, `r_ask`, `r_z`, `named_haltset` | VERIFIED | [`9488d7a` · Limit.v](formal/Limit.v#L68). Первый отрицательный ответ оракула об изменении даёт окончательный бит. |
| [VII-XSH-07](drafts/ExternalShoenfield.v.in#L44) | `halting_oracle_to_limit` | `r_bounded`, `r_stage`, `bounded_oracle_converges` | VERIFIED | [`9488d7a` · Limit.v](formal/Limit.v#L59). Единый индекс двойной ограниченной симуляции работает для произвольных кода, стадии и входа. |
| [VII-XSH-08](drafts/ExternalShoenfield.v.in#L52) | `shoenfield_independent` | XSH-06, XSH-07 | VERIFIED | [`9488d7a` · Limit.v](formal/Limit.v#L96). Оба направления леммы Шёнфилда доказаны на фиксированной машине. |
| [VII-XSH-09](drafts/ExternalShoenfield.v.in#L55) | `diagonal_wrapper` | [VII-A01-03](drafts/MachineModel.v.in#L43) | VERIFIED | [`e9f0190` · Jump.v](formal/Jump.v#L232). Rocq, аудит предпосылок и независимая проверка. |
| [VII-XSH-10](drafts/ExternalShoenfield.v.in#L61) | `jump_strict_independent` | [VII-XSH-09](drafts/ExternalShoenfield.v.in#L55) [VII-XSH-01](drafts/ExternalShoenfield.v.in#L7) | VERIFIED | [`e9f0190` · Jump.v](formal/Jump.v#L244). Rocq, аудит предпосылок и независимая проверка. |

## B01 · Представление, структура, будущие тесты и циклы

[Representation.v.in](drafts/Representation.v.in). Импорты главы — Levels.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-B01-01](drafts/Representation.v.in#L9) | `t12_pullback` | [VII-L01-02](drafts/Language.v.in#L60) | VERIFIED | [`e9f0190` · Representation.v](formal/Representation.v#L10). Rocq, аудит предпосылок и независимая проверка. |
| [VII-B01-02](drafts/Representation.v.in#L21) | `c11_structure` | — | VERIFIED | [`e9f0190` · Representation.v](formal/Representation.v#L47). Rocq, аудит предпосылок и независимая проверка. |
| [VII-B01-03](drafts/Representation.v.in#L35) | `c12_future` | — | VERIFIED | [`e9f0190` · Representation.v](formal/Representation.v#L67). Rocq, аудит предпосылок и независимая проверка. |
| [VII-B01-04](drafts/Representation.v.in#L50) | `c13_cycle` | [VII-L01-05](drafts/Language.v.in#L70) [VII-L02-07](drafts/Levels.v.in#L37) | VERIFIED | [`e9f0190` · Representation.v](formal/Representation.v#L95). Rocq, аудит предпосылок и независимая проверка. |

## AS01 · Сборка после проверки внешних результатов

[ExternalAssembly.v.in](drafts/ExternalAssembly.v.in). Импорты главы — CompactBridge, Machine, ExternalJR, ExternalShoenfield.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-AS01-01](drafts/ExternalAssembly.v.in#L5) | `t09_with_verified_jr` | [VII-K01-06](drafts/CompactBridge.v.in#L44) [VII-XJR-04](drafts/ExternalJR.v.in#L33) | VERIFIED | [`e9f0190` · ExternalAssembly.v](formal/ExternalAssembly.v#L4). Rocq, аудит предпосылок и независимая проверка. |
| [VII-AS01-02](drafts/ExternalAssembly.v.in#L12) | `c10_with_verified_jumps` | A02-05, XSH-08, `jump_strict_independent` | VERIFIED | [`9488d7a` · Assembly.v](formal/Assembly.v#L6). Оба контракта закрыты самостоятельными теоремами. Остаётся локальный `DecProp`. |

## Пакет для научного руководства и Astra

Ниже приведена историческая диагностика первого цикла.

Передача Sol после первого цикла приведена ниже как история диагностики. Ответ Astra с текущими конструкциями и статусами дан в строках выше и в [плане второго цикла](PROOF_PLAN_ROUND2.md).

<details>
<summary>Тринадцать строк на момент передачи первого цикла, 6 OPEN и 7 BLOCKED</summary>

| ID и точный тип | Задача | Зависимости первого цикла | Статус первого цикла | Диагностика Sol |
|---|---|---|---|---|
| [VII-M01-02](drafts/Streams.v.in#L17) | `c02_event` | [VII-L01-05](drafts/Language.v.in#L70) | BLOCKED | Точная сигнатура влечёт LPO. Отрицание локальности и классический верхний профиль проверены отдельно. См. пакет для автора ниже. |
| [VII-A02-01](drafts/Machine.v.in#L5) | `simulation_compiler` | [VII-A01-02](drafts/MachineModel.v.in#L33) [VII-A01-03](drafts/MachineModel.v.in#L43) [VII-L01-06](drafts/Language.v.in#L75) | OPEN | Нужна программа, которая вызывает оба генератора, декодирует формулу, строит расписание и подстановку и выдаёт код. Семантическая корректность и кодек уже доказаны. |
| [VII-A02-02](drafts/Machine.v.in#L13) | `old_syntax_compiler` | [VII-A01-02](drafts/MachineModel.v.in#L33) [VII-A01-03](drafts/MachineModel.v.in#L43) | OPEN | Нужны замыкание вычислимости при композиции и компилятор обхода кодированного дерева с заменой i на 2i. |
| [VII-A02-03](drafts/Machine.v.in#L17) | `t10_effective` | [VII-A02-01](drafts/Machine.v.in#L5) [VII-A02-02](drafts/Machine.v.in#L13) [VII-J01-01](drafts/Substitution.v.in#L11) | BLOCKED | Ожидает A02-01 и A02-02. Семантический перевод проверен в J01-01 и J01-02. |
| [VII-A02-04](drafts/Machine.v.in#L21) | `t11_singletons` | [VII-A01-02](drafts/MachineModel.v.in#L33) [VII-A01-03](drafts/MachineModel.v.in#L43) | OPEN | Проверены локальность и перенос стабилизации через одноточечную таблицу. Для эквивалентности нужны программы вычисления формулы и генерации кода конечной дизъюнкции. |
| [VII-A02-05](drafts/Machine.v.in#L27) | `c10_conditional` | [VII-A02-04](drafts/Machine.v.in#L21) [VII-A01-03](drafts/MachineModel.v.in#L43) | BLOCKED | Ожидает A02-04. Доказаны самосводимость haltset, неразрешимость haltset из JumpSeparation и несводимость jump2 к haltset из JumpSeparation. |
| [VII-A02-06](drafts/Machine.v.in#L36) | `t11_shoenfield_conditional` | [VII-A02-04](drafts/Machine.v.in#L21) | BLOCKED | Ожидает A02-04. Импликацию из ShoenfieldLimit можно собрать после точной эффективной эквивалентности. |
| [VII-A02-07](drafts/Machine.v.in#L40) | `c10_no_computable_modulus` | [VII-A01-03](drafts/MachineModel.v.in#L43) | OPEN | Нужна композиция программ для вычисления z(m(e), e), включая кодирование пары. Сверх этой композиции аргумент следует из строгости скачка. |
| [VII-XSH-05](drafts/ExternalShoenfield.v.in#L27) | `parameterized_change_search` | [VII-A01-01](drafts/MachineModel.v.in#L13) [VII-A01-03](drafts/MachineModel.v.in#L43) | OPEN | Отсутствует доказанный генератор индекса поиска следующего изменения с параметрами s,x на данном интерпретаторе. |
| [VII-XSH-06](drafts/ExternalShoenfield.v.in#L36) | `limit_to_halting_oracle` | [VII-XSH-05](drafts/ExternalShoenfield.v.in#L27) | BLOCKED | Ожидает XSH-05 и реализацию поиска стабильной стадии с запросами к оракулу haltset. |
| [VII-XSH-07](drafts/ExternalShoenfield.v.in#L44) | `halting_oracle_to_limit` | [VII-XSH-04](drafts/ExternalShoenfield.v.in#L22) [VII-XSH-03](drafts/ExternalShoenfield.v.in#L14) [VII-XSH-01](drafts/ExternalShoenfield.v.in#L7) [VII-A01-03](drafts/MachineModel.v.in#L43) | OPEN | Сходимость ограниченного приближения проверена через конечный след. Нужна одна программа для этого симулятора на коде пары. Воспроизведение ниже. |
| [VII-XSH-08](drafts/ExternalShoenfield.v.in#L52) | `shoenfield_independent` | [VII-XSH-06](drafts/ExternalShoenfield.v.in#L36) [VII-XSH-07](drafts/ExternalShoenfield.v.in#L44) | BLOCKED | Ожидает XSH-06 и XSH-07. |
| [VII-AS01-02](drafts/ExternalAssembly.v.in#L12) | `c10_with_verified_jumps` | [VII-A02-05](drafts/Machine.v.in#L27) [VII-XSH-08](drafts/ExternalShoenfield.v.in#L52) [VII-XSH-10](drafts/ExternalShoenfield.v.in#L61) | BLOCKED | Ожидает XSH-08 и A02-05. Независимая строгость скачка XSH-10 доказана. |

</details>

### VII-M01-02 · LPO в конструктивной сигнатуре C02

В обеих исторических врезках ниже восстановлен знак конъюнкции `/\` по неизменённому шаблону. Точная сигнатура из шаблона:

~~~coq
Theorem c02_event : StableQ full has_one /\ ~ LocalQ full has_one.
~~~

Контекст — [Streams.v](formal/Streams.v), определения [StableQ и settles](formal/Semantics.v). Отрицательная часть конструктивно получается из нулевого потока и потока с первой единицей за предложенным горизонтом. Для положительной части конечные дизъюнкции верны после первой единицы, если она существует, и с самого начала на нулевом потоке. Сборка двух случаев использует решение о существовании единицы. Результат [c02_requires_lpo](formal/Streams.v) показывает необходимое условие непосредственно: из свидетеля стабилизации в мире `x` берётся стадия `N`, а разбор её булева ответа доказывает `has_one x \/ ~ has_one x`. Построение произвольного другого ученика сохраняло бы эту импликацию.

В отдельной копии с уже собранной библиотекой VII в `.`:

~~~coq
(* C02Repro.v *)
From SURKVII Require Import Streams.
Theorem c02_event : StableQ full has_one /\ ~ LocalQ full has_one.
Proof.
  split; [apply c02_classical | exact c02_not_local].
  Show.
  tauto.
Qed.
~~~

~~~text
$ rocq compile -Q . SURKVII C02Repro.v
1 goal
  ============================
  DecProp
Error: Tactic failure: tauto failed.
~~~

Предлагаемый вопрос автору и Astra — допустим ли уже использованный в главе `DecProp` в точной сигнатуре C02 или предпочтительна минимальная локальная предпосылка `forall x, has_one x \/ ~ has_one x`? Для VII-T02 условие `DecProp` предусмотрено исходным типом. Классический пример C02 в этом контексте проверен. Авторский текст и шаблон C02 сохранены.

### VII-XSH-05–08 и VII-A02-01–07 · реализация программ

Точные сигнатуры приведены по ссылкам в таблицах выше. Контекст — конкретные `pack`, `instruction`, `advance`, `run` и `computes` из [MachineModel.v](formal/MachineModel.v). Для VII-XSH-07 ограниченная симуляция `stage_decision` и её предельное следствие [bounded_oracle_converges](formal/Machine.v) доказаны. Продвижение по топливу, экстенсиональность оракула, конечность следа запросов и стабилизация ответов для конечного следа проверены в [MachineTrace.v](formal/MachineTrace.v). VII-XSH-09–10 закрыты отдельным компилятором диагональной обёртки в [Jump.v](formal/Jump.v).

Минимальное воспроизведение оставшейся цели VII-XSH-07:

~~~coq
(* XSHRepro.v *)
From SURKVII Require Import Machine.
Lemma halting_oracle_to_limit : DecProp -> forall P : Pred nat,
  reduces P haltset -> limit_num P.
Proof.
  intros _D P [o [O [b [B [e E]]]]].
  exists (stage_decision e).
  split; [|exact (bounded_oracle_converges P o b e O B E)].
  Show.
Qed.
~~~

~~~text
$ rocq compile -Q . SURKVII XSHRepro.v
  ============================
  computes empty_oracle
    (fun i : nat =>
     let '(n, e0) := unpack i in bitnum (stage_decision e n e0))
Error:
 (in proof halting_oracle_to_limit): Attempt to save an incomplete proof
(there are remaining open goals).
~~~

Для VII-XSH-06 требуется поиск позднего изменения для конкретных `s,x` с машинно доказанной специализацией кода и независимостью от входа при самоприменении. Для T10–T11 требуются композиция генераторов, вычисление и перекодирование синтаксиса и конечный цикл по `e <= n`. Все эти случаи требуют предъявить индекс с отношением `run`. Тотальность функции Rocq или её ограниченного вычисления сама по себе этого не устанавливает. Предложение для Astra — декомпозировать общий компилятор на перенос регистров и переходов, композицию, кодирование конечного состояния, ограниченный универсальный шаг и специализацию параметров. Проверить, какие вспомогательные задачи можно закрыть через уже доказанную перекомпоновку в `Jump.v`. Контрпример к классическим утверждениям вычислительной линии не обнаружен.
