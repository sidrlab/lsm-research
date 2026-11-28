# SURK-VII · Реестр обязательств

Снимок передачи содержит открытые цели и отдельно две отложенные итоговые сборки. Все ID ниже указывают на строку объявления с полным типом в соответствующем шаблоне. Каждый ID также стоит перед объявлением в файле. Целевой путь после завершения — `formal/<имя модуля>.v`. Общие определения и межмодульные импорты приведены в [архитектуре](PROOF_PLAN.md). Авторские результаты сгруппированы в [VALIDATION.md](VALIDATION.md).

**Диагностика при передаче.** Статическая сверка охватывает имена, типовые объявления как текст, зависимости, маркеры и карту авторских результатов. Объявление с допуском остаётся OPEN. Две итоговые цели имеют статус BLOCKED до независимой проверки внешних результатов. Ошибки компилятора в этой передаче не диагностировались. Ни одна строка не заявлена как IMPLEMENTED или VERIFIED. При реализации указывать в строке актуальную диагностику, следующий шаг, SHA, полный тип и ссылку на проверку; для REJECTED требуется основание и решение по изменению профиля.

В графе зависимостей перечислены доказательства, существенные для предложенного пути. Доступ к определениям из импортируемых модулей подразумевается. Внешний аргумент в типе условного следствия передаётся в него локально, поэтому доказательство этого аргумента не является зависимостью условной задачи. Блокировка итоговой сборки не блокирует условный результат. Для возврата сложной задачи приложить сокращённый файл, контекст Rocq, команду, буквальное сообщение ошибки и уже испробованные шаги.


## L01 · Конечный синтаксис и таблицы

[Language.v.in](drafts/Language.v.in). Импорты главы — нет.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-L01-01](drafts/Language.v.in#L56) | `slots` | — | OPEN | Индукция по k с двумя раскрытиями slot. |
| [VII-L01-02](drafts/Language.v.in#L60) | `ev_local` | — | OPEN | Индукция по формуле, разложить вхождение в конкатенацию. |
| [VII-L01-03](drafts/Language.v.in#L64) | `ev_subst` | — | OPEN | Индукция по синтаксису, вычислить четыре конструктора и атом. |
| [VII-L01-04](drafts/Language.v.in#L67) | `finite_horizon` | [VII-L01-02](drafts/Language.v.in#L60) | OPEN | Ограничить каждый элемент vars максимумом списка map S. |
| [VII-L01-05](drafts/Language.v.in#L70) | `table_formula` | — | OPEN | Построить дизъюнкцию описаний двоичных слов длины n, включая n=0. |
| [VII-L01-06](drafts/Language.v.in#L75) | `schedule_bounds` | — | OPEN | Индукция по списку новых индексов для fold_right max. |
| [VII-L01-07](drafts/Language.v.in#L79) | `replace_correct` | [VII-L01-02](drafts/Language.v.in#L60) [VII-L01-03](drafts/Language.v.in#L64) | OPEN | Сопоставить slot каждого листа с его вхождением в newvars. |

## L00 · Уровни и относительные предикаты

[Semantics.v.in](drafts/Semantics.v.in). Импорты главы — Language.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [L00-SPEC](drafts/Semantics.v.in) | Определения классов, относительных покрытий и образа | типы импортов | OPEN | Проверить развёртки, вселенные и области предикатов в изолированной копии. |

## L02 · Характеризации и случаи совпадения

[Levels.v.in](drafts/Levels.v.in). Импорты главы — Semantics.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-L02-01](drafts/Levels.v.in#L6) | `t01_finite` | [VII-L01-05](drafts/Language.v.in#L70) [VII-L01-04](drafts/Language.v.in#L67) | OPEN | Перечислить строки таблицы на одном горизонте, обработать пустые ответы. |
| [VII-L02-02](drafts/Levels.v.in#L11) | `t01_local` | — | OPEN | Разобрать два цвета на каждом мире через DecProp. |
| [VII-L02-03](drafts/Levels.v.in#L15) | `stable_delta` | [VII-L01-04](drafts/Language.v.in#L67) | OPEN | Для каждого цвета взять объединение замкнутых хвостов. |
| [VII-L02-04](drafts/Levels.v.in#L21) | `delta_stable` | [VII-L01-05](drafts/Language.v.in#L70) | OPEN | Задать таблицу конструктивной функцией по префиксу с классическим тестом на совместимость и исключить ранние ложные индексы. |
| [VII-L02-05](drafts/Levels.v.in#L27) | `t01_stable` | [VII-L02-03](drafts/Levels.v.in#L15) [VII-L02-04](drafts/Levels.v.in#L21) | OPEN | Соединить два направления на одной области whole. |
| [VII-L02-06](drafts/Levels.v.in#L31) | `t01_full` | — | OPEN | Построить экстенсиональный образ истинных миров, затем ограничить его на профили. |
| [VII-L02-07](drafts/Levels.v.in#L37) | `t01_chain` | [VII-L01-04](drafts/Language.v.in#L67) [VII-L02-02](drafts/Levels.v.in#L11) [VII-L02-05](drafts/Levels.v.in#L27) | OPEN | Вложить локальные цвета как постоянные замкнутые покрытия и сравнить пределы на общем профиле. |
| [VII-L02-08](drafts/Levels.v.in#L42) | `compact_full_stream` | — | OPEN | Из отсутствия конечного подпокрытия выбрать по DecProp дочернюю ветвь; её покрывающий цилиндр даёт противоречие. |
| [VII-L02-09](drafts/Levels.v.in#L47) | `compact_local_table` | [VII-L01-05](drafts/Language.v.in#L70) | OPEN | Конечное покрытие одноцветными цилиндрами и максимум длин дают таблицу. |
| [VII-L02-10](drafts/Levels.v.in#L55) | `t02_compact` | [VII-L02-09](drafts/Levels.v.in#L47) [VII-L01-04](drafts/Language.v.in#L67) | OPEN | Построить булев индикатор предиката и применить компактную таблицу. |
| [VII-L02-11](drafts/Levels.v.in#L59) | `t02_countable` | [VII-L02-05](drafts/Levels.v.in#L27) [VII-L02-06](drafts/Levels.v.in#L31) | OPEN | Разложить оба насыщенных цвета на одноточечные замкнутые профили из перечисления. |
| [VII-L02-12](drafts/Levels.v.in#L64) | `t02_finite_image` | [VII-L01-05](drafts/Language.v.in#L70) [VII-L02-06](drafts/Levels.v.in#L31) | OPEN | Различить конечное число отличающихся профилей, взять максимум первых различий. |

## E01 · Расширение и критерий T05

[Extension.v.in](drafts/Extension.v.in). Импорты главы — Levels.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-E01-01](drafts/Extension.v.in#L14) | `realized_lift` | — | OPEN | Значение нового бита определить существованием представителя; проверить eqs на произвольных именах. |
| [VII-E01-02](drafts/Extension.v.in#L20) | `open_is_stable` | [VII-L01-05](drafts/Language.v.in#L70) | OPEN | Пронумеровать двоичные слова, вычислять конечные дизъюнкции подходящих цилиндров. |
| [VII-E01-03](drafts/Extension.v.in#L24) | `pull_closed_sigma` | [VII-L02-03](drafts/Levels.v.in#L15) | OPEN | Применить PullOpen к дополнению замкнутого и прочитать покрытие противоположного цвета. |
| [VII-E01-04](drafts/Extension.v.in#L28) | `pull_delta_delta` | [VII-E01-03](drafts/Extension.v.in#L24) | OPEN | Выбрать покрытия обоих цветов и распрямить счётные пары. |
| [VII-E01-05](drafts/Extension.v.in#L36) | `open_image_descent` | — | OPEN | Перенести префикс открытости с представителя в Realizes. |
| [VII-E01-06](drafts/Extension.v.in#L41) | `delta_image_descent` | [VII-E01-05](drafts/Extension.v.in#L36) | OPEN | Перенести замкнутые множества и оба покрытия; дополнение брать внутри образа. |
| [VII-E01-07](drafts/Extension.v.in#L47) | `delta_image_pull` | — | OPEN | Прообраз относительного цилиндра открыт в мирах; перенести два покрытия. |
| [VII-E01-08](drafts/Extension.v.in#L51) | `pull_profile_equiv` | [VII-E01-01](drafts/Extension.v.in#L14) [VII-E01-05](drafts/Extension.v.in#L36) [VII-E01-06](drafts/Extension.v.in#L41) [VII-E01-07](drafts/Extension.v.in#L47) [VII-L02-05](drafts/Levels.v.in#L27) [VII-L02-07](drafts/Levels.v.in#L37) | OPEN | Перенести каждый относительный открытый тест графика в обе стороны. |
| [VII-E01-09](drafts/Extension.v.in#L58) | `t05_open` | [VII-E01-02](drafts/Extension.v.in#L20) [VII-E01-04](drafts/Extension.v.in#L28) [VII-L02-05](drafts/Levels.v.in#L27) [VII-L01-01](drafts/Language.v.in#L56) [VII-L01-03](drafts/Language.v.in#L64) | OPEN | Применить критерий сначала к открытому, затем к обоим покрытиям произвольной предельной цели. |
| [VII-E01-10](drafts/Extension.v.in#L62) | `t05_graph` | [VII-E01-09](drafts/Extension.v.in#L58) [VII-E01-08](drafts/Extension.v.in#L51) | OPEN | Скомпоновать обе эквивалентности, сохраняя насыщенность и область графика. |
| [VII-E01-11](drafts/Extension.v.in#L66) | `t04_finite` | [VII-L01-03](drafts/Language.v.in#L64) [VII-L01-01](drafts/Language.v.in#L56) [VII-L01-07](drafts/Language.v.in#L79) | OPEN | Выбрать старые формулы для конечного синтаксического носителя и подставить их. |
| [VII-E01-12](drafts/Extension.v.in#L70) | `t04_local` | [VII-L01-01](drafts/Language.v.in#L56) | OPEN | Взять максимум старых префиксов для конечного сертификата в данном мире. |
| [VII-E01-13](drafts/Extension.v.in#L74) | `t04_det` | [VII-L01-01](drafts/Language.v.in#L56) | OPEN | Сравнить ядра двух векторов покоординатно. |
| [VII-E01-14](drafts/Extension.v.in#L78) | `t04_target` | [VII-L01-01](drafts/Language.v.in#L56) | OPEN | Для старой разделённой по цели пары извлечь отличающийся новый бит. |
| [VII-E01-15](drafts/Extension.v.in#L82) | `t04_old_truth` | [VII-L01-03](drafts/Language.v.in#L64) [VII-L01-01](drafts/Language.v.in#L56) | OPEN | Проверить переименование каждого старого атома. |
| [VII-E01-16](drafts/Extension.v.in#L89) | `old_consequence` | [VII-E01-15](drafts/Extension.v.in#L82) | OPEN | Перенести истинность всех посылок из списка и заключения. |
| [VII-E01-17](drafts/Extension.v.in#L95) | `actual_read` | — | OPEN | Раскрыть update и предъявить факт принадлежности действительного мира. |
| [VII-E01-18](drafts/Extension.v.in#L101) | `t06_finite_extension` | [VII-L01-07](drafts/Language.v.in#L79) [VII-E01-15](drafts/Extension.v.in#L82) [VII-L01-01](drafts/Language.v.in#L56) | OPEN | Индукцией собрать d последовательностей и максимум d сроков; за пределом d подставлять false. |
| [VII-E01-19](drafts/Extension.v.in#L109) | `all_four` | [VII-E01-11](drafts/Extension.v.in#L66) [VII-E01-12](drafts/Extension.v.in#L70) [VII-E01-13](drafts/Extension.v.in#L74) [VII-L01-07](drafts/Language.v.in#L79) [VII-E01-15](drafts/Extension.v.in#L82) | OPEN | По CountChoice выбрать точные формулы для всех k и ими переписать последовательность. |

## J01 · Треугольная подстановка T07

[Substitution.v.in](drafts/Substitution.v.in). Импорты главы — Semantics.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-J01-01](drafts/Substitution.v.in#L11) | `t07_stage` | [VII-L01-06](drafts/Language.v.in#L75) [VII-L01-07](drafts/Language.v.in#L79) | OPEN | Сначала выбрать один N для мира, затем использовать r≥m и r≥k для каждого реально встреченного k. |
| [VII-J01-02](drafts/Substitution.v.in#L18) | `t07_joint_preserves` | [VII-J01-01](drafts/Substitution.v.in#L11) [VII-L01-03](drafts/Language.v.in#L64) [VII-L01-01](drafts/Language.v.in#L56) | OPEN | Взять максимум двух порогов; в другую сторону переименовать старые атомы. |
| [VII-J01-03](drafts/Substitution.v.in#L22) | `joint_implies_saturated` | [VII-L01-02](drafts/Language.v.in#L60) | OPEN | Сравнить два мира в строке после обоих сроков и индекса k. |

## J02 · Замкнутые части и полные потоки T08

[JointApprox.v.in](drafts/JointApprox.v.in). Импорты главы — Substitution, Levels.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-J02-01](drafts/JointApprox.v.in#L17) | `coherent_closed` | [VII-L01-04](drafts/Language.v.in#L67) | OPEN | При нарушении зафиксировать конечную тройку и два горизонта. |
| [VII-J02-02](drafts/JointApprox.v.in#L22) | `coherent_exact` | — | OPEN | Сравнить r=max(m,k) со строкой max(r,N(w)). |
| [VII-J02-03](drafts/JointApprox.v.in#L27) | `joint_cover` | [VII-J02-01](drafts/JointApprox.v.in#L17) [VII-J02-02](drafts/JointApprox.v.in#L22) | OPEN | Взять возрастающие хвосты согласованности и одну формулу на каждой части и координате. |
| [VII-J02-04](drafts/JointApprox.v.in#L30) | `cover_joint` | — | OPEN | Применить CountChoice к парам индексов, взять формулы части с номером строки. |
| [VII-J02-05](drafts/JointApprox.v.in#L35) | `joint_ambient` | [VII-L01-04](drafts/Language.v.in#L67) | OPEN | На полном кубе задать координату строкой max(m,k). |
| [VII-J02-06](drafts/JointApprox.v.in#L39) | `ambient_joint` | [VII-L02-08](drafts/Levels.v.in#L42) [VII-L02-09](drafts/Levels.v.in#L47) | OPEN | Выбрать таблицы координат всех непрерывных карт на полном кубе. |
| [VII-J02-07](drafts/JointApprox.v.in#L48) | `uniform_piece` | [VII-L01-04](drafts/Language.v.in#L67) [VII-L01-05](drafts/Language.v.in#L70) | OPEN | Перейти от d координат к максимуму горизонтов, обратно выбрать d=S k. |
| [VII-J02-08](drafts/JointApprox.v.in#L55) | `t08_three_forms` | [VII-J02-03](drafts/JointApprox.v.in#L27) [VII-J02-04](drafts/JointApprox.v.in#L30) [VII-J02-05](drafts/JointApprox.v.in#L35) [VII-J02-06](drafts/JointApprox.v.in#L39) | OPEN | Собрать две эквивалентности с joint как общей вершиной. |

## K00 · Условия внешней декомпозиции

[DescriptiveSpec.v.in](drafts/DescriptiveSpec.v.in). Импорты главы — Semantics.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [K00-SPEC](drafts/DescriptiveSpec.v.in) | Контракт JRcompact, Pieces и локальный DepChoice | типы импортов | OPEN | Проверить развёртки, вселенные и области предикатов в изолированной копии. |

## K01 · Склейка и условная T09

[CompactBridge.v.in](drafts/CompactBridge.v.in). Импорты главы — JointApprox, DescriptiveSpec, Extension.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-K01-01](drafts/CompactBridge.v.in#L6) | `compact_closed_piece` | — | OPEN | Дополнить покрытие относительно замкнутой части; отделить точку от компакта цилиндрами. |
| [VII-K01-02](drafts/CompactBridge.v.in#L14) | `restrict_delta` | — | OPEN | Пересечь каждое из двух покрытий с подобластью. |
| [VII-K01-03](drafts/CompactBridge.v.in#L18) | `glue_compact_pair` | [VII-K01-01](drafts/CompactBridge.v.in#L6) | OPEN | Вне второй части выбрать отделяющий цилиндр, на пересечении максимизировать оба горизонта. |
| [VII-K01-04](drafts/CompactBridge.v.in#L26) | `flatten_pieces` | [VII-K01-03](drafts/CompactBridge.v.in#L18) [VII-K01-01](drafts/CompactBridge.v.in#L6) [VII-L02-09](drafts/Levels.v.in#L47) | OPEN | Пронумеровать части и применить склейку к накопленным конечным объединениям. |
| [VII-K01-05](drafts/CompactBridge.v.in#L37) | `jr_to_finite_cover` | [VII-K01-02](drafts/CompactBridge.v.in#L14) [VII-K01-01](drafts/CompactBridge.v.in#L6) [VII-K01-04](drafts/CompactBridge.v.in#L26) | OPEN | Подать JRcompact на каждом компакте, выбрать декомпозиции и спроецировать новые координаты. |
| [VII-K01-06](drafts/CompactBridge.v.in#L44) | `t09_conditional` | [VII-E01-10](drafts/Extension.v.in#L62) [VII-K01-05](drafts/CompactBridge.v.in#L37) [VII-J02-04](drafts/JointApprox.v.in#L30) [VII-J01-02](drafts/Substitution.v.in#L18) | OPEN | Использовать JRcompact только для необходимости на SigmaCompact. |

## M01 · Потоки, хвосты и контрмодель C07

[Streams.v.in](drafts/Streams.v.in). Импорты главы — JointApprox.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-M01-01](drafts/Streams.v.in#L12) | `c01_first_gap` | [VII-L01-04](drafts/Language.v.in#L67) | OPEN | Найти первую единицу; для любого общего горизонта поставить её на соседних позициях за горизонтом. |
| [VII-M01-02](drafts/Streams.v.in#L17) | `c02_event` | [VII-L01-05](drafts/Language.v.in#L70) | OPEN | Дизъюнкции первых n битов сходятся; для нулевого мира опровергнуть любой сертификат. |
| [VII-M01-03](drafts/Streams.v.in#L20) | `late_zero_stage` | — | OPEN | Применить settles к продолжению префикса бесконечными нулями. |
| [VII-M01-04](drafts/Streams.v.in#L25) | `c03_inf` | [VII-M01-03](drafts/Streams.v.in#L20) [VII-L01-04](drafts/Language.v.in#L67) | OPEN | Рекурсивно заморозить позднюю ошибку и дописать единицу, взять предельный поток. |
| [VII-M01-05](drafts/Streams.v.in#L32) | `c05_tails` | [VII-M01-04](drafts/Streams.v.in#L25) [VII-L01-01](drafts/Language.v.in#L56) [VII-L01-05](drafts/Language.v.in#L70) | OPEN | Для каждого хвоста строить конечные дизъюнкции; в новом языке взять последовательность самих хвостовых атомов. |
| [VII-M01-06](drafts/Streams.v.in#L37) | `c06_moving` | — | OPEN | При фиксированном k взять S k; в любой поздней строке положить k=n. |
| [VII-M01-07](drafts/Streams.v.in#L50) | `gap_image` | — | OPEN | Индукция по позициям и поиск следующей единицы; восстановить нулевые промежутки. |
| [VII-M01-08](drafts/Streams.v.in#L55) | `gap_local` | — | OPEN | Префикс до pos g k включительно определяет первые k+1 позиций. |
| [VII-M01-09](drafts/Streams.v.in#L59) | `local_family_stable` | [VII-L02-05](drafts/Levels.v.in#L27) [VII-L01-01](drafts/Language.v.in#L56) [VII-L01-03](drafts/Language.v.in#L64) | OPEN | Докажите непрерывность карты профилей на цилиндрах и перенесите оба замкнутых покрытия. |
| [VII-M01-10](drafts/Streams.v.in#L66) | `cylinder_in_closed_cover` | [VII-M01-07](drafts/Streams.v.in#L50) | OPEN | Численно выбрать избегающий подцилиндр, продлить единицей и взять бесконечное объединение. |
| [VII-M01-11](drafts/Streams.v.in#L76) | `next_parity_escape` | [VII-L01-04](drafts/Language.v.in#L67) | OPEN | Дополнить u нулями за горизонтом формулы, затем выбрать две соседние позиции. |
| [VII-M01-12](drafts/Streams.v.in#L84) | `c07_preserves_no_joint` | [VII-M01-08](drafts/Streams.v.in#L55) [VII-M01-09](drafts/Streams.v.in#L59) [VII-J02-03](drafts/JointApprox.v.in#L27) [VII-M01-10](drafts/Streams.v.in#L66) [VII-M01-11](drafts/Streams.v.in#L76) | OPEN | В цилиндре одной замкнутой части разбить конечное определение координаты ones u. |
| [VII-M01-13](drafts/Streams.v.in#L91) | `c07_not_sigma_compact` | [VII-M01-08](drafts/Streams.v.in#L55) [VII-M01-07](drafts/Streams.v.in#L50) [VII-L02-09](drafts/Levels.v.in#L47) [VII-M01-10](drafts/Streams.v.in#L66) [VII-M01-11](drafts/Streams.v.in#L76) | OPEN | Получить конечные таблицы на каждом компакте гипотетического покрытия и повторить аргумент цилиндра. |
| [VII-M01-14](drafts/Streams.v.in#L98) | `c05_open_witness` | [VII-M01-04](drafts/Streams.v.in#L25) [VII-M01-05](drafts/Streams.v.in#L32) [VII-J01-02](drafts/Substitution.v.in#L18) [VII-L01-01](drafts/Language.v.in#L56) | OPEN | Опознать FIN по пустому хвосту, применить замыкание S под отрицанием и исключить любую матрицу. |

## M04 · Разрывы на общей модели и кванторы

[Boundaries.v.in](drafts/Boundaries.v.in). Импорты главы — Streams.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-M04-01](drafts/Boundaries.v.in#L14) | `t02_three_strict` | [VII-M01-01](drafts/Streams.v.in#L12) [VII-M01-02](drafts/Streams.v.in#L17) [VII-M01-04](drafts/Streams.v.in#L25) [VII-L01-03](drafts/Language.v.in#L64) | OPEN | Ограничить процедуру на компоненту суммы подстановкой постоянного тега. |
| [VII-M04-02](drafts/Boundaries.v.in#L22) | `t03_witness` | — | OPEN | Классически инвертировать определение постоянства на слое и ориентировать пару. |
| [VII-M04-03](drafts/Boundaries.v.in#L28) | `t03_class` | — | OPEN | Применить общий свидетель каждому субъекту. |
| [VII-M04-04](drafts/Boundaries.v.in#L32) | `t03_union` | — | OPEN | Отрицать постоянство для пересечения всех ядер, предъявить одну пару. |
| [VII-M04-05](drafts/Boundaries.v.in#L40) | `c04_swap_quantifiers` | — | OPEN | Разобрать четыре XOR-мира и оба канала. |
| [VII-M04-06](drafts/Boundaries.v.in#L45) | `t03_cardinal` | — | OPEN | В обе стороны использовать координаты данной инъекции в полный куб со сравнением eqs. |
| [VII-M04-07](drafts/Boundaries.v.in#L50) | `particular_question` | [VII-L01-01](drafts/Language.v.in#L56) | OPEN | Построить канал, читающий бит вопроса в позиции 0. |
| [VII-M04-08](drafts/Boundaries.v.in#L58) | `t03_adaptive` | — | OPEN | Индукция по топливу опроса, согласовать выбранный ветвлением тест. |
| [VII-M04-09](drafts/Boundaries.v.in#L65) | `t03_many_targets` | [VII-L02-06](drafts/Levels.v.in#L31) | OPEN | Кодировать любую последовательность формул потоком, задать на каждом мире диагональный предикат и применить сюръективность имён. |
| [VII-M04-10](drafts/Boundaries.v.in#L71) | `hidden_bit_shared` | [VII-M04-03](drafts/Boundaries.v.in#L28) | OPEN | Выбрать одинаковые видимые координаты и противоположный скрытый бит. |
| [VII-M04-11](drafts/Boundaries.v.in#L76) | `t03_separate_pair` | — | OPEN | Использовать индикатор данного одноточечного множества как нулевой тест. |

## R01 · Бюджет запросов

[Resources.v.in](drafts/Resources.v.in). Импорты главы — Substitution.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-R01-01](drafts/Resources.v.in#L13) | `tree_trace_local` | — | OPEN | Индукция по адаптивному дереву вдоль действительно прочитанного пути. |
| [VII-R01-02](drafts/Resources.v.in#L17) | `c08_parity_queries` | [VII-R01-01](drafts/Resources.v.in#L13) [VII-L01-01](drafts/Language.v.in#L56) [VII-L01-03](drafts/Language.v.in#L64) | OPEN | Перевернуть непрочитанный бит, построить полное дерево и одноатомный датчик; макрос раскрыть. |
| [VII-R01-03](drafts/Resources.v.in#L34) | `support_covers` | — | OPEN | Индукция по дереву при определениях simulate и replace_new. |
| [VII-R01-04](drafts/Resources.v.in#L39) | `t10_query_budget` | [VII-R01-03](drafts/Resources.v.in#L34) | OPEN | После nodup оценить мощность объединения суммой мощностей и проверить кеширование. |
| [VII-R01-05](drafts/Resources.v.in#L50) | `c09_budget` | [VII-L01-02](drafts/Language.v.in#L60) | OPEN | Взять точную матрицу; против усиления диагонально поставить бит 2n+1 за уже фиксированным префиксом. |
| [VII-R01-06](drafts/Resources.v.in#L61) | `c08_finite_queries` | [VII-R01-01](drafts/Resources.v.in#L13) [VII-R01-02](drafts/Resources.v.in#L17) | OPEN | Ограничить верхние деревья на двоичные слова и доказать нижнюю оценку переворотом бита внутри длины d. |

## A01 · Коды программ, оракул и скачок

[MachineModel.v.in](drafts/MachineModel.v.in). Импорты главы — Semantics.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-A01-01](drafts/MachineModel.v.in#L13) | `pair_codec` | — | OPEN | Индукция по диагоналям i+j, затем по смещению i. |
| [VII-A01-02](drafts/MachineModel.v.in#L33) | `code_roundtrip` | [VII-A01-01](drafts/MachineModel.v.in#L13) | OPEN | Индукция по формуле с инвариантом достаточного топлива и оценкой кодов детей. |
| [VII-A01-03](drafts/MachineModel.v.in#L43) | `instruction_code` | [VII-A01-01](drafts/MachineModel.v.in#L13) | OPEN | Индукция по pc и списку команд, включая выход за конец программы. |

## A02 · Эффективный перевод и условные следствия

[Machine.v.in](drafts/Machine.v.in). Импорты главы — MachineModel, Substitution.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-A02-01](drafts/Machine.v.in#L5) | `simulation_compiler` | [VII-A01-02](drafts/MachineModel.v.in#L33) [VII-A01-03](drafts/MachineModel.v.in#L43) [VII-L01-06](drafts/Language.v.in#L75) | OPEN | Скомпилировать разбор, обход формулы, расписание и подстановку в выбранную регистровую машину. |
| [VII-A02-02](drafts/Machine.v.in#L13) | `old_syntax_compiler` | [VII-A01-02](drafts/MachineModel.v.in#L33) [VII-A01-03](drafts/MachineModel.v.in#L43) | OPEN | Реализовать эффективное переименование при кодировании и доказать тотальность. |
| [VII-A02-03](drafts/Machine.v.in#L17) | `t10_effective` | [VII-A02-01](drafts/Machine.v.in#L5) [VII-A02-02](drafts/Machine.v.in#L13) [VII-J01-01](drafts/Substitution.v.in#L11) | OPEN | Соединить вычислимый индекс и доказанную по миру сходимость. |
| [VII-A02-04](drafts/Machine.v.in#L21) | `t11_singletons` | [VII-A01-02](drafts/MachineModel.v.in#L33) [VII-A01-03](drafts/MachineModel.v.in#L43) | OPEN | Написать оценщик на singletonObs и обратный генератор дизъюнкций для e≤n. |
| [VII-A02-05](drafts/Machine.v.in#L27) | `c10_conditional` | [VII-A02-04](drafts/Machine.v.in#L21) [VII-A01-03](drafts/MachineModel.v.in#L43) | OPEN | Из двух явных контрактов получить обе границы; доказать единственность имён оракула поточечно. |
| [VII-A02-06](drafts/Machine.v.in#L36) | `t11_shoenfield_conditional` | [VII-A02-04](drafts/Machine.v.in#L21) | OPEN | По заданной лемме о пределе отождествить эффективный класс со сводимостью. |
| [VII-A02-07](drafts/Machine.v.in#L40) | `c10_no_computable_modulus` | [VII-A01-03](drafts/MachineModel.v.in#L43) | OPEN | Скомпилировать точный решатель e↦z(m(e),e) и применить строгость скачка. |

## XJR · Самостоятельная теорема Джейна — Роджерса в нужном профиле

[ExternalJR.v.in](drafts/ExternalJR.v.in). Импорты главы — DescriptiveSpec.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-XJR-01](drafts/ExternalJR.v.in#L7) | `fin_not_delta` | — | OPEN | Напрямую диагонализовать против замкнутых покрытий двух цветов или повторить конструкцию learner внутри изолированной топологической линии. |
| [VII-XJR-02](drafts/ExternalJR.v.in#L13) | `reduced_delta` | — | OPEN | Прообразы относительных замкнутых под непрерывным h замкнуты; применить к обоим покрытиям. |
| [VII-XJR-03](drafts/ExternalJR.v.in#L18) | `jr_bad_reduction` | — | OPEN | Исправленная конструкция редукции FIN для недекомпозируемой функции; проверить замкнутость, полярность, диаметры и принадлежность предела компакту. |
| [VII-XJR-04](drafts/ExternalJR.v.in#L33) | `jr_compact_independent` | [VII-XJR-01](drafts/ExternalJR.v.in#L7) [VII-XJR-02](drafts/ExternalJR.v.in#L13) [VII-XJR-03](drafts/ExternalJR.v.in#L18) | OPEN | Применить редукцию к открытому, прообраз которого относительный Delta, и получить противоречие. |

## XSH · Самостоятельная лемма Шёнфилда и строгость скачка

[ExternalShoenfield.v.in](drafts/ExternalShoenfield.v.in). Импорты главы — MachineModel.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-XSH-01](drafts/ExternalShoenfield.v.in#L7) | `fuel_monotone` | — | OPEN | Обобщить индукцию на run_from и произвольное состояние. |
| [VII-XSH-02](drafts/ExternalShoenfield.v.in#L11) | `oracle_run_ext` | — | OPEN | Индукция по топливу, сравнить ответы оракула в конкретной инструкции. |
| [VII-XSH-03](drafts/ExternalShoenfield.v.in#L14) | `finite_oracle_trace` | — | OPEN | При запросе дописать его номер в список и сохранить остальную трассу индукцией. |
| [VII-XSH-04](drafts/ExternalShoenfield.v.in#L22) | `finite_halting_approx` | [VII-XSH-01](drafts/ExternalShoenfield.v.in#L7) | OPEN | Взять максимум времен положительных ответов и разобрать отрицательные ответы на конечном списке. |
| [VII-XSH-05](drafts/ExternalShoenfield.v.in#L27) | `parameterized_change_search` | [VII-A01-01](drafts/MachineModel.v.in#L13) [VII-A01-03](drafts/MachineModel.v.in#L43) | OPEN | Построить индекс программы с зашитыми s,x и доказываемой эквивалентностью остановки. |
| [VII-XSH-06](drafts/ExternalShoenfield.v.in#L36) | `limit_to_halting_oracle` | [VII-XSH-05](drafts/ExternalShoenfield.v.in#L27) | OPEN | Оракул проверяет очередную стадию на отсутствие будущего изменения; стабилизация обеспечивает завершение поиска. |
| [VII-XSH-07](drafts/ExternalShoenfield.v.in#L44) | `halting_oracle_to_limit` | [VII-XSH-04](drafts/ExternalShoenfield.v.in#L22) [VII-XSH-03](drafts/ExternalShoenfield.v.in#L14) [VII-XSH-01](drafts/ExternalShoenfield.v.in#L7) [VII-A01-03](drafts/MachineModel.v.in#L43) | OPEN | Скомпилировать ограниченную симуляцию с Kstage; правильность следует по конечной истинной трассе. |
| [VII-XSH-08](drafts/ExternalShoenfield.v.in#L52) | `shoenfield_independent` | [VII-XSH-06](drafts/ExternalShoenfield.v.in#L36) [VII-XSH-07](drafts/ExternalShoenfield.v.in#L44) | OPEN | Объединить два построения относительно той же haltset. |
| [VII-XSH-09](drafts/ExternalShoenfield.v.in#L55) | `diagonal_wrapper` | [VII-A01-03](drafts/MachineModel.v.in#L43) | OPEN | Скомпилировать обёртку, останавливающуюся точно при нулевом ответе моделируемой программы. |
| [VII-XSH-10](drafts/ExternalShoenfield.v.in#L61) | `jump_strict_independent` | [VII-XSH-09](drafts/ExternalShoenfield.v.in#L55) [VII-XSH-01](drafts/ExternalShoenfield.v.in#L7) | OPEN | Подставить собственный индекс обёртки и получить противоречие при любом оракуле. |

## B01 · Представление, структура, будущие тесты и циклы

[Representation.v.in](drafts/Representation.v.in). Импорты главы — Levels.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-B01-01](drafts/Representation.v.in#L9) | `t12_pullback` | [VII-L01-02](drafts/Language.v.in#L60) | OPEN | Переносить старые формулы, локальные префиксы и пороги на прообраз каждого конкретного мира. |
| [VII-B01-02](drafts/Representation.v.in#L21) | `c11_structure` | — | OPEN | Два мира с одним первым битом и разными вторыми опровергают точное представление отношения. |
| [VII-B01-03](drafts/Representation.v.in#L35) | `c12_future` | — | OPEN | Выписать диагональ и антидиагональ до и после условия snd=false. |
| [VII-B01-04](drafts/Representation.v.in#L50) | `c13_cycle` | [VII-L01-05](drafts/Language.v.in#L70) [VII-L02-07](drafts/Levels.v.in#L37) | OPEN | Разобрать четыре клетки, вычислить смешанную разность в Q и проверить исчезновение класса при удалении 11. |

## AS01 · Сборка после проверки внешних результатов

[ExternalAssembly.v.in](drafts/ExternalAssembly.v.in). Импорты главы — CompactBridge, Machine, ExternalJR, ExternalShoenfield.

| ID и точный тип | Задача | Доказательные зависимости | Статус | Диагностика и следующий шаг |
|---|---|---|---|---|
| [VII-AS01-01](drafts/ExternalAssembly.v.in#L5) | `t09_with_verified_jr` | [VII-K01-06](drafts/CompactBridge.v.in#L44) [VII-XJR-04](drafts/ExternalJR.v.in#L33) | BLOCKED | После самостоятельного аудита подставить проверенную внешнюю теорему в условный мост. |
| [VII-AS01-02](drafts/ExternalAssembly.v.in#L12) | `c10_with_verified_jumps` | [VII-A02-05](drafts/Machine.v.in#L27) [VII-XSH-08](drafts/ExternalShoenfield.v.in#L52) [VII-XSH-10](drafts/ExternalShoenfield.v.in#L61) | BLOCKED | Подставить две независимо проверенные вычислительные теоремы. |
