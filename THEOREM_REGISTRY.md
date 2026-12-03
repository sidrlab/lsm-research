# Реестр теорем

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

## PD-FINAL-R4 · диагностические claims, не защищённые теоремы

FiniteCarrier (levels/cardinality/index/coordinates), Counterexamples (R3
defects), AdapterCore (all-state lengths и transcript soundness) находятся
только в `SURK-VIII-v1.0/diagnostics/pd-final-r4/*.v.in`. Их machine status
и exact SHA см. [VALIDATION](SURK-VIII-v1.0/VALIDATION.md). Количество исторических
теорем текущей ветки не увеличивается за счёт этих диагностик. Полного C28
адаптера и новой принятой теоремы VIII не заявлено.

На 048158c: **47/47 KERNEL VERIFIED** isolated claims (23 finite-carrier,
19 counterexamples, 5 adapter-core), все assumptions замкнуты. Это не
добавление 47 теорем в защищённый корпус и не доказательство общих C28_LA_*.
