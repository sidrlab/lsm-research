# PD-FINAL-R4 · атомарная контрольная точка · 2026-12-03

R4 **OPEN / REVISION REQUIRED**. Ветка сессии `arena/6fed99c5-lsm-research`, база `9da5efb0bb619fb3c89973a6a1143ef61f69eb70`, НЕ ветка R3. Аудируется read-only снимок `55f35ea08fb13a5366129b5e6b45458299ddfe8a`, доступный через `git fetch origin <sha>` и `git archive`. Исходный R3 и корпус 801/81/8 не импортированы в текущую ветку; её прежний корпус сохранён. Добавлены только R4-overlay документы и изолированная диагностика.

- Читать [AUDIT](SURK-VIII-v1.0/PD_FINAL_R4_AUDIT.md), [COUNTEREXAMPLES](SURK-VIII-v1.0/PD_FINAL_R4_COUNTEREXAMPLES.md), [RESPONSE](SURK-VIII-v1.0/PD_FINAL_R4_RESPONSE.md), затем [OBLIGATIONS](SURK-VIII-v1.0/OBLIGATIONS.md) и [VALIDATION](SURK-VIII-v1.0/VALIDATION.md).
- Подтверждены: words=[] и неверные координаты; нет первого LA-монтажа; Sound ложен; типы не утверждают обещанный cost/rank transfer; state_of разворачивает историю; CBpolicy не монтирует. Графовый operational-transfer теряет условия; certified composition даёт F², не обещанный F.
- Локальные кандидаты: раздельные уровни/шары и тотальные координаты; transcript-based direct verifier. Полный C28↔LA адаптер, CompleteLinear/span, uniform policy/cost/rank и графовая контринстанциация/ремонт ещё OPEN.
- На `048158c41bd948f15cbe6cafe511d1deae9d4120` R4 CI 47224197176 и Research verification 47224196987 **SUCCESS**: 47 isolated claims KERNEL VERIFIED (23+19+5), 47 замкнутых assumptions, rocq check PASS; reference 33/33 и 801/81/8 PASS. Это не semantic close-out. Финальный отчётный SHA повторно проверяется после push.
- `diagnostics/pd-final-r4/*.v.in` создают `.v` только во временном каталоге. Rocq 9.3.0 / OCaml 5.4.1 / Stdlib 9.2.0 проверяются в GitHub CI; локально этих инструментов нет. Команды и exact-SHA CI — в VALIDATION. Не считать промежуточные failing proofs KERNEL VERIFIED.
- Source inventory: 204 entries, большинство OPEN/NOT_REVIEWED; это НЕ полный построчный аудит 278 compiler additions. Не повторять закрытие O-D1/O-REUSE/L-GRAPH только по элаборации 33/33.
- PD-39, H09, общие N01/N04, realizability primary sources и авторские R05-05/lem/coordinate_system/§10 R3 остаются OPEN. Без merge, без 0.6, без новых аксиом и полной механизации.

---

# Передача исследования ChatGPT

1. **Что проверено.** Rocq принял 22 модуля. Все 73 теоремы, леммы и примера прошли аудит заявленных предпосылок и проверку библиотек. По разделам получено 20 результатов GSF, 20 SURK-I, 16 SURK-II и 17 SURK-III. Конечные проверки воспроизвели архивные результаты. [Реестр доказательств](THEOREM_REGISTRY.md)
2. **Какие ошибки обнаружены.** Конечные модели GSF не типизировались при фиксированном универсуме. В SURK-I не завершались доказательства равенства наблюдений и симметрии эквивалентности. В SURK-II не проходила рефлексивная ветвь индукции. Первичный аудит GSF пропускал шесть результатов. [Диагностика и история](VERIFICATION_REPORT.md)
3. **Что исправлено.** В секциях Reachability и ExactAbstraction включён полиморфизм универсумов. В witnessed_reconstruction использовано равенство через общее наблюдение, в inverse_preserves_relation — обе проекции iff, в stable_common — непосредственное доказательство обоих направлений. Audit.v GSF расширен до 20 целей. Сигнатуры всех утверждений сверены с исходным архивом.
4. **Что требует пересмотра.** Для перехода от однозначного графа к функции в GSF-T03 требуется явный принцип описания. При обобщении SURK-II нужно установить условия замены данного сечения факторизацией на образе. При обобщении SURK-III требуется проверить переход от бинарной сигнатуры к многосортной. [Предпосылки](AXIOM_REGISTRY.md)
5. **Что остаётся неверифицированным.** Среди открытых результатов — полный GSF-T05, GSF-T06–T09, I-T04, I-T06, I-T08, II-T10, III-T04, III-T05, III-T07, III-T10 и части результатов, формализованных в ограниченном профиле. Онтологические гипотезы остаются за пределами доказанного. [Открытые вопросы](OPEN_PROBLEMS.md)
6. **Как воспроизвести.** Проверенный коммит исходников `d4f9c880e0467cda7134cf7df1055e49b5dad942`. Rocq 9.3.0, OCaml 5.4.1, rocq-stdlib 9.2.0. Команды ниже запускаются из корня Git-репозитория. [Журнал ядра](verification/rocq-9.3.0/rocq.txt)

```bash
set -e
work=$(mktemp -d)
git archive d4f9c880e0467cda7134cf7df1055e49b5dad942 | tar -x -C "$work"
cd "$work"
bash verification/check-rocq.sh
for suite in finite surk-i surk-ii surk-iii; do
  node "SURK-III-v1.0/checks/$suite.mjs"
done
```

GitHub Actions успешно выполнил обе задачи, `rocq` и `finite`, на проверенном коммите. [Запуск 45923797650](https://github.com/sidrlab/lsm-research/actions/runs/45923797650)
