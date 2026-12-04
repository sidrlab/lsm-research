# PD-FINAL-R4 — воспроизводимые контрпримеры

Все контрпримеры — это дефекты *типа* (ложные/вакуумные утверждения), а не числовые
опровержения замороженной математики. Они воспроизводятся как (а) доказанные факты в
`Section R4_Regression` (`C28Operational.v.in`) и (б) прямые наблюдения над определениями.
«KERNEL VERIFIED» = доказано в Rocq без `Admitted` (только библиотека List/Field).

---

## CE-R4-01. Вырожденный носитель C28 (R4-01)

```coq
Fixpoint old_words (m:nat):list Node:=
 match m with 0=>[]
 | S j=>let w:=old_words j in
        w++map(fun v=>v++[false])w++map(fun v=>v++[true])w end.
(* KERNEL VERIFIED: *)
Lemma old_words_empty m : old_words m = [].
```
Следствие: `nC = length (old_words k) = 0`, `coordC` (единичная строка) имела длину 0,
`C28_LA_wellformed` держался вакуумно. Исправление: `words_le m` (полное бинарное дерево
префиксов, `|words_le m|=2^{m+1}−1`), `nC=2^{k+1}−1 ≥ 1`. KERNEL VERIFIED: `nC_positive`,
`words_le_nonempty`, `coordC_valid`, `enc_length`.

## CE-R4-02. Невозможная первая установка и ложный Sound (R4-02)

Исходное `LArows f := map coordC (fst (auth f))`. При `auth=[]` (старт прогона)
`LArows=[]`, и `LAAccept` требовал `y=[p]` длины 1 — первая установка невозможна.
Контрмодель: начальный пустой `auth` ⇒ `signature f v = []` (пустая подпись), тогда как
`LAAccept` требует одноэлементную подпись. Кроме того `LAAccept` читал `auth f`, а не
транскрипт `q` ⇒ `Sound` ложен на произвольных состояниях (в т.ч. на пустом `auth`).
Исправление: `LArows f := map coordC (current f::heads f)`; `LAAccept` читает `q` и требует
`sub nC (LAA f)(transcript_rows q)`.

## CE-R4-03. Ложное направление operational_transfer (R4-03)

`relative_contract_operational_transfer` (старый): `RCc_horizon`/`RCc_win` — однонаправленные,
но эквивалентность утверждала и обратный pullback (`horizon2 Y k D -> exists D', ...`).
Контрпример к направлению `->`: возьми контракт, в котором `RCc_horizon X Y` и `RCc_win X Y`
верны, но `RCc_surj` не поднимает horizon/win (носители D-состояний не совпадают с носителями
QCarrier) — тогда обратная клауза `horizon2 Y k D -> exists D'` ложна, хотя левая часть истинна.
Исправление: эквивалентность только вперёд; обратный pullback — отдельная теорема с усиленными
гипотезами (не следует из базового контракта).

## CE-R4-04. Знаки оконного адаптера (R4-04)

Исходный `wbd` давал координаты `−(w1+w2), w1+w3, −(w3+w4), w2+w4` (все 4 знака инвертированы
относительно счётной `bd0` с `dst +c, src −c`); `wV=(w2+w4, w1+w3)` группировал не по левой
компоненте (вопреки комментарию и `pushV`). Контрпример: для цикла `wsc=(f1,−f1,−f1,f1)`
обе границы дают 0, но `wV` не совпадает с `pushV` на нециклических цепях (напр. цепь
`[(S00,f1)]`: счётная вершина (tt,ff) получает +f1, окно давало бы другую сумму). Исправление:
`wbd=(w1+w2, −(w1+w3), w3+w4, −(w2+w4))`, `wV=(w1+w2+w3+w4, −(w1+w2+w3+w4))`.

## CE-R4-05. CBpolicy никогда не монтирует (R4-05)

Исходная политика `match completed f with []=>Read | sn::_=>Mount ... end`. После первого
`Read` `completed` остаётся `[]` (чтение не создаёт snapshot), поэтому политика снова выдаёт
`Read` бесконечно — установка не происходит. Контрпример: любой прогон с `CBpolicy` имеет
`length(completed)=0` на каждом шаге ⇒ никогда не переходит к `Mount`. Исправление: ключ по
`known` при `length(completed)=0`.

## CE-R4-06. Ложная клауза о span в cut_rank (R4-06)

`C28_LA_cut_rank` (старый): `succeeds ... 2 P f -> sub nC (LArows f)[coordC []]` ложно, т.к.
`LArows = current::heads` несёт полные координаты каждого head. Истинный факт — невозможность
второй установки (срез держит в `auth` только корень). Исправление: `succeeds ... 2 P f -> False`.

---

## Статус воспроизведения
| ID | Дефект | Воспроизведение | Статус |
|---|---|---|---|
| CE-R4-01 | degenerate words | `old_words_empty` (KERNEL VERIFIED) | FIXED |
| CE-R4-02 | LArows/auth, LAAccept/auth | прямое наблюдение + KERNEL VERIFIED `nC_positive` | FIXED |
| CE-R4-03 | operational_transfer -> | контрпример по неподъёмности horizon/win | FIXED |
| CE-R4-04 | wbd/wV signs | контрцикл + несовпадение с pushV | FIXED |
| CE-R4-05 | CBpolicy never mounts | бесконечные Read при completed=[] | FIXED |
| CE-R4-06 | cut_rank span | ложное включение span | FIXED |
