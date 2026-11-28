# Реестр теорем

## SURK-VII · спроектированные формальные типы

VII-T01–T12 и VII-C01–C13 имеют [поимённую карту](SURK-VII-v1.0/VALIDATION.md). Для каждого типа указаны авторское основание и область соответствия. [Реестр обязательств](SURK-VII-v1.0/OBLIGATIONS.md) включает вспомогательные леммы, технические зависимости и открытые итоговые сборки. Статус главы — ручные доказательства и проект типов. В проверенном реестре базы 369 имён. Проверенный список формируется штатным аудитом после интеграции законченных модулей.

Авторские результаты по идентификаторам, их происхождение и сопоставление с литературой доступны в [реестре научной новизны](NOVELTY_REGISTRY.md).

## GSF и SURK-I–III

Проверенный снимок `d4f9c880e0467cda7134cf7df1055e49b5dad942`. Для каждой записи в таблице выполнены компиляция, Print Assumptions и независимая проверка модуля. Все 73 утверждения замкнуты в глобальном контексте. Имена ведут к точным типам через ссылку на модуль.

| Библиотека | Модуль | Доказанные утверждения |
|---|---|---|
| GSF | [Abstraction](SURK-III-v1.0/formal/rocq/Abstraction.v) | `T04_exact`, `T04_unique` |
| GSF | [Countermodels](SURK-III-v1.0/formal/rocq/Countermodels.v) | `C01_equal_observation`, `C01_not_stable`, `C01_no_exact_abstraction`, `C06_goal_unreachable` |
| GSF | [Observation](SURK-III-v1.0/formal/rocq/Observation.v) | `T03_graph`, `factor_necessary`, `T03_function` |
| GSF | [Product](SURK-III-v1.0/formal/rocq/Product.v) | `assoc_inverse`, `T05_initial`, `T05_step`, `sum_inverse`, `T05_tag_A`, `T05_tag_B`, `T05_tag_C` |
| GSF | [Reach](SURK-III-v1.0/formal/rocq/Reach.v) | `T01_invariant` |
| GSF | [Simulation](SURK-III-v1.0/formal/rocq/Simulation.v) | `T02_compose`, `reachable_sim`, `T02_transfer` |
| SURK-I | [Behavior](SURK-III-v1.0/formal/surk/Behavior.v) | `equiv_refl`, `equiv_sym`, `equiv_trans`, `equiv_output`, `equiv_step`, `stable_sound`, `depth_words`, `depth_monotone`, `equiv_all_depths`, `stable_depth_exact` |
| SURK-I | [Countermodels](SURK-III-v1.0/formal/surk/Countermodels.v) | `hidden_all_words`, `hidden_distinct`, `visible_reconstruct`, `delayed_same_now`, `delayed_different_later` |
| SURK-I | [Reconstruction](SURK-III-v1.0/formal/surk/Reconstruction.v) | `unique_reconstruction`, `decoder_implies_injective`, `witnessed_reconstruction`, `invariant_value`, `inverse_preserves_relation` |
| SURK-II | [Common](SURK-III-v1.0/formal/surk2/Common.v) | `common_least`, `stable_common` |
| SURK-II | [Countermodels](SURK-III-v1.0/formal/surk2/Countermodels.v) | `incomparable_observations`, `independent_common_total`, `static_not_dynamic` |
| SURK-II | [Dynamics](SURK-III-v1.0/formal/surk2/Dynamics.v) | `dynamics_necessary`, `dynamics_with_section`, `restrict_stable` |
| SURK-II | [Interpretations](SURK-III-v1.0/formal/surk2/Interpretations.v) | `refines_refl`, `refines_trans`, `postprocess_loss`, `joint_kernel`, `joint_universal`, `stable_refinement`, `joint_redundant`, `factor_with_section` |
| SURK-III | [Countermodels](SURK-III-v1.0/formal/surk3/Countermodels.v) | `collapse_hom`, `collapse_not_emb`, `bad_factor` |
| SURK-III | [Logic](SURK-III-v1.0/formal/surk3/Logic.v) | `ep_transfer`, `qf_transfer`, `robust_transfer` |
| SURK-III | [Maps](SURK-III-v1.0/formal/surk3/Maps.v) | `hom_id`, `hom_comp`, `emb_hom`, `emb_comp`, `iso_comp`, `prod_left`, `prod_right`, `prod_pair` |
| SURK-III | [Quotient](SURK-III-v1.0/formal/surk3/Quotient.v) | `exact_requires_stable`, `stable_exact_image`, `exact_unique_on_onto` |

## Связь с авторскими результатами

- GSF-T01–T04 представлены в переходном и наблюдательном профилях. Для T03 различаются граф и функция с параметром описания. T05 покрывает динамику, биекции и перенос маркированных кортежей. Полный изоморфизм записи System остаётся открытым. Проверены контрмодели C01 и C06. [Формальный контракт](SURK-III-v1.0/docs/05_formal_contract.md)
- Для I-T01–T03 проверены реконструкция по свидетелю, единственность значения свойства и перенос бинарного отношения. Для I-T05 и I-T07 проверены поведенческая конгруэнция и свойства глубины эксперимента. [Карта SURK-I](SURK-III-v1.0/docs/09_SURK_I_validation.md)
- II-T01–T09 представлены в объёме перечисленных лемм. Например, II-T05 включает минимальность замыкания, а II-T08 — устойчивость при ограничении. Проверены контрмодели из Countermodels. [Карта SURK-II](SURK-III-v1.0/docs/12_SURK_II_validation.md)
- В односортном бинарном профиле проверены формальные части III-T01–T03, III-T06, III-T08, III-T09 и контрмодели III-C01, III-C05. [Карта SURK-III](SURK-III-v1.0/docs/15_SURK_III_validation.md)

Архивные карты описывают соответствие текстов и исходников на дату передачи. Текущий статус машинной проверки приведён в таблице выше.

## SURK-IV · 56 проверенных утверждений

Исходники `c6e8cbab836edebe033d334d476160a26c9b73db`. Для каждого перечисленного символа получено `Closed under the global context`. В подсчёт входят вспомогательные леммы и контрмодели.

| Модуль | Именованные доказательства |
|---|---|
| [Invariant](SURK-IV-v1.0/formal/Invariant.v) (12) | `cl_eqv`, `cl_least`, `inv_cl`, `common_invariant`, `twin_eqv`, `sat_twin`, `common_sat`, `cap_eqv`, `repair_max`, `repair_order`, `operation_cl`, `transport_cl` |
| [Factor](SURK-IV-v1.0/formal/Factor.v) (11) | `kernel_eqv`, `invariant_function`, `setoid_factor`, `factor_graph_unique`, `factor_with_representative`, `complete_invariant_graph`, `tuple_kernel`, `tuple_exact_factor`, `binary_exact_factor`, `binary_factor_unique`, `tuple_factor_unique` |
| [Families](SURK-IV-v1.0/formal/Families.v) (16) | `intersection_eqv`, `common_least_family`, `common_function_family`, `joint_observations`, `common_saturation_family`, `structural_kernel_eqv`, `signature_saturation`, `signature_repair`, `family_repair_order`, `transported_invariant`, `context_restriction`, `image_factor_criterion`, `common_factor_family`, `paired_observation`, `incompatible_common_factor`, `descended_operation` |
| [Limits](SURK-IV-v1.0/formal/Limits.v) (6) | `limit_inclusion`, `descending_sub`, `uniform_stage`, `stabilized_limit_equal`, `finite_limit_equal`, `finite_limit_classical` |
| [Countermodels](SURK-IV-v1.0/formal/Countermodels.v) (11) | `c01_global`, `c01_twin`, `c01_before_diagonal`, `c01_strict_repair`, `c01_strict_context`, `block_equivalence`, `block_descends`, `block_limit_diagonal`, `c02_strict_limit`, `c03_invariant_loses_equality`, `c04_static_not_dynamic` |

### Покрытие авторских формулировок

| Результат | Что доказано в Rocq и при каких условиях |
|---|---|
| IV-T01 | Постоянство функции и устойчивость предиката на генераторах равносильны соответствующему свойству на замыкании. |
| IV-T02 | Универсальность факторизации на сетоиде с поточечной единственностью. Для данной сюръекции получен однозначный граф, для полного инварианта — взаимно однозначное соответствие с образом, для заданного сечения — функция. |
| IV-T03 | Для произвольного типа индексов, включая пустой, общий фактор описан замыканием объединения ядер. Через проекцию с таким ядром доказана эквивалентность факторизаций в виде однозначных графов на образах. Совместные наблюдения сравниваются покомпонентно. |
| IV-T04 | Эквивалентность насыщенности по ядру проекции и существования точного бинарного отношения. Для кортежей переменной конечной длины доказан тот же критерий через Forall2 и map. При сюръективности целевое отношение единственно поточечно. |
| IV-T05 | Насыщенность на общем замыкании равносильна насыщенности на каждой эквивалентности произвольного семейства. |
| IV-T06 | Пересечение структурных ядер произвольного семейства бинарных отношений является эквивалентностью. Доказаны критерий точности и необходимое условие существования точного общего фактора. |
| IV-T07 | Максимальность допустимого уточнения, ядро парного наблюдения, включение двух ремонтов, универсальность замыкания уточнённых наблюдений. Строгость включения проверена в C01. |
| IV-T08 | Перенос конгруэнтности тотальной унарной операции на замыкание. При заданной проекции с точным ядром и сечением получена операция на факторе, единственная поточечно. |
| IV-T09 | Перенос замыкания отображением и обратный образ инвариантной функции. |
| IV-T10 | Включение локального замыкания в глобальное для произвольных семейства генераторов и предиката контекста. C01 даёт строгость при исключении промежуточного состояния. |
| IV-T11 | Включение для пересечения последовательностей, равенство при общей стадии стабилизации. На конечном перечисленном носителе доказано равенство при убывании и явном условии на каждую пару. Классический вариант выводит это условие из явно переданного исключённого третьего. |
| C01–C04 | Три состояния различают ремонты и контексты. Бесконечная цепочка с промежуточными точками даёт строгость в T11. Постоянное наблюдение теряет равенство. Статически эквивалентные состояния расходятся после операции. |

Авторские формулировки и ручные доказательства доступны в [математической главе](SURK-IV-v1.0/FOUNDATIONS.md).

## SURK-V · 70 проверенных утверждений

На `2395918981d1c58c9d60bd6af363e8dff26ca73c` каждому имени соответствует отдельная команда Print Assumptions. Модули перечислены со всеми вспомогательными леммами. Audit.v проверен как восьмой модуль.

| Модуль | Имена доказательств |
|---|---|
| [Epistemic](SURK-V-v1.0/formal/Epistemic.v) (22) | `knowledge_sound`, `update_monotone`, `update_truth`, `update_identity`, `update_comm`, `update_assoc`, `update_idempotent`, `image_mono`, `theory_image`, `removed_value_gain`, `gain_with_counterexample`, `image_target_update`, `image_intersection_inclusion`, `nonrecovering_update`, `future_from_joint`, `joint_from_singletons`, `future_equivalence`, `computed_observation_redundant`, `determines_refine`, `decoder_determines`, `determined_graph_unique`, `rectangular_no_gain` |
| [Evidence](SURK-V-v1.0/formal/Evidence.v) (6) | `cover_certifies`, `finite_failure`, `certifies_cover`, `certificate_equivalence`, `certificate_true`, `certificate_extend` |
| [Knowledge](SURK-V-v1.0/formal/Knowledge.v) (12) | `theory_equality`, `restricted_image_criterion`, `characteristic_separates`, `classical_gain`, `finite_search`, `decidable_gain_witness`, `strict_theory_gain`, `sufficient_evidence`, `finite_gain_count`, `finite_subcollection`, `finite_target_gain`, `common_representative` |
| [Certificates](SURK-V-v1.0/formal/Certificates.v) (8) | `minimal_private_criterion`, `accepts_dec`, `no_uncovered_covers`, `finite_minimal_cover`, `classical_minimal_cover`, `classical_certificate`, `selections_complete`, `minimum_cost_selection` |
| [Futures](SURK-V-v1.0/formal/Futures.v) (3) | `match_preserves`, `family_future_equivalence`, `family_joint_queries` |
| [Revision](SURK-V-v1.0/formal/Revision.v) (10) | `replay_empty`, `replay_append`, `replay_restrict`, `replay_reorder`, `replay_nonrecovery`, `withdraw_evidence`, `functional_graph`, `image_decoder_iff`, `rectangular_projection`, `decoder_from_section` |
| [Countermodels](SURK-V-v1.0/formal/Countermodels.v) (9) | `c01_strict_world_no_gain`, `c02_false_consistent_retractable`, `c03_projection_intersection`, `diagonal_images`, `c04_future_loss`, `c04_common_actual`, `c05_inexpressible_gain`, `c06_joint_evidence`, `minimal_can_cost_more` |

### Соответствие математической главе

| Положение | Объём машинного доказательства |
|---|---|
| V-T01 | Истинность следствия в мире, оставшемся в обновлённой базе, монотонность семантической теории и тождественное обновление для свидетельства, истинного на всей базе. |
| V-T02 | Коммутативность, ассоциативность и идемпотентность пересечения. Пустой список, конкатенация и перестановки списков свидетельств сохраняют соответствующие множества миров поточечно. |
| V-T03 | Включение и равенство теорий характеризуются обратным включением и равенством проекций. Для ограниченного языка доказано достаточное условие разделимости, в частности выразимость предиката принадлежности образу. |
| V-T04 | Удалённое значение даёт новое знание. Обратное направление доказано классически, а для конкретного предиката — конечным поиском с локальными решениями. Для конечной цели положительная разность мощностей образов эквивалентна приращению. |
| V-T05 | При ослаблении свидетельства равенство целевых образов равносильно наличию представителя с той же целью в более узком обновлении. Вычисление функции имеющегося наблюдения сохраняет его исходную ячейку. |
| V-T06 | Связь покрытия плохих миров, сертификата и истинности в фактическом мире. Минимальность покрытия по включению эквивалентна наличию приватного свидетеля для каждого индекса при указанных конечных или классических предпосылках. Среди допустимых подвыборок конечного запаса существует минимум суммы натуральных стоимостей. |
| V-T07 | Проекция коммутирует с целевым ограничением. Для произвольного пересечения доказаны прямое включение и точный критерий обратного через общего представителя. |
| V-T08 | Совместная проекция характеризует сохранение целевого образа при будущих ограничениях. Для семейства разнотипных наблюдений доказано соответствие миров по цели и всем выбранным координатам. Это эквивалентно сохранению образов для совместных покоординатных тестов и для всех предикатов, устойчивых при таком соответствии. |
| V-T09 | Постоянство цели на наблюдательных слоях равносильно существованию единственного значения графа на образе. При явном сечении или описании получен декодер с поточечной единственностью. |
| V-T10 | Пересечение не возвращает исключённый мир. Удаление всех вхождений выбранного свидетельства и повторное применение оставшихся расширяет базу. Доказан точный критерий принадлежности пересмотренной базе. В C02 ранее гарантированное утверждение отзывается. |
| V-T11 | При прямоугольной базе и существовании допустимого сохранившегося состояния субъекта и среды целевая проекция до и после обновления равна исходному множеству объектов. |
| C01 | Строгое уточнение миров сохраняет оба целевых значения. |
| C02 | Непустое ложное свидетельство исключает фактический мир. Отзыв свидетельства возвращает его в исходную базу. |
| C03 | Одинаковое значение цели у двух разных представителей не даёт представителя в пересечении. |
| C04 | У диагонали и антидиагонали совпадают обе маргинальные проекции, а условные цели при нулевом будущем наблюдении различаются. Проверен также вариант с общей фактической точкой. |
| C05 | В языке всюду истинных предикатов удалённое значение не даёт нового выразимого знания. |
| C06 | При дизъюнктивной цели каждое нулевое наблюдение допускает оба значения. Совместно они определяют ноль. |

Дополнительный пример minimal_can_cost_more даёт два минимальных по включению сертификата со стоимостью 1 и 2. Авторские формулировки доступны в [математической главе](SURK-V-v1.0/FOUNDATIONS.md).


## SURK-VI · 16 проверенных утверждений

Проверены исходные типы и доказательства снимка `b5fbb91fe539d8b2489610a319519a12bfadab14`. Имена и строки исходников приведены в автоматическом реестре.

`left_joint`, `right_joint`, `joint_graph`, `witness_not_determines`, `joint_restrict`, `joint_decoder`, `rectangle_necessary`, `full_rectangle`, `additive_restrict`, `left_additive`, `right_additive`, `same_residual`, `additive_pullback`, `potential_walk`, `potential_closed`, `rooted_potential`. [Математическая карта](SURK-VI-v1.0/FOUNDATIONS.md).

## SURK-VI · теоремы и контрмодели

VI-T01–T11 и C01–C06 имеют доказательства в корпусе. Общий фактор описывают interaction_chart и quotient_dimension, базис ядра ограничения — restriction_kernel_dimension. По каждому авторскому идентификатору приведены формулировка и ссылки на именованные результаты. [Карта VI-T01–T11 и C01–C06](SURK-VI-v1.0/VALIDATION.md)

<!-- BEGIN GENERATED VERIFICATION -->

## Автоматический реестр доказательств

Статус «проверено» требует успешной сборки, замкнутости Print Assumptions и независимой проверки ядром.

| Имя Rocq | Исходник | Статус |
|---|---|---|
| `GSF.Abstraction.T04_exact` | [SURK-III-v1.0/formal/rocq/Abstraction.v:14](SURK-III-v1.0/formal/rocq/Abstraction.v#L14) | проверено |
| `GSF.Abstraction.T04_unique` | [SURK-III-v1.0/formal/rocq/Abstraction.v:27](SURK-III-v1.0/formal/rocq/Abstraction.v#L27) | проверено |
| `GSF.Countermodels.C01_equal_observation` | [SURK-III-v1.0/formal/rocq/Countermodels.v:7](SURK-III-v1.0/formal/rocq/Countermodels.v#L7) | проверено |
| `GSF.Countermodels.C01_not_stable` | [SURK-III-v1.0/formal/rocq/Countermodels.v:9](SURK-III-v1.0/formal/rocq/Countermodels.v#L9) | проверено |
| `GSF.Countermodels.C01_no_exact_abstraction` | [SURK-III-v1.0/formal/rocq/Countermodels.v:17](SURK-III-v1.0/formal/rocq/Countermodels.v#L17) | проверено |
| `GSF.Countermodels.C06_goal_unreachable` | [SURK-III-v1.0/formal/rocq/Countermodels.v:23](SURK-III-v1.0/formal/rocq/Countermodels.v#L23) | проверено |
| `GSF.Observation.T03_graph` | [SURK-III-v1.0/formal/rocq/Observation.v:11](SURK-III-v1.0/formal/rocq/Observation.v#L11) | проверено |
| `GSF.Observation.factor_necessary` | [SURK-III-v1.0/formal/rocq/Observation.v:34](SURK-III-v1.0/formal/rocq/Observation.v#L34) | проверено |
| `GSF.Observation.T03_function` | [SURK-III-v1.0/formal/rocq/Observation.v:42](SURK-III-v1.0/formal/rocq/Observation.v#L42) | проверено |
| `GSF.Product.assoc_inverse` | [SURK-III-v1.0/formal/rocq/Product.v:11](SURK-III-v1.0/formal/rocq/Product.v#L11) | проверено |
| `GSF.Product.T05_initial` | [SURK-III-v1.0/formal/rocq/Product.v:16](SURK-III-v1.0/formal/rocq/Product.v#L16) | проверено |
| `GSF.Product.T05_step` | [SURK-III-v1.0/formal/rocq/Product.v:24](SURK-III-v1.0/formal/rocq/Product.v#L24) | проверено |
| `GSF.Product.sum_inverse` | [SURK-III-v1.0/formal/rocq/Product.v:38](SURK-III-v1.0/formal/rocq/Product.v#L38) | проверено |
| `GSF.Product.T05_tag_A` | [SURK-III-v1.0/formal/rocq/Product.v:52](SURK-III-v1.0/formal/rocq/Product.v#L52) | проверено |
| `GSF.Product.T05_tag_B` | [SURK-III-v1.0/formal/rocq/Product.v:55](SURK-III-v1.0/formal/rocq/Product.v#L55) | проверено |
| `GSF.Product.T05_tag_C` | [SURK-III-v1.0/formal/rocq/Product.v:58](SURK-III-v1.0/formal/rocq/Product.v#L58) | проверено |
| `GSF.Reach.T01_invariant` | [SURK-III-v1.0/formal/rocq/Reach.v:9](SURK-III-v1.0/formal/rocq/Reach.v#L9) | проверено |
| `GSF.Simulation.T02_compose` | [SURK-III-v1.0/formal/rocq/Simulation.v:7](SURK-III-v1.0/formal/rocq/Simulation.v#L7) | проверено |
| `GSF.Simulation.reachable_sim` | [SURK-III-v1.0/formal/rocq/Simulation.v:17](SURK-III-v1.0/formal/rocq/Simulation.v#L17) | проверено |
| `GSF.Simulation.T02_transfer` | [SURK-III-v1.0/formal/rocq/Simulation.v:26](SURK-III-v1.0/formal/rocq/Simulation.v#L26) | проверено |
| `SURK.Behavior.equiv_refl` | [SURK-III-v1.0/formal/surk/Behavior.v:19](SURK-III-v1.0/formal/surk/Behavior.v#L19) | проверено |
| `SURK.Behavior.equiv_sym` | [SURK-III-v1.0/formal/surk/Behavior.v:21](SURK-III-v1.0/formal/surk/Behavior.v#L21) | проверено |
| `SURK.Behavior.equiv_trans` | [SURK-III-v1.0/formal/surk/Behavior.v:23](SURK-III-v1.0/formal/surk/Behavior.v#L23) | проверено |
| `SURK.Behavior.equiv_output` | [SURK-III-v1.0/formal/surk/Behavior.v:25](SURK-III-v1.0/formal/surk/Behavior.v#L25) | проверено |
| `SURK.Behavior.equiv_step` | [SURK-III-v1.0/formal/surk/Behavior.v:27](SURK-III-v1.0/formal/surk/Behavior.v#L27) | проверено |
| `SURK.Behavior.stable_sound` | [SURK-III-v1.0/formal/surk/Behavior.v:29](SURK-III-v1.0/formal/surk/Behavior.v#L29) | проверено |
| `SURK.Behavior.depth_words` | [SURK-III-v1.0/formal/surk/Behavior.v:39](SURK-III-v1.0/formal/surk/Behavior.v#L39) | проверено |
| `SURK.Behavior.depth_monotone` | [SURK-III-v1.0/formal/surk/Behavior.v:53](SURK-III-v1.0/formal/surk/Behavior.v#L53) | проверено |
| `SURK.Behavior.equiv_all_depths` | [SURK-III-v1.0/formal/surk/Behavior.v:59](SURK-III-v1.0/formal/surk/Behavior.v#L59) | проверено |
| `SURK.Behavior.stable_depth_exact` | [SURK-III-v1.0/formal/surk/Behavior.v:65](SURK-III-v1.0/formal/surk/Behavior.v#L65) | проверено |
| `SURK.Countermodels.hidden_all_words` | [SURK-III-v1.0/formal/surk/Countermodels.v:6](SURK-III-v1.0/formal/surk/Countermodels.v#L6) | проверено |
| `SURK.Countermodels.hidden_distinct` | [SURK-III-v1.0/formal/surk/Countermodels.v:8](SURK-III-v1.0/formal/surk/Countermodels.v#L8) | проверено |
| `SURK.Countermodels.visible_reconstruct` | [SURK-III-v1.0/formal/surk/Countermodels.v:12](SURK-III-v1.0/formal/surk/Countermodels.v#L12) | проверено |
| `SURK.Countermodels.delayed_same_now` | [SURK-III-v1.0/formal/surk/Countermodels.v:19](SURK-III-v1.0/formal/surk/Countermodels.v#L19) | проверено |
| `SURK.Countermodels.delayed_different_later` | [SURK-III-v1.0/formal/surk/Countermodels.v:21](SURK-III-v1.0/formal/surk/Countermodels.v#L21) | проверено |
| `SURK.Reconstruction.unique_reconstruction` | [SURK-III-v1.0/formal/surk/Reconstruction.v:11](SURK-III-v1.0/formal/surk/Reconstruction.v#L11) | проверено |
| `SURK.Reconstruction.decoder_implies_injective` | [SURK-III-v1.0/formal/surk/Reconstruction.v:18](SURK-III-v1.0/formal/surk/Reconstruction.v#L18) | проверено |
| `SURK.Reconstruction.witnessed_reconstruction` | [SURK-III-v1.0/formal/surk/Reconstruction.v:24](SURK-III-v1.0/formal/surk/Reconstruction.v#L24) | проверено |
| `SURK.Reconstruction.invariant_value` | [SURK-III-v1.0/formal/surk/Reconstruction.v:31](SURK-III-v1.0/formal/surk/Reconstruction.v#L31) | проверено |
| `SURK.Reconstruction.inverse_preserves_relation` | [SURK-III-v1.0/formal/surk/Reconstruction.v:55](SURK-III-v1.0/formal/surk/Reconstruction.v#L55) | проверено |
| `SURKII.Common.common_least` | [SURK-III-v1.0/formal/surk2/Common.v:12](SURK-III-v1.0/formal/surk2/Common.v#L12) | проверено |
| `SURKII.Common.stable_common` | [SURK-III-v1.0/formal/surk2/Common.v:20](SURK-III-v1.0/formal/surk2/Common.v#L20) | проверено |
| `SURKII.Countermodels.incomparable_observations` | [SURK-III-v1.0/formal/surk2/Countermodels.v:4](SURK-III-v1.0/formal/surk2/Countermodels.v#L4) | проверено |
| `SURKII.Countermodels.independent_common_total` | [SURK-III-v1.0/formal/surk2/Countermodels.v:10](SURK-III-v1.0/formal/surk2/Countermodels.v#L10) | проверено |
| `SURKII.Countermodels.static_not_dynamic` | [SURK-III-v1.0/formal/surk2/Countermodels.v:17](SURK-III-v1.0/formal/surk2/Countermodels.v#L17) | проверено |
| `SURKII.Dynamics.dynamics_necessary` | [SURK-III-v1.0/formal/surk2/Dynamics.v:5](SURK-III-v1.0/formal/surk2/Dynamics.v#L5) | проверено |
| `SURKII.Dynamics.dynamics_with_section` | [SURK-III-v1.0/formal/surk2/Dynamics.v:8](SURK-III-v1.0/formal/surk2/Dynamics.v#L8) | проверено |
| `SURKII.Dynamics.restrict_stable` | [SURK-III-v1.0/formal/surk2/Dynamics.v:19](SURK-III-v1.0/formal/surk2/Dynamics.v#L19) | проверено |
| `SURKII.Interpretations.refines_refl` | [SURK-III-v1.0/formal/surk2/Interpretations.v:11](SURK-III-v1.0/formal/surk2/Interpretations.v#L11) | проверено |
| `SURKII.Interpretations.refines_trans` | [SURK-III-v1.0/formal/surk2/Interpretations.v:13](SURK-III-v1.0/formal/surk2/Interpretations.v#L13) | проверено |
| `SURKII.Interpretations.postprocess_loss` | [SURK-III-v1.0/formal/surk2/Interpretations.v:16](SURK-III-v1.0/formal/surk2/Interpretations.v#L16) | проверено |
| `SURKII.Interpretations.joint_kernel` | [SURK-III-v1.0/formal/surk2/Interpretations.v:18](SURK-III-v1.0/formal/surk2/Interpretations.v#L18) | проверено |
| `SURKII.Interpretations.joint_universal` | [SURK-III-v1.0/formal/surk2/Interpretations.v:25](SURK-III-v1.0/formal/surk2/Interpretations.v#L25) | проверено |
| `SURKII.Interpretations.stable_refinement` | [SURK-III-v1.0/formal/surk2/Interpretations.v:34](SURK-III-v1.0/formal/surk2/Interpretations.v#L34) | проверено |
| `SURKII.Interpretations.joint_redundant` | [SURK-III-v1.0/formal/surk2/Interpretations.v:37](SURK-III-v1.0/formal/surk2/Interpretations.v#L37) | проверено |
| `SURKII.Interpretations.factor_with_section` | [SURK-III-v1.0/formal/surk2/Interpretations.v:45](SURK-III-v1.0/formal/surk2/Interpretations.v#L45) | проверено |
| `SURKIII.Countermodels.collapse_hom` | [SURK-III-v1.0/formal/surk3/Countermodels.v:5](SURK-III-v1.0/formal/surk3/Countermodels.v#L5) | проверено |
| `SURKIII.Countermodels.collapse_not_emb` | [SURK-III-v1.0/formal/surk3/Countermodels.v:7](SURK-III-v1.0/formal/surk3/Countermodels.v#L7) | проверено |
| `SURKIII.Countermodels.bad_factor` | [SURK-III-v1.0/formal/surk3/Countermodels.v:10](SURK-III-v1.0/formal/surk3/Countermodels.v#L10) | проверено |
| `SURKIII.Logic.ep_transfer` | [SURK-III-v1.0/formal/surk3/Logic.v:17](SURK-III-v1.0/formal/surk3/Logic.v#L17) | проверено |
| `SURKIII.Logic.qf_transfer` | [SURK-III-v1.0/formal/surk3/Logic.v:42](SURK-III-v1.0/formal/surk3/Logic.v#L42) | проверено |
| `SURKIII.Logic.robust_transfer` | [SURK-III-v1.0/formal/surk3/Logic.v:55](SURK-III-v1.0/formal/surk3/Logic.v#L55) | проверено |
| `SURKIII.Maps.hom_id` | [SURK-III-v1.0/formal/surk3/Maps.v:12](SURK-III-v1.0/formal/surk3/Maps.v#L12) | проверено |
| `SURKIII.Maps.hom_comp` | [SURK-III-v1.0/formal/surk3/Maps.v:14](SURK-III-v1.0/formal/surk3/Maps.v#L14) | проверено |
| `SURKIII.Maps.emb_hom` | [SURK-III-v1.0/formal/surk3/Maps.v:18](SURK-III-v1.0/formal/surk3/Maps.v#L18) | проверено |
| `SURKIII.Maps.emb_comp` | [SURK-III-v1.0/formal/surk3/Maps.v:21](SURK-III-v1.0/formal/surk3/Maps.v#L21) | проверено |
| `SURKIII.Maps.iso_comp` | [SURK-III-v1.0/formal/surk3/Maps.v:31](SURK-III-v1.0/formal/surk3/Maps.v#L31) | проверено |
| `SURKIII.Maps.prod_left` | [SURK-III-v1.0/formal/surk3/Maps.v:42](SURK-III-v1.0/formal/surk3/Maps.v#L42) | проверено |
| `SURKIII.Maps.prod_right` | [SURK-III-v1.0/formal/surk3/Maps.v:45](SURK-III-v1.0/formal/surk3/Maps.v#L45) | проверено |
| `SURKIII.Maps.prod_pair` | [SURK-III-v1.0/formal/surk3/Maps.v:48](SURK-III-v1.0/formal/surk3/Maps.v#L48) | проверено |
| `SURKIII.Quotient.exact_requires_stable` | [SURK-III-v1.0/formal/surk3/Quotient.v:8](SURK-III-v1.0/formal/surk3/Quotient.v#L8) | проверено |
| `SURKIII.Quotient.stable_exact_image` | [SURK-III-v1.0/formal/surk3/Quotient.v:14](SURK-III-v1.0/formal/surk3/Quotient.v#L14) | проверено |
| `SURKIII.Quotient.exact_unique_on_onto` | [SURK-III-v1.0/formal/surk3/Quotient.v:21](SURK-III-v1.0/formal/surk3/Quotient.v#L21) | проверено |
| `SURKIV.Countermodels.c01_global` | [SURK-IV-v1.0/formal/Countermodels.v:13](SURK-IV-v1.0/formal/Countermodels.v#L13) | проверено |
| `SURKIV.Countermodels.c01_twin` | [SURK-IV-v1.0/formal/Countermodels.v:20](SURK-IV-v1.0/formal/Countermodels.v#L20) | проверено |
| `SURKIV.Countermodels.c01_before_diagonal` | [SURK-IV-v1.0/formal/Countermodels.v:28](SURK-IV-v1.0/formal/Countermodels.v#L28) | проверено |
| `SURKIV.Countermodels.c01_strict_repair` | [SURK-IV-v1.0/formal/Countermodels.v:36](SURK-IV-v1.0/formal/Countermodels.v#L36) | проверено |
| `SURKIV.Countermodels.local_a` | [SURK-IV-v1.0/formal/Countermodels.v:47](SURK-IV-v1.0/formal/Countermodels.v#L47) | проверено |
| `SURKIV.Countermodels.local_c` | [SURK-IV-v1.0/formal/Countermodels.v:49](SURK-IV-v1.0/formal/Countermodels.v#L49) | проверено |
| `SURKIV.Countermodels.c01_strict_context` | [SURK-IV-v1.0/formal/Countermodels.v:52](SURK-IV-v1.0/formal/Countermodels.v#L52) | проверено |
| `SURKIV.Countermodels.block_equivalence` | [SURK-IV-v1.0/formal/Countermodels.v:68](SURK-IV-v1.0/formal/Countermodels.v#L68) | проверено |
| `SURKIV.Countermodels.block_descends` | [SURK-IV-v1.0/formal/Countermodels.v:75](SURK-IV-v1.0/formal/Countermodels.v#L75) | проверено |
| `SURKIV.Countermodels.block_limit_diagonal` | [SURK-IV-v1.0/formal/Countermodels.v:81](SURK-IV-v1.0/formal/Countermodels.v#L81) | проверено |
| `SURKIV.Countermodels.c02_strict_limit` | [SURK-IV-v1.0/formal/Countermodels.v:89](SURK-IV-v1.0/formal/Countermodels.v#L89) | проверено |
| `SURKIV.Countermodels.c03_invariant_loses_equality` | [SURK-IV-v1.0/formal/Countermodels.v:107](SURK-IV-v1.0/formal/Countermodels.v#L107) | проверено |
| `SURKIV.Countermodels.c04_static_not_dynamic` | [SURK-IV-v1.0/formal/Countermodels.v:118](SURK-IV-v1.0/formal/Countermodels.v#L118) | проверено |
| `SURKIV.Factor.kernel_eqv` | [SURK-IV-v1.0/formal/Factor.v:8](SURK-IV-v1.0/formal/Factor.v#L8) | проверено |
| `SURKIV.Factor.invariant_function` | [SURK-IV-v1.0/formal/Factor.v:11](SURK-IV-v1.0/formal/Factor.v#L11) | проверено |
| `SURKIV.Factor.setoid_factor` | [SURK-IV-v1.0/formal/Factor.v:20](SURK-IV-v1.0/formal/Factor.v#L20) | проверено |
| `SURKIV.Factor.factor_graph_unique` | [SURK-IV-v1.0/formal/Factor.v:36](SURK-IV-v1.0/formal/Factor.v#L36) | проверено |
| `SURKIV.Factor.factor_with_representative` | [SURK-IV-v1.0/formal/Factor.v:45](SURK-IV-v1.0/formal/Factor.v#L45) | проверено |
| `SURKIV.Factor.complete_invariant_graph` | [SURK-IV-v1.0/formal/Factor.v:56](SURK-IV-v1.0/formal/Factor.v#L56) | проверено |
| `SURKIV.Factor.tuple_kernel` | [SURK-IV-v1.0/formal/Factor.v:74](SURK-IV-v1.0/formal/Factor.v#L74) | проверено |
| `SURKIV.Factor.tuple_exact_factor` | [SURK-IV-v1.0/formal/Factor.v:83](SURK-IV-v1.0/formal/Factor.v#L83) | проверено |
| `SURKIV.Factor.binary_exact_factor` | [SURK-IV-v1.0/formal/Factor.v:98](SURK-IV-v1.0/formal/Factor.v#L98) | проверено |
| `SURKIV.Factor.binary_factor_unique` | [SURK-IV-v1.0/formal/Factor.v:109](SURK-IV-v1.0/formal/Factor.v#L109) | проверено |
| `SURKIV.Factor.tuple_factor_unique` | [SURK-IV-v1.0/formal/Factor.v:118](SURK-IV-v1.0/formal/Factor.v#L118) | проверено |
| `SURKIV.Families.intersection_eqv` | [SURK-IV-v1.0/formal/Families.v:10](SURK-IV-v1.0/formal/Families.v#L10) | проверено |
| `SURKIV.Families.common_least_family` | [SURK-IV-v1.0/formal/Families.v:18](SURK-IV-v1.0/formal/Families.v#L18) | проверено |
| `SURKIV.Families.common_function_family` | [SURK-IV-v1.0/formal/Families.v:26](SURK-IV-v1.0/formal/Families.v#L26) | проверено |
| `SURKIV.Families.joint_observations` | [SURK-IV-v1.0/formal/Families.v:35](SURK-IV-v1.0/formal/Families.v#L35) | проверено |
| `SURKIV.Families.common_saturation_family` | [SURK-IV-v1.0/formal/Families.v:45](SURK-IV-v1.0/formal/Families.v#L45) | проверено |
| `SURKIV.Families.structural_kernel_eqv` | [SURK-IV-v1.0/formal/Families.v:58](SURK-IV-v1.0/formal/Families.v#L58) | проверено |
| `SURKIV.Families.signature_saturation` | [SURK-IV-v1.0/formal/Families.v:61](SURK-IV-v1.0/formal/Families.v#L61) | проверено |
| `SURKIV.Families.signature_repair` | [SURK-IV-v1.0/formal/Families.v:69](SURK-IV-v1.0/formal/Families.v#L69) | проверено |
| `SURKIV.Families.family_repair_order` | [SURK-IV-v1.0/formal/Families.v:82](SURK-IV-v1.0/formal/Families.v#L82) | проверено |
| `SURKIV.Families.transported_invariant` | [SURK-IV-v1.0/formal/Families.v:90](SURK-IV-v1.0/formal/Families.v#L90) | проверено |
| `SURKIV.Families.context_restriction` | [SURK-IV-v1.0/formal/Families.v:97](SURK-IV-v1.0/formal/Families.v#L97) | проверено |
| `SURKIV.Families.image_factor_criterion` | [SURK-IV-v1.0/formal/Families.v:110](SURK-IV-v1.0/formal/Families.v#L110) | проверено |
| `SURKIV.Families.common_factor_family` | [SURK-IV-v1.0/formal/Families.v:122](SURK-IV-v1.0/formal/Families.v#L122) | проверено |
| `SURKIV.Families.paired_observation` | [SURK-IV-v1.0/formal/Families.v:135](SURK-IV-v1.0/formal/Families.v#L135) | проверено |
| `SURKIV.Families.incompatible_common_factor` | [SURK-IV-v1.0/formal/Families.v:139](SURK-IV-v1.0/formal/Families.v#L139) | проверено |
| `SURKIV.Families.descended_operation` | [SURK-IV-v1.0/formal/Families.v:149](SURK-IV-v1.0/formal/Families.v#L149) | проверено |
| `SURKIV.Invariant.cl_eqv` | [SURK-IV-v1.0/formal/Invariant.v:23](SURK-IV-v1.0/formal/Invariant.v#L23) | проверено |
| `SURKIV.Invariant.cl_least` | [SURK-IV-v1.0/formal/Invariant.v:25](SURK-IV-v1.0/formal/Invariant.v#L25) | проверено |
| `SURKIV.Invariant.inv_cl` | [SURK-IV-v1.0/formal/Invariant.v:29](SURK-IV-v1.0/formal/Invariant.v#L29) | проверено |
| `SURKIV.Invariant.common_invariant` | [SURK-IV-v1.0/formal/Invariant.v:39](SURK-IV-v1.0/formal/Invariant.v#L39) | проверено |
| `SURKIV.Invariant.twin_eqv` | [SURK-IV-v1.0/formal/Invariant.v:48](SURK-IV-v1.0/formal/Invariant.v#L48) | проверено |
| `SURKIV.Invariant.sat_twin` | [SURK-IV-v1.0/formal/Invariant.v:56](SURK-IV-v1.0/formal/Invariant.v#L56) | проверено |
| `SURKIV.Invariant.common_sat` | [SURK-IV-v1.0/formal/Invariant.v:66](SURK-IV-v1.0/formal/Invariant.v#L66) | проверено |
| `SURKIV.Invariant.cap_eqv` | [SURK-IV-v1.0/formal/Invariant.v:79](SURK-IV-v1.0/formal/Invariant.v#L79) | проверено |
| `SURKIV.Invariant.repair_max` | [SURK-IV-v1.0/formal/Invariant.v:88](SURK-IV-v1.0/formal/Invariant.v#L88) | проверено |
| `SURKIV.Invariant.repair_order` | [SURK-IV-v1.0/formal/Invariant.v:100](SURK-IV-v1.0/formal/Invariant.v#L100) | проверено |
| `SURKIV.Invariant.operation_cl` | [SURK-IV-v1.0/formal/Invariant.v:109](SURK-IV-v1.0/formal/Invariant.v#L109) | проверено |
| `SURKIV.Invariant.transport_cl` | [SURK-IV-v1.0/formal/Invariant.v:118](SURK-IV-v1.0/formal/Invariant.v#L118) | проверено |
| `SURKIV.Limits.limit_inclusion` | [SURK-IV-v1.0/formal/Limits.v:12](SURK-IV-v1.0/formal/Limits.v#L12) | проверено |
| `SURKIV.Limits.descending_sub` | [SURK-IV-v1.0/formal/Limits.v:20](SURK-IV-v1.0/formal/Limits.v#L20) | проверено |
| `SURKIV.Limits.uniform_stage` | [SURK-IV-v1.0/formal/Limits.v:30](SURK-IV-v1.0/formal/Limits.v#L30) | проверено |
| `SURKIV.Limits.stabilized_limit_equal` | [SURK-IV-v1.0/formal/Limits.v:48](SURK-IV-v1.0/formal/Limits.v#L48) | проверено |
| `SURKIV.Limits.finite_limit_equal` | [SURK-IV-v1.0/formal/Limits.v:59](SURK-IV-v1.0/formal/Limits.v#L59) | проверено |
| `SURKIV.Limits.finite_limit_classical` | [SURK-IV-v1.0/formal/Limits.v:80](SURK-IV-v1.0/formal/Limits.v#L80) | проверено |
| `SURKV.Certificates.minimal_private_criterion` | [SURK-V-v1.0/formal/Certificates.v:17](SURK-V-v1.0/formal/Certificates.v#L17) | проверено |
| `SURKV.Certificates.accepts_dec` | [SURK-V-v1.0/formal/Certificates.v:43](SURK-V-v1.0/formal/Certificates.v#L43) | проверено |
| `SURKV.Certificates.no_uncovered_covers` | [SURK-V-v1.0/formal/Certificates.v:55](SURK-V-v1.0/formal/Certificates.v#L55) | проверено |
| `SURKV.Certificates.finite_minimal_cover` | [SURK-V-v1.0/formal/Certificates.v:63](SURK-V-v1.0/formal/Certificates.v#L63) | проверено |
| `SURKV.Certificates.classical_minimal_cover` | [SURK-V-v1.0/formal/Certificates.v:81](SURK-V-v1.0/formal/Certificates.v#L81) | проверено |
| `SURKV.Certificates.classical_certificate` | [SURK-V-v1.0/formal/Certificates.v:94](SURK-V-v1.0/formal/Certificates.v#L94) | проверено |
| `SURKV.Certificates.selections_complete` | [SURK-V-v1.0/formal/Certificates.v:112](SURK-V-v1.0/formal/Certificates.v#L112) | проверено |
| `SURKV.Certificates.minimum_cost_selection` | [SURK-V-v1.0/formal/Certificates.v:131](SURK-V-v1.0/formal/Certificates.v#L131) | проверено |
| `SURKV.Countermodels.c01_strict_world_no_gain` | [SURK-V-v1.0/formal/Countermodels.v:13](SURK-V-v1.0/formal/Countermodels.v#L13) | проверено |
| `SURKV.Countermodels.c02_false_consistent_retractable` | [SURK-V-v1.0/formal/Countermodels.v:26](SURK-V-v1.0/formal/Countermodels.v#L26) | проверено |
| `SURKV.Countermodels.c03_projection_intersection` | [SURK-V-v1.0/formal/Countermodels.v:45](SURK-V-v1.0/formal/Countermodels.v#L45) | проверено |
| `SURKV.Countermodels.diagonal_images` | [SURK-V-v1.0/formal/Countermodels.v:58](SURK-V-v1.0/formal/Countermodels.v#L58) | проверено |
| `SURKV.Countermodels.c04_future_loss` | [SURK-V-v1.0/formal/Countermodels.v:69](SURK-V-v1.0/formal/Countermodels.v#L69) | проверено |
| `SURKV.Countermodels.c04_common_actual` | [SURK-V-v1.0/formal/Countermodels.v:83](SURK-V-v1.0/formal/Countermodels.v#L83) | проверено |
| `SURKV.Countermodels.c05_inexpressible_gain` | [SURK-V-v1.0/formal/Countermodels.v:99](SURK-V-v1.0/formal/Countermodels.v#L99) | проверено |
| `SURKV.Countermodels.c06_joint_evidence` | [SURK-V-v1.0/formal/Countermodels.v:113](SURK-V-v1.0/formal/Countermodels.v#L113) | проверено |
| `SURKV.Countermodels.minimal_can_cost_more` | [SURK-V-v1.0/formal/Countermodels.v:130](SURK-V-v1.0/formal/Countermodels.v#L130) | проверено |
| `SURKV.Epistemic.knowledge_sound` | [SURK-V-v1.0/formal/Epistemic.v:18](SURK-V-v1.0/formal/Epistemic.v#L18) | проверено |
| `SURKV.Epistemic.update_monotone` | [SURK-V-v1.0/formal/Epistemic.v:21](SURK-V-v1.0/formal/Epistemic.v#L21) | проверено |
| `SURKV.Epistemic.update_truth` | [SURK-V-v1.0/formal/Epistemic.v:24](SURK-V-v1.0/formal/Epistemic.v#L24) | проверено |
| `SURKV.Epistemic.update_identity` | [SURK-V-v1.0/formal/Epistemic.v:27](SURK-V-v1.0/formal/Epistemic.v#L27) | проверено |
| `SURKV.Epistemic.update_comm` | [SURK-V-v1.0/formal/Epistemic.v:30](SURK-V-v1.0/formal/Epistemic.v#L30) | проверено |
| `SURKV.Epistemic.update_assoc` | [SURK-V-v1.0/formal/Epistemic.v:33](SURK-V-v1.0/formal/Epistemic.v#L33) | проверено |
| `SURKV.Epistemic.update_idempotent` | [SURK-V-v1.0/formal/Epistemic.v:36](SURK-V-v1.0/formal/Epistemic.v#L36) | проверено |
| `SURKV.Epistemic.image_mono` | [SURK-V-v1.0/formal/Epistemic.v:39](SURK-V-v1.0/formal/Epistemic.v#L39) | проверено |
| `SURKV.Epistemic.theory_image` | [SURK-V-v1.0/formal/Epistemic.v:42](SURK-V-v1.0/formal/Epistemic.v#L42) | проверено |
| `SURKV.Epistemic.removed_value_gain` | [SURK-V-v1.0/formal/Epistemic.v:56](SURK-V-v1.0/formal/Epistemic.v#L56) | проверено |
| `SURKV.Epistemic.gain_with_counterexample` | [SURK-V-v1.0/formal/Epistemic.v:64](SURK-V-v1.0/formal/Epistemic.v#L64) | проверено |
| `SURKV.Epistemic.image_target_update` | [SURK-V-v1.0/formal/Epistemic.v:72](SURK-V-v1.0/formal/Epistemic.v#L72) | проверено |
| `SURKV.Epistemic.image_intersection_inclusion` | [SURK-V-v1.0/formal/Epistemic.v:84](SURK-V-v1.0/formal/Epistemic.v#L84) | проверено |
| `SURKV.Epistemic.nonrecovering_update` | [SURK-V-v1.0/formal/Epistemic.v:89](SURK-V-v1.0/formal/Epistemic.v#L89) | проверено |
| `SURKV.Epistemic.future_from_joint` | [SURK-V-v1.0/formal/Epistemic.v:97](SURK-V-v1.0/formal/Epistemic.v#L97) | проверено |
| `SURKV.Epistemic.joint_from_singletons` | [SURK-V-v1.0/formal/Epistemic.v:121](SURK-V-v1.0/formal/Epistemic.v#L121) | проверено |
| `SURKV.Epistemic.future_equivalence` | [SURK-V-v1.0/formal/Epistemic.v:139](SURK-V-v1.0/formal/Epistemic.v#L139) | проверено |
| `SURKV.Epistemic.computed_observation_redundant` | [SURK-V-v1.0/formal/Epistemic.v:153](SURK-V-v1.0/formal/Epistemic.v#L153) | проверено |
| `SURKV.Epistemic.determines_refine` | [SURK-V-v1.0/formal/Epistemic.v:161](SURK-V-v1.0/formal/Epistemic.v#L161) | проверено |
| `SURKV.Epistemic.decoder_determines` | [SURK-V-v1.0/formal/Epistemic.v:164](SURK-V-v1.0/formal/Epistemic.v#L164) | проверено |
| `SURKV.Epistemic.determined_graph_unique` | [SURK-V-v1.0/formal/Epistemic.v:169](SURK-V-v1.0/formal/Epistemic.v#L169) | проверено |
| `SURKV.Epistemic.rectangular_no_gain` | [SURK-V-v1.0/formal/Epistemic.v:183](SURK-V-v1.0/formal/Epistemic.v#L183) | проверено |
| `SURKV.Evidence.cover_certifies` | [SURK-V-v1.0/formal/Evidence.v:16](SURK-V-v1.0/formal/Evidence.v#L16) | проверено |
| `SURKV.Evidence.finite_failure` | [SURK-V-v1.0/formal/Evidence.v:24](SURK-V-v1.0/formal/Evidence.v#L24) | проверено |
| `SURKV.Evidence.certifies_cover` | [SURK-V-v1.0/formal/Evidence.v:39](SURK-V-v1.0/formal/Evidence.v#L39) | проверено |
| `SURKV.Evidence.certificate_equivalence` | [SURK-V-v1.0/formal/Evidence.v:48](SURK-V-v1.0/formal/Evidence.v#L48) | проверено |
| `SURKV.Evidence.certificate_true` | [SURK-V-v1.0/formal/Evidence.v:58](SURK-V-v1.0/formal/Evidence.v#L58) | проверено |
| `SURKV.Evidence.certificate_extend` | [SURK-V-v1.0/formal/Evidence.v:62](SURK-V-v1.0/formal/Evidence.v#L62) | проверено |
| `SURKV.Futures.match_preserves` | [SURK-V-v1.0/formal/Futures.v:13](SURK-V-v1.0/formal/Futures.v#L13) | проверено |
| `SURKV.Futures.family_future_equivalence` | [SURK-V-v1.0/formal/Futures.v:22](SURK-V-v1.0/formal/Futures.v#L22) | проверено |
| `SURKV.Futures.family_joint_queries` | [SURK-V-v1.0/formal/Futures.v:43](SURK-V-v1.0/formal/Futures.v#L43) | проверено |
| `SURKV.Knowledge.theory_equality` | [SURK-V-v1.0/formal/Knowledge.v:11](SURK-V-v1.0/formal/Knowledge.v#L11) | проверено |
| `SURKV.Knowledge.restricted_image_criterion` | [SURK-V-v1.0/formal/Knowledge.v:18](SURK-V-v1.0/formal/Knowledge.v#L18) | проверено |
| `SURKV.Knowledge.characteristic_separates` | [SURK-V-v1.0/formal/Knowledge.v:27](SURK-V-v1.0/formal/Knowledge.v#L27) | проверено |
| `SURKV.Knowledge.classical_gain` | [SURK-V-v1.0/formal/Knowledge.v:34](SURK-V-v1.0/formal/Knowledge.v#L34) | проверено |
| `SURKV.Knowledge.finite_search` | [SURK-V-v1.0/formal/Knowledge.v:47](SURK-V-v1.0/formal/Knowledge.v#L47) | проверено |
| `SURKV.Knowledge.decidable_gain_witness` | [SURK-V-v1.0/formal/Knowledge.v:58](SURK-V-v1.0/formal/Knowledge.v#L58) | проверено |
| `SURKV.Knowledge.strict_theory_gain` | [SURK-V-v1.0/formal/Knowledge.v:72](SURK-V-v1.0/formal/Knowledge.v#L72) | проверено |
| `SURKV.Knowledge.sufficient_evidence` | [SURK-V-v1.0/formal/Knowledge.v:84](SURK-V-v1.0/formal/Knowledge.v#L84) | проверено |
| `SURKV.Knowledge.finite_gain_count` | [SURK-V-v1.0/formal/Knowledge.v:99](SURK-V-v1.0/formal/Knowledge.v#L99) | проверено |
| `SURKV.Knowledge.finite_subcollection` | [SURK-V-v1.0/formal/Knowledge.v:124](SURK-V-v1.0/formal/Knowledge.v#L124) | проверено |
| `SURKV.Knowledge.finite_target_gain` | [SURK-V-v1.0/formal/Knowledge.v:139](SURK-V-v1.0/formal/Knowledge.v#L139) | проверено |
| `SURKV.Knowledge.common_representative` | [SURK-V-v1.0/formal/Knowledge.v:153](SURK-V-v1.0/formal/Knowledge.v#L153) | проверено |
| `SURKV.Revision.replay_empty` | [SURK-V-v1.0/formal/Revision.v:10](SURK-V-v1.0/formal/Revision.v#L10) | проверено |
| `SURKV.Revision.replay_append` | [SURK-V-v1.0/formal/Revision.v:15](SURK-V-v1.0/formal/Revision.v#L15) | проверено |
| `SURKV.Revision.replay_restrict` | [SURK-V-v1.0/formal/Revision.v:24](SURK-V-v1.0/formal/Revision.v#L24) | проверено |
| `SURKV.Revision.replay_reorder` | [SURK-V-v1.0/formal/Revision.v:27](SURK-V-v1.0/formal/Revision.v#L27) | проверено |
| `SURKV.Revision.replay_nonrecovery` | [SURK-V-v1.0/formal/Revision.v:33](SURK-V-v1.0/formal/Revision.v#L33) | проверено |
| `SURKV.Revision.withdraw_evidence` | [SURK-V-v1.0/formal/Revision.v:36](SURK-V-v1.0/formal/Revision.v#L36) | проверено |
| `SURKV.Revision.functional_graph` | [SURK-V-v1.0/formal/Revision.v:55](SURK-V-v1.0/formal/Revision.v#L55) | проверено |
| `SURKV.Revision.image_decoder_iff` | [SURK-V-v1.0/formal/Revision.v:73](SURK-V-v1.0/formal/Revision.v#L73) | проверено |
| `SURKV.Revision.rectangular_projection` | [SURK-V-v1.0/formal/Revision.v:96](SURK-V-v1.0/formal/Revision.v#L96) | проверено |
| `SURKV.Revision.decoder_from_section` | [SURK-V-v1.0/formal/Revision.v:107](SURK-V-v1.0/formal/Revision.v#L107) | проверено |
| `SURKVI.Abelian.undo` | [SURK-VI-v1.0/formal/Abelian.v:20](SURK-VI-v1.0/formal/Abelian.v#L20) | проверено |
| `SURKVI.Abelian.switch` | [SURK-VI-v1.0/formal/Abelian.v:22](SURK-VI-v1.0/formal/Abelian.v#L22) | проверено |
| `SURKVI.Abelian.solve_difference` | [SURK-VI-v1.0/formal/Abelian.v:24](SURK-VI-v1.0/formal/Abelian.v#L24) | проверено |
| `SURKVI.Abelian.group_realizes` | [SURK-VI-v1.0/formal/Abelian.v:31](SURK-VI-v1.0/formal/Abelian.v#L31) | проверено |
| `SURKVI.Abelian.abelian_route` | [SURK-VI-v1.0/formal/Abelian.v:38](SURK-VI-v1.0/formal/Abelian.v#L38) | проверено |
| `SURKVI.Abelian.group_forest_integrator` | [SURK-VI-v1.0/formal/Abelian.v:47](SURK-VI-v1.0/formal/Abelian.v#L47) | проверено |
| `SURKVI.Abelian.abelian_exact_iff_closed` | [SURK-VI-v1.0/formal/Abelian.v:68](SURK-VI-v1.0/formal/Abelian.v#L68) | проверено |
| `SURKVI.Additive.rectangle_necessary` | [SURK-VI-v1.0/formal/Additive.v:11](SURK-VI-v1.0/formal/Additive.v#L11) | проверено |
| `SURKVI.Additive.full_rectangle` | [SURK-VI-v1.0/formal/Additive.v:18](SURK-VI-v1.0/formal/Additive.v#L18) | проверено |
| `SURKVI.Additive.additive_restrict` | [SURK-VI-v1.0/formal/Additive.v:27](SURK-VI-v1.0/formal/Additive.v#L27) | проверено |
| `SURKVI.Additive.left_additive` | [SURK-VI-v1.0/formal/Additive.v:32](SURK-VI-v1.0/formal/Additive.v#L32) | проверено |
| `SURKVI.Additive.right_additive` | [SURK-VI-v1.0/formal/Additive.v:35](SURK-VI-v1.0/formal/Additive.v#L35) | проверено |
| `SURKVI.Additive.same_residual` | [SURK-VI-v1.0/formal/Additive.v:38](SURK-VI-v1.0/formal/Additive.v#L38) | проверено |
| `SURKVI.Additive.additive_pullback` | [SURK-VI-v1.0/formal/Additive.v:52](SURK-VI-v1.0/formal/Additive.v#L52) | проверено |
| `SURKVI.Additive.potential_walk` | [SURK-VI-v1.0/formal/Additive.v:70](SURK-VI-v1.0/formal/Additive.v#L70) | проверено |
| `SURKVI.Additive.potential_closed` | [SURK-VI-v1.0/formal/Additive.v:76](SURK-VI-v1.0/formal/Additive.v#L76) | проверено |
| `SURKVI.Additive.rooted_potential` | [SURK-VI-v1.0/formal/Additive.v:82](SURK-VI-v1.0/formal/Additive.v#L82) | проверено |
| `SURKVI.Basis.partial_basis_coordinates` | [SURK-VI-v1.0/formal/Basis.v:40](SURK-VI-v1.0/formal/Basis.v#L40) | проверено |
| `SURKVI.Basis.full_basis_coordinates` | [SURK-VI-v1.0/formal/Basis.v:60](SURK-VI-v1.0/formal/Basis.v#L60) | проверено |
| `SURKVI.Basis.unit_cochains_form_basis` | [SURK-VI-v1.0/formal/Basis.v:79](SURK-VI-v1.0/formal/Basis.v#L79) | проверено |
| `SURKVI.Basis.unit_basis_length` | [SURK-VI-v1.0/formal/Basis.v:95](SURK-VI-v1.0/formal/Basis.v#L95) | проверено |
| `SURKVI.Basis.zero_coordinate_dimension` | [SURK-VI-v1.0/formal/Basis.v:98](SURK-VI-v1.0/formal/Basis.v#L98) | проверено |
| `SURKVI.Basis.nontrivial_iff_positive_dimension` | [SURK-VI-v1.0/formal/Basis.v:105](SURK-VI-v1.0/formal/Basis.v#L105) | проверено |
| `SURKVI.Coordinates.integrate_correct` | [SURK-VI-v1.0/formal/Coordinates.v:24](SURK-VI-v1.0/formal/Coordinates.v#L24) | проверено |
| `SURKVI.Coordinates.chart_tree` | [SURK-VI-v1.0/formal/Coordinates.v:48](SURK-VI-v1.0/formal/Coordinates.v#L48) | проверено |
| `SURKVI.Coordinates.chart_spec` | [SURK-VI-v1.0/formal/Coordinates.v:57](SURK-VI-v1.0/formal/Coordinates.v#L57) | проверено |
| `SURKVI.Coordinates.partition_member` | [SURK-VI-v1.0/formal/Coordinates.v:67](SURK-VI-v1.0/formal/Coordinates.v#L67) | проверено |
| `SURKVI.Coordinates.chart_class` | [SURK-VI-v1.0/formal/Coordinates.v:75](SURK-VI-v1.0/formal/Coordinates.v#L75) | проверено |
| `SURKVI.Coordinates.chart_linear` | [SURK-VI-v1.0/formal/Coordinates.v:105](SURK-VI-v1.0/formal/Coordinates.v#L105) | проверено |
| `SURKVI.Coordinates.nodup_disjoint` | [SURK-VI-v1.0/formal/Coordinates.v:118](SURK-VI-v1.0/formal/Coordinates.v#L118) | проверено |
| `SURKVI.Coordinates.chart_onto` | [SURK-VI-v1.0/formal/Coordinates.v:130](SURK-VI-v1.0/formal/Coordinates.v#L130) | проверено |
| `SURKVI.Dimension.interaction_chart` | [SURK-VI-v1.0/formal/Dimension.v:19](SURK-VI-v1.0/formal/Dimension.v#L19) | проверено |
| `SURKVI.Dimension.interaction_class_equivalence` | [SURK-VI-v1.0/formal/Dimension.v:30](SURK-VI-v1.0/formal/Dimension.v#L30) | проверено |
| `SURKVI.Dimension.fundamental_chord_basis` | [SURK-VI-v1.0/formal/Dimension.v:46](SURK-VI-v1.0/formal/Dimension.v#L46) | проверено |
| `SURKVI.Dimension.quotient_dimension` | [SURK-VI-v1.0/formal/Dimension.v:55](SURK-VI-v1.0/formal/Dimension.v#L55) | проверено |
| `SURKVI.Dimension.congruent_origin_exact` | [SURK-VI-v1.0/formal/Dimension.v:66](SURK-VI-v1.0/formal/Dimension.v#L66) | проверено |
| `SURKVI.Dimension.nonexact_iff_positive_rank` | [SURK-VI-v1.0/formal/Dimension.v:77](SURK-VI-v1.0/formal/Dimension.v#L77) | проверено |
| `SURKVI.Dimension.forest_trivial_quotient` | [SURK-VI-v1.0/formal/Dimension.v:94](SURK-VI-v1.0/formal/Dimension.v#L94) | проверено |
| `SURKVI.Examples.c03_no_rectangle` | [SURK-VI-v1.0/formal/Examples.v:21](SURK-VI-v1.0/formal/Examples.v#L21) | проверено |
| `SURKVI.Examples.c04_remaining_path` | [SURK-VI-v1.0/formal/Examples.v:30](SURK-VI-v1.0/formal/Examples.v#L30) | проверено |
| `SURKVI.Examples.c05_image_is_square` | [SURK-VI-v1.0/formal/Examples.v:42](SURK-VI-v1.0/formal/Examples.v#L42) | проверено |
| `SURKVI.Examples.c01_strict_sum` | [SURK-VI-v1.0/formal/Examples.v:58](SURK-VI-v1.0/formal/Examples.v#L58) | проверено |
| `SURKVI.Examples.square_contrast_separable` | [SURK-VI-v1.0/formal/Examples.v:80](SURK-VI-v1.0/formal/Examples.v#L80) | проверено |
| `SURKVI.Examples.c02_xor_contrast` | [SURK-VI-v1.0/formal/Examples.v:88](SURK-VI-v1.0/formal/Examples.v#L88) | проверено |
| `SURKVI.Examples.c02_xor_nonadditive` | [SURK-VI-v1.0/formal/Examples.v:91](SURK-VI-v1.0/formal/Examples.v#L91) | проверено |
| `SURKVI.Examples.c03_cycle_weight` | [SURK-VI-v1.0/formal/Examples.v:105](SURK-VI-v1.0/formal/Examples.v#L105) | проверено |
| `SURKVI.Examples.c03_hex_nonadditive` | [SURK-VI-v1.0/formal/Examples.v:108](SURK-VI-v1.0/formal/Examples.v#L108) | проверено |
| `SURKVI.Examples.c04_all_weights_after_deletion` | [SURK-VI-v1.0/formal/Examples.v:118](SURK-VI-v1.0/formal/Examples.v#L118) | проверено |
| `SURKVI.Examples.c05_matching_compression` | [SURK-VI-v1.0/formal/Examples.v:129](SURK-VI-v1.0/formal/Examples.v#L129) | проверено |
| `SURKVI.Examples.c02_F2_field` | [SURK-VI-v1.0/formal/Examples.v:145](SURK-VI-v1.0/formal/Examples.v#L145) | проверено |
| `SURKVI.Examples.c02_xor_over_F2` | [SURK-VI-v1.0/formal/Examples.v:155](SURK-VI-v1.0/formal/Examples.v#L155) | проверено |
| `SURKVI.Forest.linked_map` | [SURK-VI-v1.0/formal/Forest.v:17](SURK-VI-v1.0/formal/Forest.v#L17) | проверено |
| `SURKVI.Forest.linked_constant` | [SURK-VI-v1.0/formal/Forest.v:20](SURK-VI-v1.0/formal/Forest.v#L20) | проверено |
| `SURKVI.Forest.scan_spans` | [SURK-VI-v1.0/formal/Forest.v:55](SURK-VI-v1.0/formal/Forest.v#L55) | проверено |
| `SURKVI.Forest.same_component` | [SURK-VI-v1.0/formal/Forest.v:84](SURK-VI-v1.0/formal/Forest.v#L84) | проверено |
| `SURKVI.Forest.remove_one` | [SURK-VI-v1.0/formal/Forest.v:99](SURK-VI-v1.0/formal/Forest.v#L99) | проверено |
| `SURKVI.Forest.scan_counts` | [SURK-VI-v1.0/formal/Forest.v:117](SURK-VI-v1.0/formal/Forest.v#L117) | проверено |
| `SURKVI.Forest.cycle_dimension_count` | [SURK-VI-v1.0/formal/Forest.v:140](SURK-VI-v1.0/formal/Forest.v#L140) | проверено |
| `SURKVI.Forest.edge_increment` | [SURK-VI-v1.0/formal/Forest.v:148](SURK-VI-v1.0/formal/Forest.v#L148) | проверено |
| `SURKVI.Forest.chord_extension` | [SURK-VI-v1.0/formal/Forest.v:160](SURK-VI-v1.0/formal/Forest.v#L160) | проверено |
| `SURKVI.ForestWalk.linked_iff_route` | [SURK-VI-v1.0/formal/ForestWalk.v:9](SURK-VI-v1.0/formal/ForestWalk.v#L9) | проверено |
| `SURKVI.ForestWalk.decide_connected` | [SURK-VI-v1.0/formal/ForestWalk.v:23](SURK-VI-v1.0/formal/ForestWalk.v#L23) | проверено |
| `SURKVI.ForestWalk.tree_in_support` | [SURK-VI-v1.0/formal/ForestWalk.v:33](SURK-VI-v1.0/formal/ForestWalk.v#L33) | проверено |
| `SURKVI.ForestWalk.spans_return_route` | [SURK-VI-v1.0/formal/ForestWalk.v:39](SURK-VI-v1.0/formal/ForestWalk.v#L39) | проверено |
| `SURKVI.ForestWalk.root_connected` | [SURK-VI-v1.0/formal/ForestWalk.v:47](SURK-VI-v1.0/formal/ForestWalk.v#L47) | проверено |
| `SURKVI.ForestWalk.acyclic_forest_integrates` | [SURK-VI-v1.0/formal/ForestWalk.v:58](SURK-VI-v1.0/formal/ForestWalk.v#L58) | проверено |
| `SURKVI.ForestWalk.finite_exact_iff_closed` | [SURK-VI-v1.0/formal/ForestWalk.v:71](SURK-VI-v1.0/formal/ForestWalk.v#L71) | проверено |
| `SURKVI.ForestWalk.finite_normalized_potential` | [SURK-VI-v1.0/formal/ForestWalk.v:85](SURK-VI-v1.0/formal/ForestWalk.v#L85) | проверено |
| `SURKVI.ForestWalk.any_spanning_forest_test` | [SURK-VI-v1.0/formal/ForestWalk.v:107](SURK-VI-v1.0/formal/ForestWalk.v#L107) | проверено |
| `SURKVI.ForestWalk.finite_fundamental_cycle_test` | [SURK-VI-v1.0/formal/ForestWalk.v:122](SURK-VI-v1.0/formal/ForestWalk.v#L122) | проверено |
| `SURKVI.Information.pair_decision` | [SURK-VI-v1.0/formal/Information.v:15](SURK-VI-v1.0/formal/Information.v#L15) | проверено |
| `SURKVI.Information.c06_fair_independent_bits` | [SURK-VI-v1.0/formal/Information.v:33](SURK-VI-v1.0/formal/Information.v#L33) | проверено |
| `SURKVI.Information.c06_positive_probability_law` | [SURK-VI-v1.0/formal/Information.v:40](SURK-VI-v1.0/formal/Information.v#L40) | проверено |
| `SURKVI.Information.c06_target_marginals` | [SURK-VI-v1.0/formal/Information.v:45](SURK-VI-v1.0/formal/Information.v#L45) | проверено |
| `SURKVI.Information.dyadic_surprisal_exact` | [SURK-VI-v1.0/formal/Information.v:61](SURK-VI-v1.0/formal/Information.v#L61) | проверено |
| `SURKVI.Information.shannon_entropy_certificate` | [SURK-VI-v1.0/formal/Information.v:94](SURK-VI-v1.0/formal/Information.v#L94) | проверено |
| `SURKVI.Information.nonintegral_surprisal_propagates` | [SURK-VI-v1.0/formal/Information.v:122](SURK-VI-v1.0/formal/Information.v#L122) | проверено |
| `SURKVI.Information.c06_xor_mutual_information` | [SURK-VI-v1.0/formal/Information.v:129](SURK-VI-v1.0/formal/Information.v#L129) | проверено |
| `SURKVI.Information.c06_sum_mutual_information` | [SURK-VI-v1.0/formal/Information.v:136](SURK-VI-v1.0/formal/Information.v#L136) | проверено |
| `SURKVI.Joint.left_joint` | [SURK-VI-v1.0/formal/Joint.v:11](SURK-VI-v1.0/formal/Joint.v#L11) | проверено |
| `SURKVI.Joint.right_joint` | [SURK-VI-v1.0/formal/Joint.v:16](SURK-VI-v1.0/formal/Joint.v#L16) | проверено |
| `SURKVI.Joint.joint_graph` | [SURK-VI-v1.0/formal/Joint.v:21](SURK-VI-v1.0/formal/Joint.v#L21) | проверено |
| `SURKVI.Joint.witness_not_determines` | [SURK-VI-v1.0/formal/Joint.v:31](SURK-VI-v1.0/formal/Joint.v#L31) | проверено |
| `SURKVI.Joint.joint_restrict` | [SURK-VI-v1.0/formal/Joint.v:36](SURK-VI-v1.0/formal/Joint.v#L36) | проверено |
| `SURKVI.Joint.joint_decoder` | [SURK-VI-v1.0/formal/Joint.v:39](SURK-VI-v1.0/formal/Joint.v#L39) | проверено |
| `SURKVI.Profiles.joint_unique_on_image` | [SURK-VI-v1.0/formal/Profiles.v:13](SURK-VI-v1.0/formal/Profiles.v#L13) | проверено |
| `SURKVI.Profiles.representative_decoder_exact` | [SURK-VI-v1.0/formal/Profiles.v:38](SURK-VI-v1.0/formal/Profiles.v#L38) | проверено |
| `SURKVI.Profiles.strict_joint_from_witnesses` | [SURK-VI-v1.0/formal/Profiles.v:50](SURK-VI-v1.0/formal/Profiles.v#L50) | проверено |
| `SURKVI.Profiles.classical_witness` | [SURK-VI-v1.0/formal/Profiles.v:58](SURK-VI-v1.0/formal/Profiles.v#L58) | проверено |
| `SURKVI.Profiles.classical_strict_joint_iff` | [SURK-VI-v1.0/formal/Profiles.v:67](SURK-VI-v1.0/formal/Profiles.v#L67) | проверено |
| `SURKVI.Profiles.xor_strict_joint` | [SURK-VI-v1.0/formal/Profiles.v:79](SURK-VI-v1.0/formal/Profiles.v#L79) | проверено |
| `SURKVI.Profiles.restriction_can_lose_strictness` | [SURK-VI-v1.0/formal/Profiles.v:87](SURK-VI-v1.0/formal/Profiles.v#L87) | проверено |
| `SURKVI.Profiles.lookup_observation_correct` | [SURK-VI-v1.0/formal/Profiles.v:105](SURK-VI-v1.0/formal/Profiles.v#L105) | проверено |
| `SURKVI.Profiles.finite_observation_decoder` | [SURK-VI-v1.0/formal/Profiles.v:118](SURK-VI-v1.0/formal/Profiles.v#L118) | проверено |
| `SURKVI.Profiles.off_base_iff` | [SURK-VI-v1.0/formal/Profiles.v:134](SURK-VI-v1.0/formal/Profiles.v#L134) | проверено |
| `SURKVI.Profiles.index_at_base` | [SURK-VI-v1.0/formal/Profiles.v:143](SURK-VI-v1.0/formal/Profiles.v#L143) | проверено |
| `SURKVI.Profiles.index_at_own` | [SURK-VI-v1.0/formal/Profiles.v:148](SURK-VI-v1.0/formal/Profiles.v#L148) | проверено |
| `SURKVI.Profiles.filter_off_base_absent` | [SURK-VI-v1.0/formal/Profiles.v:155](SURK-VI-v1.0/formal/Profiles.v#L155) | проверено |
| `SURKVI.Profiles.filter_off_base_length` | [SURK-VI-v1.0/formal/Profiles.v:164](SURK-VI-v1.0/formal/Profiles.v#L164) | проверено |
| `SURKVI.Profiles.nodup_product` | [SURK-VI-v1.0/formal/Profiles.v:177](SURK-VI-v1.0/formal/Profiles.v#L177) | проверено |
| `SURKVI.Profiles.full_product_coordinate_count` | [SURK-VI-v1.0/formal/Profiles.v:191](SURK-VI-v1.0/formal/Profiles.v#L191) | проверено |
| `SURKVI.Profiles.mixed_necessary` | [SURK-VI-v1.0/formal/Profiles.v:227](SURK-VI-v1.0/formal/Profiles.v#L227) | проверено |
| `SURKVI.Profiles.anchored_base` | [SURK-VI-v1.0/formal/Profiles.v:235](SURK-VI-v1.0/formal/Profiles.v#L235) | проверено |
| `SURKVI.Profiles.anchored_decomposition` | [SURK-VI-v1.0/formal/Profiles.v:240](SURK-VI-v1.0/formal/Profiles.v#L240) | проверено |
| `SURKVI.Profiles.anchored_zero_iff` | [SURK-VI-v1.0/formal/Profiles.v:244](SURK-VI-v1.0/formal/Profiles.v#L244) | проверено |
| `SURKVI.Profiles.all_rectangles_iff` | [SURK-VI-v1.0/formal/Profiles.v:253](SURK-VI-v1.0/formal/Profiles.v#L253) | проверено |
| `SURKVI.Profiles.anchored_linear` | [SURK-VI-v1.0/formal/Profiles.v:260](SURK-VI-v1.0/formal/Profiles.v#L260) | проверено |
| `SURKVI.Profiles.anchored_difference` | [SURK-VI-v1.0/formal/Profiles.v:265](SURK-VI-v1.0/formal/Profiles.v#L265) | проверено |
| `SURKVI.Profiles.anchored_class_iff` | [SURK-VI-v1.0/formal/Profiles.v:272](SURK-VI-v1.0/formal/Profiles.v#L272) | проверено |
| `SURKVI.Profiles.interior_coordinates_linear` | [SURK-VI-v1.0/formal/Profiles.v:301](SURK-VI-v1.0/formal/Profiles.v#L301) | проверено |
| `SURKVI.Profiles.interior_coordinates_onto` | [SURK-VI-v1.0/formal/Profiles.v:306](SURK-VI-v1.0/formal/Profiles.v#L306) | проверено |
| `SURKVI.Profiles.interior_coordinates_class` | [SURK-VI-v1.0/formal/Profiles.v:313](SURK-VI-v1.0/formal/Profiles.v#L313) | проверено |
| `SURKVI.Profiles.separable_pullback` | [SURK-VI-v1.0/formal/Profiles.v:333](SURK-VI-v1.0/formal/Profiles.v#L333) | проверено |
| `SURKVI.Profiles.separable_descends` | [SURK-VI-v1.0/formal/Profiles.v:341](SURK-VI-v1.0/formal/Profiles.v#L341) | проверено |
| `SURKVI.Profiles.individual_values_separable` | [SURK-VI-v1.0/formal/Profiles.v:359](SURK-VI-v1.0/formal/Profiles.v#L359) | проверено |
| `SURKVI.Profiles.nonseparable_strict_on_finite` | [SURK-VI-v1.0/formal/Profiles.v:370](SURK-VI-v1.0/formal/Profiles.v#L370) | проверено |
| `SURKVI.Profiles.nonseparable_classical_witnesses` | [SURK-VI-v1.0/formal/Profiles.v:386](SURK-VI-v1.0/formal/Profiles.v#L386) | проверено |
| `SURKVI.Restriction.disjoint_parts` | [SURK-VI-v1.0/formal/Restriction.v:9](SURK-VI-v1.0/formal/Restriction.v#L9) | проверено |
| `SURKVI.Restriction.nodup_map_on` | [SURK-VI-v1.0/formal/Restriction.v:18](SURK-VI-v1.0/formal/Restriction.v#L18) | проверено |
| `SURKVI.Restriction.reorder_subsupport` | [SURK-VI-v1.0/formal/Restriction.v:29](SURK-VI-v1.0/formal/Restriction.v#L29) | проверено |
| `SURKVI.Restriction.roots_count_le` | [SURK-VI-v1.0/formal/Restriction.v:47](SURK-VI-v1.0/formal/Restriction.v#L47) | проверено |
| `SURKVI.Restriction.beta_permutation` | [SURK-VI-v1.0/formal/Restriction.v:67](SURK-VI-v1.0/formal/Restriction.v#L67) | проверено |
| `SURKVI.Restriction.tree_extension` | [SURK-VI-v1.0/formal/Restriction.v:80](SURK-VI-v1.0/formal/Restriction.v#L80) | проверено |
| `SURKVI.Restriction.choose_nested_forests` | [SURK-VI-v1.0/formal/Restriction.v:96](SURK-VI-v1.0/formal/Restriction.v#L96) | проверено |
| `SURKVI.Restriction.restriction_surjective` | [SURK-VI-v1.0/formal/Restriction.v:123](SURK-VI-v1.0/formal/Restriction.v#L123) | проверено |
| `SURKVI.Restriction.nonexact_restriction` | [SURK-VI-v1.0/formal/Restriction.v:134](SURK-VI-v1.0/formal/Restriction.v#L134) | проверено |
| `SURKVI.Restriction.restriction_of_classes` | [SURK-VI-v1.0/formal/Restriction.v:143](SURK-VI-v1.0/formal/Restriction.v#L143) | проверено |
| `SURKVI.Restriction.nested_chart_agrees` | [SURK-VI-v1.0/formal/Restriction.v:170](SURK-VI-v1.0/formal/Restriction.v#L170) | проверено |
| `SURKVI.Restriction.old_exact_iff_coordinates` | [SURK-VI-v1.0/formal/Restriction.v:178](SURK-VI-v1.0/formal/Restriction.v#L178) | проверено |
| `SURKVI.Restriction.kernel_indices_distinct` | [SURK-VI-v1.0/formal/Restriction.v:201](SURK-VI-v1.0/formal/Restriction.v#L201) | проверено |
| `SURKVI.Restriction.kernel_fill` | [SURK-VI-v1.0/formal/Restriction.v:212](SURK-VI-v1.0/formal/Restriction.v#L212) | проверено |
| `SURKVI.Restriction.kernel_step` | [SURK-VI-v1.0/formal/Restriction.v:223](SURK-VI-v1.0/formal/Restriction.v#L223) | проверено |
| `SURKVI.Restriction.restriction_kernel_chart` | [SURK-VI-v1.0/formal/Restriction.v:231](SURK-VI-v1.0/formal/Restriction.v#L231) | проверено |
| `SURKVI.Restriction.restriction_kernel_basis` | [SURK-VI-v1.0/formal/Restriction.v:253](SURK-VI-v1.0/formal/Restriction.v#L253) | проверено |
| `SURKVI.Restriction.restriction_kernel_dimension` | [SURK-VI-v1.0/formal/Restriction.v:270](SURK-VI-v1.0/formal/Restriction.v#L270) | проверено |
| `SURKVI.Spanning.scan_forest` | [SURK-VI-v1.0/formal/Spanning.v:10](SURK-VI-v1.0/formal/Spanning.v#L10) | проверено |
| `SURKVI.Spanning.realize_spanning_forest` | [SURK-VI-v1.0/formal/Spanning.v:21](SURK-VI-v1.0/formal/Spanning.v#L21) | проверено |
| `SURKVI.Spanning.scan_vertex_enumeration` | [SURK-VI-v1.0/formal/Spanning.v:34](SURK-VI-v1.0/formal/Spanning.v#L34) | проверено |
| `SURKVI.Spanning.isolated_vertex` | [SURK-VI-v1.0/formal/Spanning.v:42](SURK-VI-v1.0/formal/Spanning.v#L42) | проверено |
| `SURKVI.Spanning.insertion_component_count` | [SURK-VI-v1.0/formal/Spanning.v:55](SURK-VI-v1.0/formal/Spanning.v#L55) | проверено |
| `SURKVI.Spanning.internal_edge_free` | [SURK-VI-v1.0/formal/Spanning.v:79](SURK-VI-v1.0/formal/Spanning.v#L79) | проверено |
| `SURKVI.Walks.route_append` | [SURK-VI-v1.0/formal/Walks.v:18](SURK-VI-v1.0/formal/Walks.v#L18) | проверено |
| `SURKVI.Walks.route_included` | [SURK-VI-v1.0/formal/Walks.v:24](SURK-VI-v1.0/formal/Walks.v#L24) | проверено |
| `SURKVI.Walks.route_reverse` | [SURK-VI-v1.0/formal/Walks.v:36](SURK-VI-v1.0/formal/Walks.v#L36) | проверено |
| `SURKVI.Walks.connected_refl` | [SURK-VI-v1.0/formal/Walks.v:41](SURK-VI-v1.0/formal/Walks.v#L41) | проверено |
| `SURKVI.Walks.connected_sym` | [SURK-VI-v1.0/formal/Walks.v:44](SURK-VI-v1.0/formal/Walks.v#L44) | проверено |
| `SURKVI.Walks.connected_trans` | [SURK-VI-v1.0/formal/Walks.v:47](SURK-VI-v1.0/formal/Walks.v#L47) | проверено |
| `SURKVI.Walks.edge_connected` | [SURK-VI-v1.0/formal/Walks.v:53](SURK-VI-v1.0/formal/Walks.v#L53) | проверено |
| `SURKVI.Walks.constant_along_route` | [SURK-VI-v1.0/formal/Walks.v:56](SURK-VI-v1.0/formal/Walks.v#L56) | проверено |
| `SURKVI.Walks.signed_sum_append` | [SURK-VI-v1.0/formal/Walks.v:82](SURK-VI-v1.0/formal/Walks.v#L82) | проверено |
| `SURKVI.Walks.signed_sum_reverse` | [SURK-VI-v1.0/formal/Walks.v:88](SURK-VI-v1.0/formal/Walks.v#L88) | проверено |
| `SURKVI.Walks.signed_sum_plus` | [SURK-VI-v1.0/formal/Walks.v:95](SURK-VI-v1.0/formal/Walks.v#L95) | проверено |
| `SURKVI.Walks.potential_route` | [SURK-VI-v1.0/formal/Walks.v:101](SURK-VI-v1.0/formal/Walks.v#L101) | проверено |
| `SURKVI.Walks.exact_closed_sums` | [SURK-VI-v1.0/formal/Walks.v:111](SURK-VI-v1.0/formal/Walks.v#L111) | проверено |
| `SURKVI.Walks.closed_sum_gauge_invariant` | [SURK-VI-v1.0/formal/Walks.v:117](SURK-VI-v1.0/formal/Walks.v#L117) | проверено |
| `SURKVI.Walks.path_independence` | [SURK-VI-v1.0/formal/Walks.v:124](SURK-VI-v1.0/formal/Walks.v#L124) | проверено |
| `SURKVI.Walks.integrate_rooted_routes` | [SURK-VI-v1.0/formal/Walks.v:140](SURK-VI-v1.0/formal/Walks.v#L140) | проверено |
| `SURKVI.Walks.potentials_component_constant` | [SURK-VI-v1.0/formal/Walks.v:162](SURK-VI-v1.0/formal/Walks.v#L162) | проверено |
| `SURKVI.Walks.normalized_potential_unique` | [SURK-VI-v1.0/formal/Walks.v:175](SURK-VI-v1.0/formal/Walks.v#L175) | проверено |
| `SURKVI.Walks.normalize_potential` | [SURK-VI-v1.0/formal/Walks.v:188](SURK-VI-v1.0/formal/Walks.v#L188) | проверено |
| `SURKVI.Walks.forest_residual_zero` | [SURK-VI-v1.0/formal/Walks.v:203](SURK-VI-v1.0/formal/Walks.v#L203) | проверено |
| `SURKVI.Walks.fundamental_cycle_sum` | [SURK-VI-v1.0/formal/Walks.v:210](SURK-VI-v1.0/formal/Walks.v#L210) | проверено |
| `SURKVI.Walks.fundamental_cycle_closed` | [SURK-VI-v1.0/formal/Walks.v:218](SURK-VI-v1.0/formal/Walks.v#L218) | проверено |
| `SURKVI.Walks.fundamental_cycle_criterion` | [SURK-VI-v1.0/formal/Walks.v:227](SURK-VI-v1.0/formal/Walks.v#L227) | проверено |
| `SURKVI.Walks.exact_iff_closed_forest` | [SURK-VI-v1.0/formal/Walks.v:245](SURK-VI-v1.0/formal/Walks.v#L245) | проверено |
| `SURKVI.Walks.single_cycle_per_chord` | [SURK-VI-v1.0/formal/Walks.v:260](SURK-VI-v1.0/formal/Walks.v#L260) | проверено |
| `SURKVI.Walks.integrate_bridge` | [SURK-VI-v1.0/formal/Walks.v:280](SURK-VI-v1.0/formal/Walks.v#L280) | проверено |
| `SURKVI.Walks.bipartite_additive_iff_exact` | [SURK-VI-v1.0/formal/Walks.v:309](SURK-VI-v1.0/formal/Walks.v#L309) | проверено |

<!-- END GENERATED VERIFICATION -->
