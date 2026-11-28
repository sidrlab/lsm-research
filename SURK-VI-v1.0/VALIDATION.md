# SURK-VI · машинная проверка

Проверены VI-T01–T11 и C01–C06 в Rocq 9.3.0. В главе 168 именованных доказательств, включая исходные 16. [Аудит всего корпуса](../VERIFICATION_REPORT.md#автоматический-отчёт)

| Результат | Проверенное утверждение | Rocq |
|---|---|---|
| VI-T01 | Однозначный граф на образе пары и вычислимый декодер при заданных представителях. | [joint_unique_on_image](formal/Profiles.v#L13) · [representative_decoder_exact](formal/Profiles.v#L38) |
| VI-T02 | Индивидуальная и строгая совместная определимость, классические свидетели, потеря строгости при сужении XOR. | [left_joint](formal/Joint.v#L11) · [right_joint](formal/Joint.v#L16) · [classical_strict_joint_iff](formal/Profiles.v#L67) · [joint_restrict](formal/Joint.v#L36) · [restriction_can_lose_strictness](formal/Profiles.v#L87) |
| VI-T03 | Инвариантность знаковой суммы любого замкнутого обхода при добавлении градиента. | [potential_route](formal/Walks.v#L101) · [closed_sum_gauge_invariant](formal/Walks.v#L117) |
| VI-T04 | Нулевые замкнутые суммы эквивалентны существованию потенциала. Доказан также вариант над абелевой группой. | [finite_exact_iff_closed](formal/ForestWalk.v#L71) · [abelian_exact_iff_closed](formal/Abelian.v#L68) · [bipartite_additive_iff_exact](formal/Walks.v#L309) |
| VI-T05 | Построение остовного леса, сумма фундаментального цикла на каждой хорде и единственность нормированного потенциала. | [scan_spans](formal/Forest.v#L55) · [any_spanning_forest_test](formal/ForestWalk.v#L107) · [fundamental_cycle_sum](formal/Walks.v#L210) · [finite_normalized_potential](formal/ForestWalk.v#L85) |
| VI-T06 | Линейный изоморфизм классов с весами хорд, базис, размерность m−n+k. На полном непустом произведении размерность равна (n_A−1)(n_S−1). | [interaction_chart](formal/Dimension.v#L19) · [quotient_dimension](formal/Dimension.v#L55) · [nonexact_iff_positive_rank](formal/Dimension.v#L77) · [forest_trivial_quotient](formal/Dimension.v#L94) · [full_product_coordinate_count](formal/Profiles.v#L191) |
| VI-T07 | Базовая строка и столбец, смешанные разности, критерий равенства классов и свободные внутренние координаты. | [anchored_decomposition](formal/Profiles.v#L240) · [all_rectangles_iff](formal/Profiles.v#L253) · [interior_coordinates_class](formal/Profiles.v#L313) · [interior_coordinates_onto](formal/Profiles.v#L306) |
| VI-T08 | Линейная сюръекция при любом включении носителей. Для ядра построен базис из β(G)−β(G′) элементов. | [restriction_of_classes](formal/Restriction.v#L143) · [restriction_kernel_dimension](formal/Restriction.v#L270) · [nonexact_restriction](formal/Restriction.v#L134) |
| VI-T09 | Добавление моста сохраняет размерность. Ребро внутри компоненты даёт одну свободную координату при фиксированных старых весах. Учтены изолированные вершины. | [edge_increment](formal/Forest.v#L148) · [insertion_component_count](formal/Spanning.v#L55) · [integrate_bridge](formal/Walks.v#L280) · [internal_edge_free](formal/Spanning.v#L79) · [isolated_vertex](formal/Spanning.v#L42) |
| VI-T10 | Обратный образ аддитивного фактора и перенос на образ при факторизации самих слагаемых. | [separable_pullback](formal/Profiles.v#L333) · [separable_descends](formal/Profiles.v#L341) · [c05_matching_compression](formal/Examples.v#L129) |
| VI-T11 | На конечном носителе неаддитивность влечёт строгую совместную определимость. Для вывода пар свидетелей дан классический логический параметр. | [nonseparable_strict_on_finite](formal/Profiles.v#L370) · [nonseparable_classical_witnesses](formal/Profiles.v#L386) |
| VI-C01 | Строгая совместность суммы совместима с аддитивностью в любом нетривиальном коммутативном кольце. | [c01_strict_sum](formal/Examples.v#L58) |
| VI-C02 | Контраст XOR равен −(1+1). При 1+1≠0 он ненулевой. Над полем из двух элементов XOR аддитивен. | [c02_xor_contrast](formal/Examples.v#L88) · [c02_xor_nonadditive](formal/Examples.v#L91) · [c02_F2_field](formal/Examples.v#L145) · [c02_xor_over_F2](formal/Examples.v#L155) |
| VI-C03 | Шестицикл без невырожденных прямоугольников имеет циркуляцию 1. | [c03_no_rectangle](formal/Examples.v#L21) · [c03_cycle_weight](formal/Examples.v#L105) · [c03_hex_nonadditive](formal/Examples.v#L108) |
| VI-C04 | Удаление любого угла оставляет путь из трёх рёбер. Предъявлено разложение для любых оставшихся весов. | [c04_remaining_path](formal/Examples.v#L30) · [c04_all_weights_after_deletion](formal/Examples.v#L118) |
| VI-C05 | Четыре раздельных ребра отображаются на полный квадрат. Исходные веса аддитивны, точно факторизованный XOR при 1+1≠0 неаддитивен. | [c05_image_is_square](formal/Examples.v#L42) · [c05_matching_compression](formal/Examples.v#L129) |
| VI-C06 | На четырёх равновероятных мирах взаимная информация с первым битом, вторым и парой равна (0, 0, 1) для XOR и (½, ½, 3/2) бита для суммы. | [c06_fair_independent_bits](formal/Information.v#L33) · [shannon_entropy_certificate](formal/Information.v#L94) · [c06_xor_mutual_information](formal/Information.v#L129) · [c06_sum_mutual_information](formal/Information.v#L136) |

## Представление и границы

Граф задан списками вершин и рёбер с разрешимым равенством идентификаторов. Списки для подсчёта не содержат повторов и включают оба конца каждого ребра в множество вершин. В двудольном случае концы лежат в разных слагаемых суммы типов. Алгоритм присоединяет ребро к лесу, когда его концы лежат в разных компонентах. Список корней содержит по одному представителю компоненты, включая изолированные вершины.

В VI-T06 равенство классов означает, что разность двух функций на носителе есть градиент. Для каждой хорды построен класс единичного веса. Проверены линейность координат, возможность задать их независимо, разложение каждого класса и единственность коэффициентов. При подсчёте натуральной размерности сначала складываются m и k, затем вычитается n. В VI-T08 перестановка рёбер позволяет сначала обработать меньший носитель. Новые хорды дают базис ядра ограничения при любом исходном порядке перечисления рёбер.

C06 усредняет собственную информацию по четырём атомам. Для каждого успешно вычисленного значения проверено равенство p·2ᵏ=1. Этого достаточно для всех наблюдений в C06. Для массы 3/4 вычислитель сообщает, что значение вне его области. Общая вещественная теория энтропии и разложение PID остаются за пределами результата.

~~~bash
bash verification/check-rocq.sh --update-reports
node verification/test-verification.mjs
~~~

## Исходная передача до машинной проверки

11 ручных результатов, 6 контрмоделей, 16 исходных формальных целей. Машинная проверка не проводилась. Конечный эксперимент выполнен JavaScript: все двудольные подграфы 3×3, все бинарные веса на рёбрах, независимая проверка знаковых сумм простых циклов и остовных остатков. Проверены также монотонность размерности при ограничении и добавлении ребра. Результаты (категории пересекаются):

```json
{
  "verticesPerPart": 3,
  "weightedSupports": 19683,
  "nonadditive": 11040,
  "nonadditiveWithoutRectangleWitness": 264,
  "restrictionPairs": 19683,
  "edgeAdditions": 2304,
  "maxBeta": 4,
  "discrepancies": 0
}
```

Второй тест добавления ребра проверяет допустимость приращения β; равенство с изменением k следует из определения β. Перебор не заменяет доказательство размерности факторпространства или теорему для произвольных весов.

```bash
make -C SURK-VI-v1.0/formal all
(cd SURK-VI-v1.0/formal && rocq check -silent -o -Q . SURKVI SURKVI.Joint SURKVI.Additive SURKVI.Audit)
node SURK-VI-v1.0/checks/finite.mjs
```

Codex: сохранить 199 проверенных целей; проверить все новые. Формализовать VI-T03–T09 на конечных графах с явно данными конечностью, остовным лесом и алгебраической структурой; при необходимости разбить результат на леммы и отметить неполное покрытие. Обязательны C01–C05; C06 допускает отдельный вероятностный профиль, не подменять его целочисленной моделью. Сверить точные типы и исходный смысл. Если универсальная автоматизация ещё не реализована, завершить ранее согласованное задание отдельно либо подключить новую библиотеку к имеющемуся CI; не тратить математический бюджет на косметическую отчётность. Обновить HANDOFF и открытые вопросы, машинные результаты на основании фактического запуска. Следующий этап — SURK-VII.
