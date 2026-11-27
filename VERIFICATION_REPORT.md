# Машинная верификация

## Первичная проверка, 27.11.2026

Чистая распаковка Git-снимка `bd8ba6ad47e8664095f07c1212804098d4d1af9a`. Rocq 9.3.0, OCaml 5.4.1. Проверка библиотек запускалась для завершённой сборки. Полный вывод make сохранён в [журналах](verification/baseline/).

| Библиотека | Первичная сборка | Диагностика |
|---|---|---|
| GSF | make 2 | Countermodels.v:9 — несовместимые универсумы Set и ExactAbstraction.u0 |
| SURK-I | make 2 | Reconstruction.v:29 — тактика congruence не завершает witnessed_reconstruction |
| SURK-II | make 2 | Common.v:28 — reflexivity не находит рефлексивность iff |
| SURK-III | make 0, rocq check 0 | 17 ответов Closed under the global context |

```bash
rocq --version
cd SURK-III-v1.0
for dir in rocq surk surk2 surk3; do
  make -C "formal/$dir" all || echo "Ошибка сборки $dir"
done
(cd formal/surk3 && rocq check -silent -Q . SURKIII SURKIII.Audit)
for suite in finite surk-i surk-ii surk-iii; do
  node "checks/$suite.mjs" || exit 1
done
```

Node v22.22.2. Во всех четырёх сценариях ноль расхождений. GSF проверил 5120 индуктивных случаев T01 и 2560 случаев T04, SURK-I — 5898 машин Мура, SURK-II — 2960 пар разбиений, SURK-III — 6706 случаев факторизации. Сценарии запускались во временной копии, поскольку часть из них перезаписывает архивные JSON.
