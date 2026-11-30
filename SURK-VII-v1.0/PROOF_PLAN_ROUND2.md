# SURK-VII · план доказательств второго цикла

Astra получила ветку `surk-vii` на `87a6e9b6de7c00ba502c98e57d4d864e57c08f25`. Формальные исходники первого цикла соответствуют `e9f0190ea2281a8c3a9c943f44fdf715e93188e8`. Из оставшихся 13 задач двенадцать имеют законченные доказательства исходных типов в изолированной копии. Для тринадцатой, C02, доказана точная эквивалентность с LPO. На стадии передачи в зарегистрированном корпусе 103 из 116 исходных целей. [Аудит исходной вершины](https://github.com/sidrlab/lsm-research/actions/runs/46369983575) · [Реестр](OBLIGATIONS.md)

## Зависимости и порядок интеграции

| Порядок для Sol | Модули второго цикла | Получаемый результат |
|---|---|---|
| 1 | `C02` из `Streams`, независимо от остальных | Точная конструктивная граница и предложение для автора. |
| 2 | `Blocks → Numeric → Search → Arithmetic` | Размещение и отражение физических шагов, сохранение регистров, ограниченная рекурсия, поиск, пары и их проекции. Исходная точка — проверенный `Jump`. |
| 3 | `Interpreter` из `Arithmetic` и `Machine` | Виртуальная память, интерпретатор на произвольных кодах, композиция и вызов обыкновенной программы из оракульной. |
| 4а | `FormulaFold → Effective` поверх `Interpreter` | Семь исходных A02. Для A02-07 достаточно общего вызова и пары. A02-03 и A02-06 собираются независимо друг от друга. |
| 4б | `Specialize → Limit` поверх `Interpreter` | Четыре исходных XSH. После интерпретатора XSH-07 математически независима от специализатора, XSH-06 использует XSH-05. |
| 5 | `Assembly` из `Effective` и `Limit` | Независимые Шёнфилд и строгий скачок подставляются в условную C10. |

Нумерация, инструкции, оракул, стабильность и исходные формулы взяты из согласованных модулей. Все вставки находятся в `drafts/round2/*.v.in`. Для интеграции Sol может перенести их как отдельную цепочку модулей с явными импортами. В таком размещении достаточно указать новые полные имена в карте главы. Если потребуются в точности пути вида `SURKVII.Machine.t10_effective`, Sol придётся предварительно выделить общие семантические леммы в отдельный модуль. Сейчас `Interpreter` использует `Machine`, и обратный импорт из `Machine` в слой компиляции создаст цикл. Условия исходных типов, проверка глобальных предпосылок и сверка предыдущих имён сохраняются при переносе. [Вычислительные конструкции и инварианты](COMPUTABILITY_FOUNDATIONS.md)

## Тринадцать исходных целей

Сигнатуры ниже воспроизводят первый цикл. Статус IMPLEMENTED означает законченный, локально проверенный материал для интеграции. Статус VERIFIED в проекте относится к зарегистрированному корпусу. При каждом типе указан способ построения свидетеля либо вывода следствия.

### VII-M01-02 · c02_event

~~~coq
Theorem c02_event : StableQ full has_one /\ ~ LocalQ full has_one.
~~~

**BLOCKED для исходной сигнатуры.** Из любой стабилизации берём стадию `N` и разбираем конечный бит на ней. Получается `forall x, has_one x \/ ~has_one x`. Обратно, по этой LPO один префиксный ученик стабилизируется со стадии `S j` при свидетеле `j` и со стадии 0 при отрицании существования. Нулевой поток и единичный импульс в позиции длины префикса опровергают локальность. Проверены `c02_stable_iff_lpo`, `c02_original_iff_lpo` и альтернатива `c02_event_with_lpo`. Автору остаётся выбрать профиль исходной задачи. [Экспертиза и контрмодели](C02_REVIEW.md) · [Доказательство](drafts/round2/C02.v.in#L42)

### VII-A02-01 · simulation_compiler

~~~coq
Lemma simulation_compiler f h : effective_matrix f -> seqcomputable h ->
  seqcomputable (simulate f h).
~~~

**IMPLEMENTED.** На входе `m` вызвать генератор `h`; числовым обходом `width` вычислить именно `r=schedule m (h m)`. Второй обход того же кода заменяет старый атом его номером в старом языке, новый — кодом `f r k` из вызова программы матрицы на `pack r k`. Вне треугольника используется код ложного литерала. На каждом встречающемся новом атоме `k≤r` по `schedule_bounds`. Леммы `fold_code_valid`, `width_valid`, `guard_on_formula` и `syntax_valid` дают равенство **кодов формул** с авторской `simulate`. Повторный вызов тотального генератора допустим. Зависимости программы — `r_call_empty`, пары и числовой обход. [Доказательство](drafts/round2/Effective.v.in#L53)

### VII-A02-02 · old_syntax_compiler

~~~coq
Lemma old_syntax_compiler h : seqcomputable h ->
  seqcomputable (fun n => subst (fun i => Var (oldidx i)) (h n)).
~~~

**IMPLEMENTED.** Вызов `h(n)` и один обход `syntax`. Литералы и связки собираются по исходной нумерации, переменная `i` превращается в код `Var (2*i)`. Структурная индукция `syntax_valid` и числовая индукция `fold_code_valid` дают требуемую последовательность при произвольном тотальном генераторе. Матрица и классические условия здесь не требуются. [Доказательство](drafts/round2/Effective.v.in#L9)

### VII-A02-03 · t10_effective

~~~coq
Theorem t10_effective {W} (a q : Obs W) f :
  good a q f -> effective_matrix f -> agrees_level effectiveS a (tagged a q).
~~~

**IMPLEMENTED.** От старого языка к размеченному применяется A02-02 и `eval_old`. Для обратного перехода применяется A02-01. В мире `w` берётся максимум срока старта правильных ответов ученика и срока из `t07_stage`. На каждой дальнейшей стадии значение формулы совпадает со значением исходной размеченной формулы. Такой максимум используется только в доказательстве `settles`. [Доказательство](drafts/round2/Effective.v.in#L66)

### VII-A02-04 · t11_singletons

~~~coq
Theorem t11_singletons P : LocalQ singletonObs P /\
  (effectiveS singletonObs P <-> limit_num P).
~~~

**IMPLEMENTED.** Для локальности подходит префикс длины `S e` из `singleton_local`. В прямом направлении программно вычисляем `z n e=ev (h n) (singletonObs e)`. За разбор и булевы операции отвечают `r_fold_code`, `eval_rules` и `on_singleton_correct`. В обратном направлении цикл по `k=0,…,n` обрабатывает `i=n-k` и ставит очередную дизъюнкцию перед уже готовым хвостом. Так получается точный правый свёрточный код `singleton_formula z n`, включая литерал false на нулевом бите. После стадии `max N e` его значение совпадает с правильным `z n e` по `singleton_limits`. Обе программы конструктивны. [Доказательство](drafts/round2/Effective.v.in#L118)

### VII-A02-05 · c10_conditional

~~~coq
Theorem c10_conditional : DecProp -> ShoenfieldLimit -> JumpSeparation ->
  (effectiveS singletonObs haltset /\ ~ relative_decides empty_oracle haltset) /\
  (LocalQ singletonObs jump2 /\ ~ effectiveS singletonObs jump2).
~~~

**IMPLEMENTED.** Из `DecProp` получаем имя `haltset`. Один оракульный запрос даёт `haltset_reduces_self`. Внешний контракт Шёнфилда и A02-04 дают эффективную стабилизацию первого скачка. `haltset_not_decidable` применяет строгость к пустому оракулу. Для второго скачка локальность следует из `singleton_local`; эффективная стабилизация дала бы через A02-04 и тот же контракт запрещённую `jump2_not_reduces` сводимость. Совпадение скачков при разных именах обеспечено исходной `jump2_named`. [Доказательство](drafts/round2/Effective.v.in#L129)

### VII-A02-06 · t11_shoenfield_conditional

~~~coq
Theorem t11_shoenfield_conditional P : ShoenfieldLimit ->
  (effectiveS singletonObs P <-> reduces P haltset).
~~~

**IMPLEMENTED.** Для фиксированного `P` композиция эквивалентности A02-04 с переданной `ShoenfieldLimit P` даёт обе импликации. Самостоятельное доказательство контракта готовится в другой ветви зависимостей. [Доказательство](drafts/round2/Effective.v.in#L140)

### VII-A02-07 · c10_no_computable_modulus

~~~coq
Theorem c10_no_computable_modulus : JumpSeparation ->
  forall (z : nat -> nat -> bool) (m : nat -> nat),
  computes empty_oracle (fun i => let '(n,e) := unpack i in bitnum (z n e)) ->
  computes empty_oracle m ->
  ~ (forall e n, m e <= n -> (z n e = true <-> haltset e)).
~~~

**IMPLEMENTED.** Подставляем `n=m e`. Вычислимый кандидат точного ответа — `fun e=>z (m e) e`. Числовой код декодера составляют вызов программы `m`, `pack`, вызов программы `z` и возврат бита. Гипотетический срок даёт `names haltset` для этого потока. Получается прямое противоречие с `haltset_not_decidable`. Требуются только `r_call_empty`, `r_z`, `r_computes` и переданная строгость. [Доказательство](drafts/round2/Effective.v.in#L143)

### VII-XSH-05 · parameterized_change_search

~~~coq
Lemma parameterized_change_search (z : nat -> nat -> bool) :
  computes empty_oracle (fun i => let '(s,x) := unpack i in bitnum (z s x)) ->
  exists idx : nat -> nat -> nat,
    computes empty_oracle (fun i => let '(s,x) := unpack i in idx s x) /\
    forall s x, haltset (idx s x) <-> exists t, s <= t /\ z t x <> z s x.
~~~

**IMPLEMENTED.** При данном коде тотальной `z` строим фиксированное тело. На параметре `p=pack s x` оно перебирает `k=0,1,…`, вычисляя два бита `z (s+k) x` и `z s x`. Тест возвращает ноль ровно при различии. Полагаем `idx s x=spec_index (seek_cmd 1 test) p`. `r_spec` даёт один генератор числовых индексов. По `special_run_iff` фактический вход освобождается загрузчиком, поэтому подстановка собственного индекса корректна. При свидетеле `t` поиск завершается не позднее кандидата `t-s` по `search_forward`. Из факта остановки `lower_reflect` и `search_sound` восстанавливают успешный кандидат и свидетель `s+k`. Доказано полное «тогда и только тогда». [Доказательство](drafts/round2/Limit.v.in#L13)

### VII-XSH-06 · limit_to_halting_oracle

~~~coq
Lemma limit_to_halting_oracle : DecProp -> forall P : Pred nat,
  limit_num P -> reduces P haltset.
~~~

**IMPLEMENTED.** Выбираем из `DecProp` поток `o`, именующий `haltset`, и поток `b`, именующий `P`. На входе `x` программа последовательно спрашивает `o (idx s x)`, начиная с нуля. Первый отрицательный ответ завершает поиск и возвращает `z s x`. Если `N` — стадия стабилизации для `x`, значения на всех стадиях после `N` совпадают с битом на `N` по булевой экстенсиональности, так что уже ответ на запрос при `N` отрицателен. При любом отрицательном ответе изменение исключено по XSH-05. Сравнение со стадией `max s N` доказывает правильность. Числовой индекс строят `r_until`, `r_ask`, обычный вызов генератора индексов и `r_z`. Имя `b` входит только в доказательство спецификации декодера. [Доказательство](drafts/round2/Limit.v.in#L68)

### VII-XSH-07 · halting_oracle_to_limit

~~~coq
Lemma halting_oracle_to_limit : DecProp -> forall P : Pred nat,
  reduces P haltset -> limit_num P.
~~~

**IMPLEMENTED.** Из сводимости берём имя `o`, поток ответов и индекс `e` декодера. Единое числовое приближение есть исходная `stage_decision e`. `r_stage` строит его индекс двойной ограниченной симуляцией; `uniform_bounded_stage` позволяет подавать на вход также сам код `e`. `finite_oracle_trace` даёт конечные запросы истинного запуска. По `finite_halting_approx` все ответы на них правильны с общей стадии. После максимума этой стадии и топлива воспроизводятся истинный след и результат по `bounded_oracle_converges`. Аргумент `DecProp` в этом направлении не используется и сохранён в исходном типе. [Доказательство](drafts/round2/Limit.v.in#L59)

### VII-XSH-08 · shoenfield_independent

~~~coq
Theorem shoenfield_independent : DecProp -> ShoenfieldLimit.
~~~

**IMPLEMENTED.** При одном явно переданном `D:DecProp` к каждому предикату применяются XSH-06 и XSH-07. Оба используют одни и те же `run`, `haltset` и попарную кодировку. В цепи имеется независимое доказательство классификации для принятой машины. [Доказательство](drafts/round2/Limit.v.in#L96)

### VII-AS01-02 · c10_with_verified_jumps

~~~coq
Theorem c10_with_verified_jumps : DecProp ->
  (effectiveS singletonObs haltset /\ ~ relative_decides empty_oracle haltset) /\
  (LocalQ singletonObs jump2 /\ ~ effectiveS singletonObs jump2).
~~~

**IMPLEMENTED.** Терм `c10_conditional D (shoenfield_independent D) jump_strict_independent` подставляет XSH-08 и ранее проверенную диагональную строгость в A02-05. В итоговом типе остаётся только исходный локальный аргумент `DecProp`. Каждая из двух ветвей проверяется до сборки. [Доказательство](drafts/round2/Assembly.v.in#L6)

## Воспроизведение локальной проверки

Из корня с Rocq 9.3.0, rocq-stdlib 9.2.0, OCaml 5.4.1, Python 3 и ripgrep. Код ниже компилирует оригинальные проверенные зависимости и новые файлы только во временном каталоге. Независимый контрактный модуль берёт 12 типов прямо из шаблонов первого цикла; для C02 берётся та же исходная конъюнкция как левая часть эквивалентности. Ни одна проверка не импортирует исходные шаблоны с открытыми целями.

~~~bash
set -eu
root=$PWD
drafts=$root/SURK-VII-v1.0/drafts
stage=$(mktemp -d)
echo "$stage"
cd "$stage"
base_modules='Language Semantics Levels Substitution JointApprox Extension Streams MachineModel MachineTrace Jump Machine'
round2_modules='C02 Blocks Numeric Search Arithmetic Interpreter Specialize Limit FormulaFold Effective Assembly'
for m in $base_modules; do
  cp "$root/SURK-VII-v1.0/formal/$m.v" .
  rocq compile -q -Q . SURKVII "$m.v" >>build.log 2>&1
done
for m in $round2_modules; do
  cp "$drafts/round2/$m.v.in" "$m.v"
  rocq compile -q -Q . SURKVII "$m.v" >>build.log 2>&1
done
python3 - "$drafts" <<'PY'
from pathlib import Path
import re, sys
d = Path(sys.argv[1])
originals = {'Effective':'Machine', 'Limit':'ExternalShoenfield', 'Assembly':'ExternalAssembly'}
audit = ['From SURKVII Require Import Streams C02 Effective Limit Assembly.', 'Set Universe Polymorphism.']
targets = 0
for module, old in originals.items():
    for ident, name in re.findall(r'\(\* (VII-[\w-]+) \*\)\s*(?:Lemma|Theorem) (\w+)', Path(module+'.v').read_text()):
        decl = re.search(r'^(?:Lemma|Theorem) '+name+r'\b([^.]*)\.', (d/(old+'.v.in')).read_text(), re.M)
        assert decl, (ident, name)
        audit += ['Lemma contract_'+name+decl[1]+'.', 'Proof. apply '+module+'.'+name+'. Qed.']
        targets += 1
assert targets == 12
c02 = re.search(r'^Theorem c02_event\s*:\s*([^.]*)\.', (d/'Streams.v.in').read_text(), re.M)[1]
audit += ['Lemma contract_c02 : ('+c02+') <-> stream_LPO.', 'Proof. exact c02_original_iff_lpo. Qed.']
names = [p.name.removesuffix('.v.in')+'.'+n for p in sorted((d/'round2').glob('*.v.in'))
         for n in re.findall(r'^\s*(?:Lemma|Theorem) (\w+)', p.read_text(), re.M)]
audit += ['Print Assumptions '+n+'.' for n in names]
Path('Round2Audit.v').write_text('\n'.join(audit)+'\n')
Path('expected-count').write_text(str(len(names)))
PY
rocq compile -q -Q . SURKVII Round2Audit.v >assumptions.log 2>&1
test "$(rg -c '^Closed under the global context$' assumptions.log)" = "$(cat expected-count)"
rocq check -Q . SURKVII -o SURKVII.Round2Audit >kernel.log 2>&1
rg -F 'Modules were successfully checked' kernel.log
rg -Fx '* Axioms: <none>' kernel.log
cat expected-count
~~~

Контрольный прогон занял 34,86 с вместе с компиляцией зависимостей, проверкой исходных типов, `Print Assumptions` и независимым `rocq check`. В 11 шаблонах 150 именованных доказательств. Все 150 запросов вернули `Closed under the global context`, ядро сообщило `Modules were successfully checked` и `Axioms: <none>`. Отдельный зарегистрированный прогон `bash verification/check-rocq.sh --update-reports` с Node.js 22.22.2 занял 67,36 с. Приняты 651 доказательство, 70 модулей, восемь библиотек и восемь конечных сценариев. Сверены SHA-256 всех 70 модулей с объектами Git формальной базы и записи 651 доказательства с предыдущим локальным отчётом. Длительность CI фиксируется отдельно для каждого опубликованного SHA. Токены, стоимость и активное время проектирования интерфейс не измерил.
