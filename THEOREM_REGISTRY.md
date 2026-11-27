# Реестр теорем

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


## SURK-V — ожидает проверки
`knowledge_sound`, `update_monotone`, `update_truth`, `update_identity`, `update_comm`, `update_assoc`, `update_idempotent`, `image_mono`, `theory_image`, `removed_value_gain`, `gain_with_counterexample`, `image_target_update`, `image_intersection_inclusion`, `nonrecovering_update`, `future_from_joint`, `joint_from_singletons`, `future_equivalence`, `computed_observation_redundant`, `determines_refine`, `decoder_determines`, `determined_graph_unique`, `rectangular_no_gain`, `cover_certifies`, `finite_failure`, `certifies_cover`, `certificate_equivalence`, `certificate_true`, `certificate_extend`. [Математический профиль](SURK-V-v1.0/FOUNDATIONS.md).
