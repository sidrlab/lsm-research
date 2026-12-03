# PD-FINAL-R4 — воспроизводимые контрпримеры

Объект: `55f35ea08fb13a5366129b5e6b45458299ddfe8a`. Статусы машинной проверки
смотреть в [VALIDATION](VALIDATION.md); наличие текста Qed само по себе
не является KERNEL VERIFIED. На c3bd689 проверены ядром все 19 claims
Counterexamples и 23 claims FiniteCarrier (42 замкнутых Print Assumptions);
На 048158c дополнительно проверены 5 claims AdapterCore: всего **47/47**
с замкнутыми assumptions и rocq check PASS. Эти claims не включают
полные исходные run/cost/rank теоремы R3.

## Воспроизведение

Из Git-репозитория, в Rocq 9.3.0 / OCaml 5.4.1 / rocq-stdlib 9.2.0:

```bash
git fetch origin 55f35ea08fb13a5366129b5e6b45458299ddfe8a
ref=$(mktemp -d)
git archive 55f35ea08fb13a5366129b5e6b45458299ddfe8a | tar -x -C "$ref"
opam exec -- bash SURK-VIII-v1.0/diagnostics/pd-final-r4/run.sh "$ref" /tmp/pd-r4-results
```

Здесь /tmp используется только для промежуточных результатов. Для сохранения
передать свой каталог результатов. Скрипт не редактирует ref и не подключает
черновики или регрессии к защищённому корпусу. В GitHub Actions это job
`regressions` workflow `PD-FINAL-R4 isolated audit`.

### Доверенная граница извлечения

`extract.py` извлекает **определения** из точного R3, без прежних теорем и
`Admitted`. Исходные файлы, имена и SHA-256 каждого извлечённого фрагмента
фиксируются в `extraction.json`. Тела критических words/coordC/LArows/
LAAccept/signature/state_of/CBpolicy не переписываются.

Исключения явные:

1. У R3 `node_dec` допущен; здесь он реализован `decide equality` + bool_dec
   с прозрачным `Defined`. Не импортируется его аксиома из R3.
2. В slice для `authentic` вынесен явный параметр n, тело прежнее.
3. Только для control-flow проверки CBpolicy тип стоимости специализирован
   локальным `Cost=unit`, `C _=nat`. Это **не** доказательство исходных Cost
   laws и не импортированный оригинальный run. Теорема утверждает, что тело
   политики возвращает Read при completed=[], а не существование исходного запуска.
4. `SourceSound` воспроизводит универсальный контракт LinearAccess.Sound
   для конкретных извлечённых C28-определений. Исходные proofs Sound не импортируются.

Новые claims проверяются `Print Assumptions` (ожидается Closed under the global
context для каждого) и `rocq check`. Нельзя подменять этот отчёт проверкой
assumptions исходных 805 дырявых констант.

## CE-R4-01. Нулевой носитель и неверная длина

`Counterexamples.words_empty`: для всякого m words m=[].
База пуста; три отображения пустого списка и их конкатенация пусты.
Отсюда `dimension_zero` и `coordinate_nonempty`: nC=0 и coordC k v=[true]
для **любого** v. `invalid_coordinate` и `not_wellformed_rows` опровергают
универсальный row-clause WellFormed на состоянии initial.

Замена только базы даёт при m=2 список длины 9 с повторами [false] и [true],
тогда как закрытый шар глубины 2 имеет 7 вершин.
`base_only_duplicate` доказывает ¬NoDup этого списка.

Даже для правильного конечного L старая функция pos при v∉L возвращает |L|,
а старая формула координаты даёт `false^|L| ++ [true]`, длина |L|+1.
Это дополнительный ручной контрпример к «исправить только words».

## CE-R4-02. Первая установка и Sound

`empty_initial_signature`: signature initial v=[] для любого v, независимо
от носителя, поскольку LArows initial=[].

`no_first_mount`: LAAccept initial q y c требует y=[p], что несовместимо с
install_step guard y=signature initial v. В LinearAccess любой query_step
сохраняет st; индукция по числу чтений сохраняет пустой вложенный auth.
`no_mount_after_queries` формализует этот invariant на изолированном
отношении проекции состояния (`query_stays`), **не на оригинальном LA.run**.
Локальное противоречие guard проверяется на самих извлечённых определениях.
Полная теорема об оригинальном run остаётся задачей интеграции.

`sound_false` выбирает:

- s=frame root [] [(root,true)] [] 0;
- q=[] (authentic и consistent вакуумно);
- v=[] (valid nC, ибо nC=0);
- y=[true], c=Direct.

LAAccept истинен, а signature s v=[false]. В Sound нет предпосылки
«s достижимо» или «auth s authentic v»; подстановка run_auth недопустима.
Даже после исправления носителя аналогичный пример с нулевым миром остаётся:
поддельный auth не превращается в достоверное публичное знание.

`no_complete_initial`: пустую signature нельзя принять вообще. Так как
rows initial=[] и sub [] [] рефлексивно, первоначальный адаптер не может
удовлетворять CompleteLinear.

## CE-R4-03. Кванторы, абляция, зависимый профиль

Ручной двухшаговый C28 trace при k=1: Read root, затем Install (θ root) Direct.
Оба guard вычисляются в true. В LA первая установка невозможна, значит
C28_LA_independent ложна при k=1. При k=0 это не контрпример.

Для dependent_coding взять θ≡true: valid_theta Dependent, но dot [true] []=false
не равно θ root. Для dependent_span отсутствие rank-равенства — дефект
контракта, не опровержение самого включения.

`repeated_root_reads`: в CutAfterFirst два Read root дают |auth|=2.
Это опровергает комментарий о максимуме длины auth=1, но не вакуумную
импликацию C28_LA_cut_rank с недостижимой предпосылкой succeeds 2.
Объяснение невозможности второй установки: после первой current=[b], а
trusted-история содержит только корень; Direct на current отвергается,
DependentRoot в Independent тоже отвергается. Повторное чтение корня
этого не меняет. Общая theorem о run требует отдельного завершения.

## CE-R4-04. Span против координат

У n=2 векторы u=(1,0), v=(0,1), w=(1,1). w∈span[u;v], но w не равен u или v.
C28 Read принимает Node, не произвольный row. Паритет w можно симулировать
двумя физическими чтениями u,v с XOR, но не переносить цену «одно чтение».
`parity_determined_by_coordinates`: любые два мира с одинаковыми u/v-ответами
имеют одинаковый w-ответ. Поэтому фраза R3 об их различении посредством w
неверна. Факт различия классов запросов при этом остаётся верным.

## CE-R4-05. Обратная хронология

Для State=list bool, root=[], phi s y=s++y:

```
state_of [false;true] = [true;false]
chronological       = [false;true]
```

`reversed_history`, `chronological_history_differs` — вычислимые свидетельства
точного дефекта state_of. Они не являются полной инстанциацией run_projection.
Корректный decoder — fold_left phi по одноэлементным блокам в публичном порядке.

## CE-R4-06. CBpolicy не монтирует

`CBpolicy_reads_when_no_mount` и `CBpolicy_cannot_first_mount` используют
извлечённое тело CBpolicy. В оригинальном LA query_step сохраняет completed.
Из начального completed=[] политика поэтому всегда выбирает Read. Обе
конъюнкции run в Public_not_exact_factor недостижимы. Исправленная политика
должна проверять known, а после первого Mount останавливаться.

## CE-R4-07/08. Графовая передача и payload

R4-07: в RHS operational_transfer нет enabled/step/next/trace/good/safe/
progress/terminal/H. Даже существование успешных реализаций и сюръекция
не отражают свойство для каждого фиксированного прообраза. Это проверка
типа/логики, **не завершённый Rocq-контрпример всего GraphFactors**.

R4-08: положим F=negb, A(c)⇔c=false, B(c)⇔c=true, C=A.
Для (A,B) и (B,C) оба направления принятия через F истинны; для (A,C)
через F ложны. `certificate_composition_obstruction` и `twice_flip_not_once`
проверяют эту алгебру без допущений. R3 proof sketch композицией получает F²,
а обещает F. Полный GraphFactors countermodel с конкретными presentations,
масками и протоколами ещё OPEN; не выдавать алгебраическую регрессию за него.
Безопасный вариант исправления: индексировать relative-перенос явным
переводчиком, при композиции использовать F_YZ∘F_XY. Это изменение формального
контракта должно быть явно зарегистрировано, не скрыто в доказательстве.
