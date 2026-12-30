# Реестр теорем

31.12.2026 · [Аудит 3.06](SURK-IX-v1.0/VALIDATION.md#закон-и-тройка-по-одной-истории-306) подтвердил равенство $\Lambda_{M,P}=\Lambda_M$ на десяти совместимых записях. Среди них четыре определяют и закон, и тройку, четыре определяют только тройку. При $(32,4)$ и $(40,6)$ остаются по два закона, две тройки и три допустимые пары закона и тела. Ещё четыре записи несовместимы с обоими законами. Обоснование ручное, проверка конечная. Новых теорем Rocq нет.

31.12.2026 · [Аудит 3.07](SURK-IX-v1.0/VALIDATION.md#выбор-зоны-по-массе-307) подтвердил максимум в шесть тел при выборе одной зоны по массе и максимум в пять при фиксированной зоне. Из 16 384 правил ровно 1024 достигают шести. Единственное среди них с отбором лишь при двух значениях массы имеет пять листьев с одним законом. При 36 один лист охватывает два тела. Довод ручной с конечной проверкой. Новых теорем Rocq нет.

31.12.2026 · [Аудит 3.08](SURK-IX-v1.0/VALIDATION.md#отложенные-показания-308) подтвердил отбор по совместимости на всех 20 записях девяти опытов. Десять записей сохраняют оба закона, в четырёх хватает массы для выбора $L_1$, в двух его выделяет образец, ещё четыре требуют отказа. При 32 и $P_2=2$ единственное тело допускает оба закона. Обоснование ручное, проверка конечная. Новых теорем Rocq нет.

30.12.2026 · В [аудите 3.09](SURK-IX-v1.0/VALIDATION.md#восстановление-списков-309) подтверждены полнота, порядок, отсутствие повторов и точность отказов для $(r_k,z)$. Семь непустых попарно непересекающихся первых списков требуют семи различимых записей. Выбор поля $z$ зависит от формата. Вывод ручной с конечной проверкой. Новых теорем Rocq нет.

30.12.2026 · В [аудите 3.10](SURK-IX-v1.0/VALIDATION.md#сохранение-показания-310) при неизменной записи $(r_k,z)$ к приходу $Q$ необходимо и достаточно различать прежние показания $P$ при массах 32, 36 и 40. Для каждой из них общее допустимое сообщение требует двух разных ответов. На остальных массах $P=z$. Проверены все 128 вариантов выбора масс для сохранения $P$. Вывод ручной с конечной проверкой. Новых теорем Rocq нет.

30.12.2026 · В [аудите 3.11](SURK-IX-v1.0/VALIDATION.md#окупаемость-списка-311) для масс $24,28,32,36,40,44,48$ подтверждены пороги $1,1,3,2,3,2,2$ запроса после первого ответа соответственно. Во всех допустимых сериях на один запрос короче порога список ещё дороже правила, на пороге он уже дешевле. Дальнейшее строгое уменьшение разности затрат следует из сброса и положительной экономии на каждом запросе. Вывод ручной с конечной проверкой. Новых теорем Rocq нет.

30.12.2026 · В [аудите 3.12](SURK-IX-v1.0/VALIDATION.md#сравнение-расходов-312) на каждом входе подтверждена разность расходов $R-F=(1,112,128,0,136)$ в порядке $(a,d,u,v,t)$. Включение бюджетов строгое. При $(97,784,2048,0,2214)$ пересчёт проходит все десять пар, правило превышает время на $(40,6)$. Вывод касается двух фиксированных программ при доступной записи. Новых теорем Rocq нет.

30.12.2026 · В [SURK-IX, 3.14](SURK-IX-v1.0/VALIDATION.md#граница-313) проверена верхняя граница 3.13. Среди $4096^2$ функций образца со значениями в упорядоченных подсписках таблицы максимум равен двум. Его достигают 25 функций. Для достижимости в бюджете использован вариант А из 3.13. Реализуемость всех 25 функций в бюджете не утверждается. Новых теорем Rocq нет.

30.12.2026 · [SURK-IX, 3.13](SURK-IX-v1.0/FOUNDATIONS.md#313-потеря-доступа-к-записи-между-пробами). При $B_R=(97,784,2048,0,2215)$ и потере доступа ко всей записи после первой выдачи максимум числа реализуемых пар с двумя правильными ответами в каждом классе равен 2 из 10. После сброса при одинаковом образце программа выдаёт один и тот же список на всех завершённых в бюджете запусках. Для каждого показания нужны пять различных непустых списков. Граница достигается выдачей $(P,1,1)$ после пробы при верном первом ответе. Если дополнительно требовать все четыре отказа, число успехов на реализуемых парах равно нулю. [Ручной довод и конечная сверка](SURK-IX-v1.0/VALIDATION.md#313-сверка-без-доступа-к-записи), без Rocq для IX.

30.12.2026 · [SURK-IX, 3.12](SURK-IX-v1.0/FOUNDATIONS.md#312-пересчёт-по-сохранённой-массе). Максимумы $(a,d,u,v,t)$ прежней программы $F$ с пересчётом по массе и программы правила $R$ из 3.11 удовлетворяют $B_F=(96,672,1920,0,2079)\le B_R=(97,784,2048,0,2215)$. На каждом входе $F$ восстанавливает $j,k$ перед обеими выдачами и экономит восемь инструкций за опыт. При любом $B\ge B_F$ выигрыша по Д нет, поскольку прежняя программа успешно решает задачу всюду. Поэтому ни один бюджет не даёт выигрыша именно программе $R$. [Ручной довод и конечная сверка](SURK-IX-v1.0/VALIDATION.md#312-проверка-пересчёта), без Rocq для IX. Общая нижняя граница для прежнего класса не установлена.

30.12.2026 · [SURK-IX, 3.11](SURK-IX-v1.0/FOUNDATIONS.md#311-цена-списка-и-правила). Для двух заданных программ в порядке $(a,d,u,v,t)$ максимумы на реализуемых входах равны $(110,656,2320,0,2498)$ у списка и $(97,784,2048,0,2215)$ у правила. Максимальная длина записи равна 19 и 6 бит соответственно. Если $F$ — экономия тактов у правила к концу первого ответа, а $B_p$ — экономия у списка на запросе $p$, список окупается при $\sum_i B_{p_i}\ge F$. В зависимости от массы требуется от одного до трёх запросов после первого ответа. В 2.06 разрешён один. [Доказательство ручное с конечной сверкой](SURK-IX-v1.0/VALIDATION.md#311-сверка-расходов), без Rocq для IX. Оптимальность среди прежних способов не исследована.

30.12.2026 · [SURK-IX, 3.09](SURK-IX-v1.0/FOUNDATIONS.md#309-правило-и-остаточные-данные). Пусть $z$ — наименьшая первая плотность при данной массе, $k=M/4-z$. Перебор $(a,b,c)$ с $c=k-(a-z)-b$ и границами 2.04 выдаёт в порядке таблицы все совместимые тройки ровно по одному разу до и после пробы. Нужно различать семь первых ответов. [Без остатка](SURK-IX-v1.0/COUNTERMODELS.md#309-одно-правило-при-двух-массах) команда $r_5$ не различает массы 36 и 44.

30.12.2026 · [SURK-IX, 3.10](SURK-IX-v1.0/FOUNDATIONS.md#310-что-сохранить-до-будущего-наблюдения). Для известного наблюдения $F=f(T)$ совместная проекция восстанавливается по образу цели. До пробы достаточно записи 3.09 и связи $P=\rho_1$. В отдельном продолжении после второго ответа поступает признак равенства внешних плотностей. При неизменной записи по массе [различать прежние показания образца](SURK-IX-v1.0/COUNTERMODELS.md#310-потеря-уже-полученного-показания) необходимо и достаточно при массах 32, 36 и 40. Оба результата ручные, в Rocq для IX утверждений нет.

29.12.2026 · [SURK-IX, 3.07](SURK-IX-v1.0/FOUNDATIONS.md#307-выбор-следующей-пробы-по-истории). Гарантия различения за один шаг равносильна попарному непересечению множеств возможных показаний. На общем теле никакое дерево общих детерминированных проб не различает $L_0$ и $L_1$, даже с точным сбросом. На телах 2.04 масса выделяет $L_1$ в четырёх случаях. В отдельном опыте с одним образцом выбор $P_2$ при 32 и $P_3$ при 40 доводит число таких тел до шести. [Любая фиксированная зона](SURK-IX-v1.0/COUNTERMODELS.md#307-почему-одной-фиксированной-зоны-мало) даёт не более пяти.

29.12.2026 · [SURK-IX, 3.08](SURK-IX-v1.0/FOUNDATIONS.md#308-проверка-по-отложенному-показанию). После отложенной пробы остаются ровно законы, в чей прогноз по предыдущей истории входит показание. В девяти опытах из таблицы прогнозов единственные случаи исключения $L_0$ самим образцом — $P_2=3$ при 32 и $P_3=1$ при 40. [Общий исход](SURK-IX-v1.0/COUNTERMODELS.md#308-подтверждение-и-опровержение-при-одной-массе) сохраняет оба закона. Доказательства 3.07–3.08 ручные, в Rocq для IX утверждений нет.

28.12.2026 · [SURK-IX, 3.06](SURK-IX-v1.0/FOUNDATIONS.md#306-что-остаётся-неизвестным-о-законе-при-известных-параметрах-тела). При общих пробах и условиях на тело каждая история, совместимая с $L_0$, совместима и с $L_1$. Если известна тройка, равенство внешних плотностей оставляет оба закона, строгое неравенство выделяет $L_1$. Для каждой реализуемой пары $(M,P)$ из 2.04 список возможных законов совпадает со списком по одной массе. При нечётном $M/4$ остаётся только $L_1$, при чётном — оба. [Два случая при массе 32](SURK-IX-v1.0/COUNTERMODELS.md#306-одно-тело-при-двух-законах). Доказательство ручное, для IX в Rocq утверждений нет.

28.12.2026 · [SURK-IX, 3.05](SURK-IX-v1.0/FOUNDATIONS.md#305-внутренняя-проба-и-неизвестное-окружение). Поле в одной точке и образец восстанавливают тройку тогда и только тогда, когда у разных тел с одинаковым образцом множества возможных показаний поля не пересекаются. При известном окружении на $W_0$ доказана строгая совместная определимость по VI-T01–T02. Для общего набора радиальных вкладов $D$ в единицах массы она сохраняется на $X_0$ ровно при отсутствии разностей 8 и 16 между вкладами. [При $D=\{0,8\}$](SURK-IX-v1.0/COUNTERMODELS.md#305-одна-запись-при-разных-массах) по обеим пробам на всём $X_0$ определимы ровно функции плотности образца. На $X_1$ ни один такой непустой $D$ не даёт гарантии для тройки. Доказательство ручное, в Rocq для IX утверждений нет.

28.12.2026 · [SURK-IX, 3.04](SURK-IX-v1.0/FOUNDATIONS.md#304-что-определяет-внешний-отклик-при-известном-окружении). При известном окружении в 2.04 одно точное измерение поля снаружи и всё внешнее поле определяют одни и те же свойства $F=h(M)$. На $W_0$ определимы 16 двоичных свойств, на $W_1$ — 128, включая проверку $\rho_2-\rho_3=1$. Любая определимая линейная комбинация плотностей пропорциональна массе на выбранном классе. [Строки 3 и 7](SURK-IX-v1.0/COUNTERMODELS.md#304-разные-тела-с-одним-внешним-полем) исключают однозначное восстановление тройки на каждом из двух классов. Доказательство ручное, в Rocq для IX утверждений нет.

28.12.2026 · [SURK-IX, 3.03](SURK-IX-v1.0/FOUNDATIONS.md#303-устойчивость-к-погрешности-одной-пробы). При одной точной пробе и любой ошибке второй в $[-\varepsilon,\varepsilon]$ восстановление гарантировано тогда и только тогда, когда по второй пробе расстояние строго больше $2\varepsilon$ у каждой пары с одинаковой точной пробой и разными ответами. В $W_0$ при точном образце требуется $\varepsilon_M<4$, при точной массе — $\varepsilon_P<1$. [Контрмодели на границе](SURK-IX-v1.0/COUNTERMODELS.md#303-общие-записи-на-границе). Доказательство ручное, в Rocq не переносилось.

28.12.2026 · [SURK-IX, 3.02](SURK-IX-v1.0/FOUNDATIONS.md#302-самый-дешёвый-достаточный-набор-проб). Набор достаточен тогда и только тогда, когда он различает каждую пару миров с разными ответами. При наличии допустимых покрытий в конечной библиотеке минимум цены достигается. Положительные цены гарантируют минимальность оптимума по включению. [Обратное неверно](SURK-IX-v1.0/COUNTERMODELS.md#302-минимальность-и-цена). В 2.04 на $W_0$ минимум равен 3, на $W_1$ покрытия нет. Ручной результат, без нового утверждения Rocq.

28.12.2026 · [SURK-IX, 3.01](SURK-IX-v1.0/FOUNDATIONS.md#301-однозначность-восстановления-при-известном-законе). Ответ единственен на каждой реализуемой записи тогда и только тогда, когда $T$ постоянно на каждом слое совместного наблюдения $(P_I,E_J)$. Ручное следствие I-T02. Функция на образе определена однозначно, для вычисления нужны дополнительные условия. [Сверка и контрмодель](SURK-IX-v1.0/VALIDATION.md). Нового формального утверждения нет.

28.12.2026 · [SURK-IX, 2.01–2.06](SURK-IX-v1.0/CONCEPT.md). Пример с 12 телами иллюстрирует однозначность по I-T02 и пересмотр вывода по V-T09–T10. Автор [согласовал вопросы и условия сравнения](research/plan/02-concept.md#решение-автора). Теорема о преимуществе правила не получена. Новых номеров теорем и доказательств в Rocq нет.

27.12.2026 · [Научная приёмка VIII 0.6](SURK-VIII-v1.0/ACCEPTANCE.md). Карта B3.1 и сверки редакции 0.6 дают ручное обоснование в пределах профилей главы. Машинный охват сохраняется для [11 теорем C28 и части T37](SURK-VIII-v1.0/ACCEPTANCE_NOTES.md#106-границы-приёмки-c28-и-части-t37) и отдельно [13 теорем З1](SURK-VIII-v1.0/ACCEPTANCE_NOTES.md#107-границы-приёмки-з1). Общая T37, T38 и T39 остаются ручными. Новых доказательств в корпусе нет.

25.12.2026 · З1. Добавлены 116 доказательств в `SURK-VIII-v1.0/formal`: 13 [утверждённых автором теорем](SURK-VIII-v1.0/Z1_TYPES.md) `Z1_*`, 22 проверки на вырожденность и вспомогательные леммы. Всего 990. Прежние 874 не изменились. Утверждение 3, цена и нижняя граница в два показания остаются ручными. Авторский номер не присвоен.

25.12.2026 · З1. [Четыре ручных утверждения](SURK-VIII-v1.0/z1/README.md#утверждения) без авторских номеров, определение и положение [приняты автором](SURK-VIII-v1.0/DECISION.md#принятие-ответа-по-з1--25122026). Реестр 874 доказательств не изменён.

24.12.2026 · C28. Добавлены 73 доказательства в `SURK-VIII-v1.0/formal`: 11 [утверждённых автором теорем](SURK-VIII-v1.0/C28_TYPES.md) `C28_*`, 10 проверок на вырожденность и вспомогательные леммы. Всего 874. Прежние 801 не изменились. T37 проверена только в координатах C28, для общей теоремы и C29–C33 статус остаётся ручным.

23.12.2026 · эксперимент по T37. Формулировка и ручной статус T37 не изменены. [Эксперимент](SURK-VIII-v1.0/experiment-t37/RESULT.md) проверял её пользу при нарушенных условиях, а не истинность. Реестр 801 принятого доказательства не расширялся.

23.12.2026 · SURK-VIII 0.6. Номера T01–T39 и C01–C33 сохранены, статус — ручные результаты без проверки Rocq. В T31 исправлено доказательство, формулировка и цена прежние. Для T34 вывод о переносе из приближённой игры сужен до [условий П0–П3](SURK-VIII-v1.0/LSM-N04.md). Уточнены T05, T17, T19, T22, T37, T38, T39 и D04–D05. Реестр 801 принятого доказательства не расширялся.

14.12.2026 · RAC-01B3.1. [Проверены вручную 39 теорем и 33 модели VIII](audit/RAC-01/B3.1/COVERAGE.md). В доказательстве T31 трудная цель зависит от политики. Цена k(na+c) сохраняется. T34 точна на полной информационной игре. При переносе из приближения нужны дополнительные условия [И2](audit/RAC-01/B3.1/FINDINGS.md). [П1–П5](audit/RAC-01/B3.1/EXTENSIONS.md) — предложения рецензента без авторских ID и статуса Rocq. Реестр 801 принятого доказательства не расширялся.

13.12.2026. RAC-01B3. [T37/C28](audit/RAC-01/B3/T37_C28.md) сохраняют ручной статус. [Четыре подстановки](audit/RAC-01/B3/MODELS.md) опровергают конкретные экспериментальные типы. В официальном PD-47 эти декларации отсутствуют. Реестр 801 принятого доказательства не расширялся.

13.12.2026. В научном учёте RAC-01 принятый реестр GSF–VII содержит 801 доказательство. 47 локальных результатов R4 отнесены к архиву S05 с указанием условий возможного переноса. [Архив и критерии отбора](audit/RAC-01/EXPERIMENTAL_ARCHIVE.md)

13.12.2026. RAC-01B2. Для 47 регрессий приведены полные типы. Ручные контрпримеры B2 к экспериментальным формулам отмечены отдельно. Приёмка C28, O-D1–D3, графового переноса и сертифицированной композиции открыта. [Типы](audit/RAC-01/B2/R4_TYPES.txt) · [Реестр](audit/RAC-01/B2/RECONCILIATION_REGISTER.tsv)

13.12.2026. RAC-01B1 воспроизвёл 801 полное имя и печатный тип на трёх контрольных снимках. Для 47 изолированных регрессий R4 ведётся отдельный перечень. [Проверка корпуса](audit/RAC-01/B1/CORPUS_INTEGRITY.md) · [Регрессии R4](audit/RAC-01/B1/R4_CLAIMS.tsv)

RAC-01A сверил полные имена и SHA-256 отпечатков напечатанных типов всех 801 защищённых доказательств в `e50316ac` и `7a9ad8d`. [Машинная сверка типов](audit/RAC-01/PROTECTED_TYPES.tsv)

## SURK-VIII 0.5 · ручные результаты

Сохранены T01–T36 и C01–C27. Уточнения T14/T22/T28/T31/T36 и C27 сохраняют прежние математические результаты в их заявленных профилях. [Карта редакции](SURK-VIII-v1.0/FOUNDATIONS.md#17-структурно-зависимый-синтез-и-рефлексивное-продолжение) · [Ответ на экспертизу](SURK-VIII-v1.0/REVIEW_RESPONSE.md)

| ID | Результат | Статус |
|---|---|---|
| VIII-T37 | Осуществимость по доступным направлениям, точный ранг на префиксах, цена двух установок при утрате доступа и минимальный линейный фактор трассы с сохранением рангового оптимума при заявленном условии. [Доказательство](SURK-VIII-v1.0/REFLEXIVE_TRANSITION.md) | Ручное, NX. |
| VIII-T38 | Два дефекта для согласованных склеек рёбер и вершин, точная динамика, матроидный выбор рёбер при фиксированном V и композиция. [Доказательство](SURK-VIII-v1.0/LSM-N01.md) | Ручное, NX для совместного профиля. |
| VIII-T39 | Точная minimax цена при скрытом расходе и меняющихся операциях. [Доказательство](SURK-VIII-v1.0/LSM-N04.md) | Ручное, специализация. |
| VIII-C28–C33 | Рост D с обратной связью, закрытие доступа, частичное структурное знание, пакет с промежуточным дефектом, цена дешёвого монтажа для горизонта и связь расхода с миром. [Модели](SURK-VIII-v1.0/COUNTERMODELS.md) | Ручные модели и контрмодели. C28 с 24.12.2026 частично проверена в Rocq. |

## SURK-VIII 0.4 — ручные утверждения вне машинного реестра

T01–T27 сохранены с уточнениями T12/T17/T18/T22/T23; T28 редукция K; T29 барьер тотальной обработки; T30 критерий бюджетной линейной выразимости; T31 точная цена калибровки/синтеза и горизонта; T32 совместимый quotient iff лес; T33 максимальность/оптимальность; T34 ресурсный аттрактор. [Тексты доказательств](SURK-VIII-v1.0/FOUNDATIONS.md). C19–C27 — ручные модели. Не входят в VERIFIED, машинный раздел без изменений.



Дополнение 0.4: T35 — пересекающиеся склейки и точный дефект двух рангов; T36 — совместная ранговая цена последовательного синтеза с повторным использованием знания. Ручные специальные профили, NX; общий N01/N04 открыт. Верификация не запускалась. C26–C27 добавлены.

## SURK-VII · зарегистрированные доказательства

Научная приёмка зафиксирована для `e50316ac87f0ae76c7fa4695bbc3b7faacf8e879`. Этот снимок с 801 именованным доказательством в 81 модуле восьми библиотек служит базой следующей главы. [Акт приёмки](SURK-VII-v1.0/ACCEPTANCE.md) · [CI принятого снимка](https://github.com/sidrlab/lsm-research/actions/runs/46429551152)

В формальном снимке `9488d7a91e96f886df25c6a55b199f26bfeb0b9f` приняты все семь исходных типов A02, четыре типа XSH-05–08 и AS01-02. В зарегистрированном `SURKVII.C02` проверены `c02_stable_iff_lpo`, `c02_original_iff_lpo` и `c02_event_with_lpo`. Последняя теорема закрывает VII-M01-02 в авторском уточнённом профиле. Всего закрыты 116 обязательств, из них 115 с исходными типами. [Типы по ID](SURK-VII-v1.0/OBLIGATIONS.md) · [C02](SURK-VII-v1.0/formal/C02.v)

Автоматический реестр включает 432 доказательства SURK-VII, из которых 150 добавлены при интеграции второго цикла. Самостоятельные Джейна — Роджерса, Шёнфилд и строгость скачка входят в зарегистрированный корпус. Точность соответствия 12 теорем и 13 контрмоделей зафиксирована по каждому ID. [Карта главы](SURK-VII-v1.0/VALIDATION.md) · [Научная оценка](NOVELTY_REGISTRY.md)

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
| `SURKVII.Arithmetic.r_pred` | [SURK-VII-v1.0/formal/Arithmetic.v:6](SURK-VII-v1.0/formal/Arithmetic.v#L6) | проверено |
| `SURKVII.Arithmetic.r_add` | [SURK-VII-v1.0/formal/Arithmetic.v:16](SURK-VII-v1.0/formal/Arithmetic.v#L16) | проверено |
| `SURKVII.Arithmetic.r_sub` | [SURK-VII-v1.0/formal/Arithmetic.v:22](SURK-VII-v1.0/formal/Arithmetic.v#L22) | проверено |
| `SURKVII.Arithmetic.r_mul` | [SURK-VII-v1.0/formal/Arithmetic.v:28](SURK-VII-v1.0/formal/Arithmetic.v#L28) | проверено |
| `SURKVII.Arithmetic.r_tri` | [SURK-VII-v1.0/formal/Arithmetic.v:35](SURK-VII-v1.0/formal/Arithmetic.v#L35) | проверено |
| `SURKVII.Arithmetic.r_pack` | [SURK-VII-v1.0/formal/Arithmetic.v:42](SURK-VII-v1.0/formal/Arithmetic.v#L42) | проверено |
| `SURKVII.Arithmetic.tri_step` | [SURK-VII-v1.0/formal/Arithmetic.v:49](SURK-VII-v1.0/formal/Arithmetic.v#L49) | проверено |
| `SURKVII.Arithmetic.tri_mono` | [SURK-VII-v1.0/formal/Arithmetic.v:51](SURK-VII-v1.0/formal/Arithmetic.v#L51) | проверено |
| `SURKVII.Arithmetic.diag_bounds` | [SURK-VII-v1.0/formal/Arithmetic.v:53](SURK-VII-v1.0/formal/Arithmetic.v#L53) | проверено |
| `SURKVII.Arithmetic.diagonal_pack` | [SURK-VII-v1.0/formal/Arithmetic.v:58](SURK-VII-v1.0/formal/Arithmetic.v#L58) | проверено |
| `SURKVII.Arithmetic.left_formula` | [SURK-VII-v1.0/formal/Arithmetic.v:67](SURK-VII-v1.0/formal/Arithmetic.v#L67) | проверено |
| `SURKVII.Arithmetic.right_formula` | [SURK-VII-v1.0/formal/Arithmetic.v:72](SURK-VII-v1.0/formal/Arithmetic.v#L72) | проверено |
| `SURKVII.Arithmetic.r_eqcase` | [SURK-VII-v1.0/formal/Arithmetic.v:78](SURK-VII-v1.0/formal/Arithmetic.v#L78) | проверено |
| `SURKVII.Arithmetic.r_lecase` | [SURK-VII-v1.0/formal/Arithmetic.v:85](SURK-VII-v1.0/formal/Arithmetic.v#L85) | проверено |
| `SURKVII.Arithmetic.r_diag` | [SURK-VII-v1.0/formal/Arithmetic.v:91](SURK-VII-v1.0/formal/Arithmetic.v#L91) | проверено |
| `SURKVII.Arithmetic.r_left` | [SURK-VII-v1.0/formal/Arithmetic.v:102](SURK-VII-v1.0/formal/Arithmetic.v#L102) | проверено |
| `SURKVII.Arithmetic.r_right` | [SURK-VII-v1.0/formal/Arithmetic.v:104](SURK-VII-v1.0/formal/Arithmetic.v#L104) | проверено |
| `SURKVII.Arithmetic.r_div` | [SURK-VII-v1.0/formal/Arithmetic.v:107](SURK-VII-v1.0/formal/Arithmetic.v#L107) | проверено |
| `SURKVII.Arithmetic.r_mod` | [SURK-VII-v1.0/formal/Arithmetic.v:123](SURK-VII-v1.0/formal/Arithmetic.v#L123) | проверено |
| `SURKVII.Arithmetic.left_pack` | [SURK-VII-v1.0/formal/Arithmetic.v:128](SURK-VII-v1.0/formal/Arithmetic.v#L128) | проверено |
| `SURKVII.Arithmetic.right_pack` | [SURK-VII-v1.0/formal/Arithmetic.v:130](SURK-VII-v1.0/formal/Arithmetic.v#L130) | проверено |
| `SURKVII.Assembly.c10_with_verified_jumps` | [SURK-VII-v1.0/formal/Assembly.v:6](SURK-VII-v1.0/formal/Assembly.v#L6) | проверено |
| `SURKVII.Blocks.placed_cat` | [SURK-VII-v1.0/formal/Blocks.v:12](SURK-VII-v1.0/formal/Blocks.v#L12) | проверено |
| `SURKVII.Blocks.assemble_placed` | [SURK-VII-v1.0/formal/Blocks.v:19](SURK-VII-v1.0/formal/Blocks.v#L19) | проверено |
| `SURKVII.Blocks.program_placed` | [SURK-VII-v1.0/formal/Blocks.v:27](SURK-VII-v1.0/formal/Blocks.v#L27) | проверено |
| `SURKVII.Blocks.reach_refl` | [SURK-VII-v1.0/formal/Blocks.v:34](SURK-VII-v1.0/formal/Blocks.v#L34) | проверено |
| `SURKVII.Blocks.reach_one` | [SURK-VII-v1.0/formal/Blocks.v:36](SURK-VII-v1.0/formal/Blocks.v#L36) | проверено |
| `SURKVII.Blocks.reach_trans` | [SURK-VII-v1.0/formal/Blocks.v:38](SURK-VII-v1.0/formal/Blocks.v#L38) | проверено |
| `SURKVII.Blocks.steps_fuel` | [SURK-VII-v1.0/formal/Blocks.v:42](SURK-VII-v1.0/formal/Blocks.v#L42) | проверено |
| `SURKVII.Blocks.reach_return` | [SURK-VII-v1.0/formal/Blocks.v:49](SURK-VII-v1.0/formal/Blocks.v#L49) | проверено |
| `SURKVII.Blocks.phys_inj` | [SURK-VII-v1.0/formal/Blocks.v:57](SURK-VII-v1.0/formal/Blocks.v#L57) | проверено |
| `SURKVII.Blocks.phys_spare` | [SURK-VII-v1.0/formal/Blocks.v:59](SURK-VII-v1.0/formal/Blocks.v#L59) | проверено |
| `SURKVII.Blocks.write_same` | [SURK-VII-v1.0/formal/Blocks.v:62](SURK-VII-v1.0/formal/Blocks.v#L62) | проверено |
| `SURKVII.Blocks.represents_write` | [SURK-VII-v1.0/formal/Blocks.v:64](SURK-VII-v1.0/formal/Blocks.v#L64) | проверено |
| `SURKVII.Blocks.inc_step` | [SURK-VII-v1.0/formal/Blocks.v:101](SURK-VII-v1.0/formal/Blocks.v#L101) | проверено |
| `SURKVII.Blocks.ask_step` | [SURK-VII-v1.0/formal/Blocks.v:107](SURK-VII-v1.0/formal/Blocks.v#L107) | проверено |
| `SURKVII.Blocks.goto_step` | [SURK-VII-v1.0/formal/Blocks.v:113](SURK-VII-v1.0/formal/Blocks.v#L113) | проверено |
| `SURKVII.Blocks.lower_correct` | [SURK-VII-v1.0/formal/Blocks.v:117](SURK-VII-v1.0/formal/Blocks.v#L117) | проверено |
| `SURKVII.Blocks.after_one` | [SURK-VII-v1.0/formal/Blocks.v:166](SURK-VII-v1.0/formal/Blocks.v#L166) | проверено |
| `SURKVII.Blocks.lower_reflect` | [SURK-VII-v1.0/formal/Blocks.v:169](SURK-VII-v1.0/formal/Blocks.v#L169) | проверено |
| `SURKVII.Blocks.exec_unique` | [SURK-VII-v1.0/formal/Blocks.v:216](SURK-VII-v1.0/formal/Blocks.v#L216) | проверено |
| `SURKVII.Boundaries.tail_eval` | [SURK-VII-v1.0/formal/Boundaries.v:18](SURK-VII-v1.0/formal/Boundaries.v#L18) | проверено |
| `SURKVII.Boundaries.restrict_left` | [SURK-VII-v1.0/formal/Boundaries.v:22](SURK-VII-v1.0/formal/Boundaries.v#L22) | проверено |
| `SURKVII.Boundaries.restrict_right` | [SURK-VII-v1.0/formal/Boundaries.v:24](SURK-VII-v1.0/formal/Boundaries.v#L24) | проверено |
| `SURKVII.Boundaries.pref_sum_left` | [SURK-VII-v1.0/formal/Boundaries.v:26](SURK-VII-v1.0/formal/Boundaries.v#L26) | проверено |
| `SURKVII.Boundaries.pref_sum_right` | [SURK-VII-v1.0/formal/Boundaries.v:29](SURK-VII-v1.0/formal/Boundaries.v#L29) | проверено |
| `SURKVII.Boundaries.t02_three_strict` | [SURK-VII-v1.0/formal/Boundaries.v:34](SURK-VII-v1.0/formal/Boundaries.v#L34) | проверено |
| `SURKVII.Boundaries.t03_witness` | [SURK-VII-v1.0/formal/Boundaries.v:70](SURK-VII-v1.0/formal/Boundaries.v#L70) | проверено |
| `SURKVII.Boundaries.t03_class` | [SURK-VII-v1.0/formal/Boundaries.v:85](SURK-VII-v1.0/formal/Boundaries.v#L85) | проверено |
| `SURKVII.Boundaries.t03_union` | [SURK-VII-v1.0/formal/Boundaries.v:91](SURK-VII-v1.0/formal/Boundaries.v#L91) | проверено |
| `SURKVII.Boundaries.c04_swap_quantifiers` | [SURK-VII-v1.0/formal/Boundaries.v:108](SURK-VII-v1.0/formal/Boundaries.v#L108) | проверено |
| `SURKVII.Boundaries.t03_cardinal` | [SURK-VII-v1.0/formal/Boundaries.v:121](SURK-VII-v1.0/formal/Boundaries.v#L121) | проверено |
| `SURKVII.Boundaries.particular_question` | [SURK-VII-v1.0/formal/Boundaries.v:128](SURK-VII-v1.0/formal/Boundaries.v#L128) | проверено |
| `SURKVII.Boundaries.t03_adaptive` | [SURK-VII-v1.0/formal/Boundaries.v:139](SURK-VII-v1.0/formal/Boundaries.v#L139) | проверено |
| `SURKVII.Boundaries.learner_name_inj` | [SURK-VII-v1.0/formal/Boundaries.v:150](SURK-VII-v1.0/formal/Boundaries.v#L150) | проверено |
| `SURKVII.Boundaries.t03_many_targets` | [SURK-VII-v1.0/formal/Boundaries.v:160](SURK-VII-v1.0/formal/Boundaries.v#L160) | проверено |
| `SURKVII.Boundaries.hidden_bit_shared` | [SURK-VII-v1.0/formal/Boundaries.v:178](SURK-VII-v1.0/formal/Boundaries.v#L178) | проверено |
| `SURKVII.Boundaries.t03_separate_pair` | [SURK-VII-v1.0/formal/Boundaries.v:186](SURK-VII-v1.0/formal/Boundaries.v#L186) | проверено |
| `SURKVII.C02.lpo_usual` | [SURK-VII-v1.0/formal/C02.v:8](SURK-VII-v1.0/formal/C02.v#L8) | проверено |
| `SURKVII.C02.decprop_stream_lpo` | [SURK-VII-v1.0/formal/C02.v:16](SURK-VII-v1.0/formal/C02.v#L16) | проверено |
| `SURKVII.C02.lpo_prefix_settles` | [SURK-VII-v1.0/formal/C02.v:19](SURK-VII-v1.0/formal/C02.v#L19) | проверено |
| `SURKVII.C02.c02_stable_iff_lpo` | [SURK-VII-v1.0/formal/C02.v:30](SURK-VII-v1.0/formal/C02.v#L30) | проверено |
| `SURKVII.C02.c02_event_with_lpo` | [SURK-VII-v1.0/formal/C02.v:38](SURK-VII-v1.0/formal/C02.v#L38) | проверено |
| `SURKVII.C02.c02_original_iff_lpo` | [SURK-VII-v1.0/formal/C02.v:42](SURK-VII-v1.0/formal/C02.v#L42) | проверено |
| `SURKVII.CompactBridge.compact_closed_piece` | [SURK-VII-v1.0/formal/CompactBridge.v:7](SURK-VII-v1.0/formal/CompactBridge.v#L7) | проверено |
| `SURKVII.CompactBridge.restrict_delta` | [SURK-VII-v1.0/formal/CompactBridge.v:34](SURK-VII-v1.0/formal/CompactBridge.v#L34) | проверено |
| `SURKVII.CompactBridge.glue_compact_pair` | [SURK-VII-v1.0/formal/CompactBridge.v:46](SURK-VII-v1.0/formal/CompactBridge.v#L46) | проверено |
| `SURKVII.CompactBridge.flatten_pieces` | [SURK-VII-v1.0/formal/CompactBridge.v:72](SURK-VII-v1.0/formal/CompactBridge.v#L72) | проверено |
| `SURKVII.CompactBridge.jr_to_finite_cover` | [SURK-VII-v1.0/formal/CompactBridge.v:103](SURK-VII-v1.0/formal/CompactBridge.v#L103) | проверено |
| `SURKVII.CompactBridge.t09_conditional` | [SURK-VII-v1.0/formal/CompactBridge.v:128](SURK-VII-v1.0/formal/CompactBridge.v#L128) | проверено |
| `SURKVII.Effective.old_syntax_compiler` | [SURK-VII-v1.0/formal/Effective.v:9](SURK-VII-v1.0/formal/Effective.v#L9) | проверено |
| `SURKVII.Effective.guarded_rule` | [SURK-VII-v1.0/formal/Effective.v:22](SURK-VII-v1.0/formal/Effective.v#L22) | проверено |
| `SURKVII.Effective.replace_rules` | [SURK-VII-v1.0/formal/Effective.v:28](SURK-VII-v1.0/formal/Effective.v#L28) | проверено |
| `SURKVII.Effective.subst_agrees` | [SURK-VII-v1.0/formal/Effective.v:37](SURK-VII-v1.0/formal/Effective.v#L37) | проверено |
| `SURKVII.Effective.guard_on_formula` | [SURK-VII-v1.0/formal/Effective.v:45](SURK-VII-v1.0/formal/Effective.v#L45) | проверено |
| `SURKVII.Effective.simulation_compiler` | [SURK-VII-v1.0/formal/Effective.v:53](SURK-VII-v1.0/formal/Effective.v#L53) | проверено |
| `SURKVII.Effective.t10_effective` | [SURK-VII-v1.0/formal/Effective.v:66](SURK-VII-v1.0/formal/Effective.v#L66) | проверено |
| `SURKVII.Effective.eval_rules` | [SURK-VII-v1.0/formal/Effective.v:80](SURK-VII-v1.0/formal/Effective.v#L80) | проверено |
| `SURKVII.Effective.on_singleton_correct` | [SURK-VII-v1.0/formal/Effective.v:82](SURK-VII-v1.0/formal/Effective.v#L82) | проверено |
| `SURKVII.Effective.singleton_code_exact` | [SURK-VII-v1.0/formal/Effective.v:93](SURK-VII-v1.0/formal/Effective.v#L93) | проверено |
| `SURKVII.Effective.singleton_generator` | [SURK-VII-v1.0/formal/Effective.v:103](SURK-VII-v1.0/formal/Effective.v#L103) | проверено |
| `SURKVII.Effective.t11_singletons` | [SURK-VII-v1.0/formal/Effective.v:118](SURK-VII-v1.0/formal/Effective.v#L118) | проверено |
| `SURKVII.Effective.c10_conditional` | [SURK-VII-v1.0/formal/Effective.v:129](SURK-VII-v1.0/formal/Effective.v#L129) | проверено |
| `SURKVII.Effective.t11_shoenfield_conditional` | [SURK-VII-v1.0/formal/Effective.v:140](SURK-VII-v1.0/formal/Effective.v#L140) | проверено |
| `SURKVII.Effective.c10_no_computable_modulus` | [SURK-VII-v1.0/formal/Effective.v:143](SURK-VII-v1.0/formal/Effective.v#L143) | проверено |
| `SURKVII.Extension.realized_lift` | [SURK-VII-v1.0/formal/Extension.v:15](SURK-VII-v1.0/formal/Extension.v#L15) | проверено |
| `SURKVII.Extension.open_is_stable` | [SURK-VII-v1.0/formal/Extension.v:35](SURK-VII-v1.0/formal/Extension.v#L35) | проверено |
| `SURKVII.Extension.sigma_equiv` | [SURK-VII-v1.0/formal/Extension.v:55](SURK-VII-v1.0/formal/Extension.v#L55) | проверено |
| `SURKVII.Extension.delta_equiv` | [SURK-VII-v1.0/formal/Extension.v:61](SURK-VII-v1.0/formal/Extension.v#L61) | проверено |
| `SURKVII.Extension.pull_closed_sigma` | [SURK-VII-v1.0/formal/Extension.v:70](SURK-VII-v1.0/formal/Extension.v#L70) | проверено |
| `SURKVII.Extension.sigma_countable_union` | [SURK-VII-v1.0/formal/Extension.v:78](SURK-VII-v1.0/formal/Extension.v#L78) | проверено |
| `SURKVII.Extension.pull_delta_delta` | [SURK-VII-v1.0/formal/Extension.v:93](SURK-VII-v1.0/formal/Extension.v#L93) | проверено |
| `SURKVII.Extension.open_image_descent` | [SURK-VII-v1.0/formal/Extension.v:109](SURK-VII-v1.0/formal/Extension.v#L109) | проверено |
| `SURKVII.Extension.open_saturated` | [SURK-VII-v1.0/formal/Extension.v:117](SURK-VII-v1.0/formal/Extension.v#L117) | проверено |
| `SURKVII.Extension.closed_saturated` | [SURK-VII-v1.0/formal/Extension.v:124](SURK-VII-v1.0/formal/Extension.v#L124) | проверено |
| `SURKVII.Extension.sigma_saturated` | [SURK-VII-v1.0/formal/Extension.v:130](SURK-VII-v1.0/formal/Extension.v#L130) | проверено |
| `SURKVII.Extension.image_at` | [SURK-VII-v1.0/formal/Extension.v:136](SURK-VII-v1.0/formal/Extension.v#L136) | проверено |
| `SURKVII.Extension.image_ext` | [SURK-VII-v1.0/formal/Extension.v:143](SURK-VII-v1.0/formal/Extension.v#L143) | проверено |
| `SURKVII.Extension.realizes_ext` | [SURK-VII-v1.0/formal/Extension.v:148](SURK-VII-v1.0/formal/Extension.v#L148) | проверено |
| `SURKVII.Extension.image_complement` | [SURK-VII-v1.0/formal/Extension.v:152](SURK-VII-v1.0/formal/Extension.v#L152) | проверено |
| `SURKVII.Extension.open_equiv` | [SURK-VII-v1.0/formal/Extension.v:160](SURK-VII-v1.0/formal/Extension.v#L160) | проверено |
| `SURKVII.Extension.sigma_image` | [SURK-VII-v1.0/formal/Extension.v:166](SURK-VII-v1.0/formal/Extension.v#L166) | проверено |
| `SURKVII.Extension.delta_image_descent` | [SURK-VII-v1.0/formal/Extension.v:180](SURK-VII-v1.0/formal/Extension.v#L180) | проверено |
| `SURKVII.Extension.open_pull` | [SURK-VII-v1.0/formal/Extension.v:190](SURK-VII-v1.0/formal/Extension.v#L190) | проверено |
| `SURKVII.Extension.sigma_pull` | [SURK-VII-v1.0/formal/Extension.v:198](SURK-VII-v1.0/formal/Extension.v#L198) | проверено |
| `SURKVII.Extension.delta_image_pull` | [SURK-VII-v1.0/formal/Extension.v:207](SURK-VII-v1.0/formal/Extension.v#L207) | проверено |
| `SURKVII.Extension.atom_local` | [SURK-VII-v1.0/formal/Extension.v:212](SURK-VII-v1.0/formal/Extension.v#L212) | проверено |
| `SURKVII.Extension.tagged_atom` | [SURK-VII-v1.0/formal/Extension.v:214](SURK-VII-v1.0/formal/Extension.v#L214) | проверено |
| `SURKVII.Extension.local_equiv` | [SURK-VII-v1.0/formal/Extension.v:217](SURK-VII-v1.0/formal/Extension.v#L217) | проверено |
| `SURKVII.Extension.stable_equiv` | [SURK-VII-v1.0/formal/Extension.v:222](SURK-VII-v1.0/formal/Extension.v#L222) | проверено |
| `SURKVII.Extension.open_atom_tagged` | [SURK-VII-v1.0/formal/Extension.v:226](SURK-VII-v1.0/formal/Extension.v#L226) | проверено |
| `SURKVII.Extension.relative_open_ext` | [SURK-VII-v1.0/formal/Extension.v:232](SURK-VII-v1.0/formal/Extension.v#L232) | проверено |
| `SURKVII.Extension.pull_profile_equiv` | [SURK-VII-v1.0/formal/Extension.v:241](SURK-VII-v1.0/formal/Extension.v#L241) | проверено |
| `SURKVII.Extension.t05_open` | [SURK-VII-v1.0/formal/Extension.v:271](SURK-VII-v1.0/formal/Extension.v#L271) | проверено |
| `SURKVII.Extension.t05_graph` | [SURK-VII-v1.0/formal/Extension.v:281](SURK-VII-v1.0/formal/Extension.v#L281) | проверено |
| `SURKVII.Extension.finite_selection` | [SURK-VII-v1.0/formal/Extension.v:286](SURK-VII-v1.0/formal/Extension.v#L286) | проверено |
| `SURKVII.Extension.embed_finite` | [SURK-VII-v1.0/formal/Extension.v:297](SURK-VII-v1.0/formal/Extension.v#L297) | проверено |
| `SURKVII.Extension.finite_exact` | [SURK-VII-v1.0/formal/Extension.v:302](SURK-VII-v1.0/formal/Extension.v#L302) | проверено |
| `SURKVII.Extension.t04_finite` | [SURK-VII-v1.0/formal/Extension.v:309](SURK-VII-v1.0/formal/Extension.v#L309) | проверено |
| `SURKVII.Extension.oldidx_bound` | [SURK-VII-v1.0/formal/Extension.v:324](SURK-VII-v1.0/formal/Extension.v#L324) | проверено |
| `SURKVII.Extension.slot_bound` | [SURK-VII-v1.0/formal/Extension.v:326](SURK-VII-v1.0/formal/Extension.v#L326) | проверено |
| `SURKVII.Extension.t04_local` | [SURK-VII-v1.0/formal/Extension.v:330](SURK-VII-v1.0/formal/Extension.v#L330) | проверено |
| `SURKVII.Extension.t04_det` | [SURK-VII-v1.0/formal/Extension.v:352](SURK-VII-v1.0/formal/Extension.v#L352) | проверено |
| `SURKVII.Extension.t04_target` | [SURK-VII-v1.0/formal/Extension.v:363](SURK-VII-v1.0/formal/Extension.v#L363) | проверено |
| `SURKVII.Extension.t04_old_truth` | [SURK-VII-v1.0/formal/Extension.v:381](SURK-VII-v1.0/formal/Extension.v#L381) | проверено |
| `SURKVII.Extension.old_consequence` | [SURK-VII-v1.0/formal/Extension.v:390](SURK-VII-v1.0/formal/Extension.v#L390) | проверено |
| `SURKVII.Extension.actual_read` | [SURK-VII-v1.0/formal/Extension.v:402](SURK-VII-v1.0/formal/Extension.v#L402) | проверено |
| `SURKVII.Extension.t06_finite_extension` | [SURK-VII-v1.0/formal/Extension.v:410](SURK-VII-v1.0/formal/Extension.v#L410) | проверено |
| `SURKVII.Extension.all_four` | [SURK-VII-v1.0/formal/Extension.v:434](SURK-VII-v1.0/formal/Extension.v#L434) | проверено |
| `SURKVII.ExternalAssembly.t09_with_verified_jr` | [SURK-VII-v1.0/formal/ExternalAssembly.v:4](SURK-VII-v1.0/formal/ExternalAssembly.v#L4) | проверено |
| `SURKVII.ExternalJR.fin_not_delta` | [SURK-VII-v1.0/formal/ExternalJR.v:7](SURK-VII-v1.0/formal/ExternalJR.v#L7) | проверено |
| `SURKVII.ExternalJR.reduced_delta` | [SURK-VII-v1.0/formal/ExternalJR.v:24](SURK-VII-v1.0/formal/ExternalJR.v#L24) | проверено |
| `SURKVII.ExternalJR.parent_child` | [SURK-VII-v1.0/formal/ExternalJR.v:50](SURK-VII-v1.0/formal/ExternalJR.v#L50) | проверено |
| `SURKVII.ExternalJR.side_child` | [SURK-VII-v1.0/formal/ExternalJR.v:56](SURK-VII-v1.0/formal/ExternalJR.v#L56) | проверено |
| `SURKVII.ExternalJR.parent_lt` | [SURK-VII-v1.0/formal/ExternalJR.v:62](SURK-VII-v1.0/formal/ExternalJR.v#L62) | проверено |
| `SURKVII.ExternalJR.prefix_region_closed` | [SURK-VII-v1.0/formal/ExternalJR.v:89](SURK-VII-v1.0/formal/ExternalJR.v#L89) | проверено |
| `SURKVII.ExternalJR.root_exists` | [SURK-VII-v1.0/formal/ExternalJR.v:97](SURK-VII-v1.0/formal/ExternalJR.v#L97) | проверено |
| `SURKVII.ExternalJR.extend_stage` | [SURK-VII-v1.0/formal/ExternalJR.v:108](SURK-VII-v1.0/formal/ExternalJR.v#L108) | проверено |
| `SURKVII.ExternalJR.tree_stages` | [SURK-VII-v1.0/formal/ExternalJR.v:162](SURK-VII-v1.0/formal/ExternalJR.v#L162) | проверено |
| `SURKVII.ExternalJR.checked_tree` | [SURK-VII-v1.0/formal/ExternalJR.v:180](SURK-VII-v1.0/formal/ExternalJR.v#L180) | проверено |
| `SURKVII.ExternalJR.branch_bound` | [SURK-VII-v1.0/formal/ExternalJR.v:220](SURK-VII-v1.0/formal/ExternalJR.v#L220) | проверено |
| `SURKVII.ExternalJR.branch_prefix` | [SURK-VII-v1.0/formal/ExternalJR.v:222](SURK-VII-v1.0/formal/ExternalJR.v#L222) | проверено |
| `SURKVII.ExternalJR.jr_bad_reduction` | [SURK-VII-v1.0/formal/ExternalJR.v:229](SURK-VII-v1.0/formal/ExternalJR.v#L229) | проверено |
| `SURKVII.ExternalJR.jr_compact_independent` | [SURK-VII-v1.0/formal/ExternalJR.v:302](SURK-VII-v1.0/formal/ExternalJR.v#L302) | проверено |
| `SURKVII.FormulaFold.dis_div` | [SURK-VII-v1.0/formal/FormulaFold.v:25](SURK-VII-v1.0/formal/FormulaFold.v#L25) | проверено |
| `SURKVII.FormulaFold.node_valid` | [SURK-VII-v1.0/formal/FormulaFold.v:30](SURK-VII-v1.0/formal/FormulaFold.v#L30) | проверено |
| `SURKVII.FormulaFold.history_valid` | [SURK-VII-v1.0/formal/FormulaFold.v:51](SURK-VII-v1.0/formal/FormulaFold.v#L51) | проверено |
| `SURKVII.FormulaFold.fold_code_valid` | [SURK-VII-v1.0/formal/FormulaFold.v:59](SURK-VII-v1.0/formal/FormulaFold.v#L59) | проверено |
| `SURKVII.FormulaFold.r_lookup` | [SURK-VII-v1.0/formal/FormulaFold.v:74](SURK-VII-v1.0/formal/FormulaFold.v#L74) | проверено |
| `SURKVII.FormulaFold.r_node` | [SURK-VII-v1.0/formal/FormulaFold.v:77](SURK-VII-v1.0/formal/FormulaFold.v#L77) | проверено |
| `SURKVII.FormulaFold.r_fold_code` | [SURK-VII-v1.0/formal/FormulaFold.v:89](SURK-VII-v1.0/formal/FormulaFold.v#L89) | проверено |
| `SURKVII.FormulaFold.syntax_rules` | [SURK-VII-v1.0/formal/FormulaFold.v:102](SURK-VII-v1.0/formal/FormulaFold.v#L102) | проверено |
| `SURKVII.FormulaFold.syntax_valid` | [SURK-VII-v1.0/formal/FormulaFold.v:104](SURK-VII-v1.0/formal/FormulaFold.v#L104) | проверено |
| `SURKVII.FormulaFold.slot_mod` | [SURK-VII-v1.0/formal/FormulaFold.v:107](SURK-VII-v1.0/formal/FormulaFold.v#L107) | проверено |
| `SURKVII.FormulaFold.max_append` | [SURK-VII-v1.0/formal/FormulaFold.v:116](SURK-VII-v1.0/formal/FormulaFold.v#L116) | проверено |
| `SURKVII.FormulaFold.width_valid` | [SURK-VII-v1.0/formal/FormulaFold.v:119](SURK-VII-v1.0/formal/FormulaFold.v#L119) | проверено |
| `SURKVII.FormulaFold.r_max` | [SURK-VII-v1.0/formal/FormulaFold.v:127](SURK-VII-v1.0/formal/FormulaFold.v#L127) | проверено |
| `SURKVII.FormulaFold.width_rules` | [SURK-VII-v1.0/formal/FormulaFold.v:132](SURK-VII-v1.0/formal/FormulaFold.v#L132) | проверено |
| `SURKVII.Interpreter.r_iter` | [SURK-VII-v1.0/formal/Interpreter.v:7](SURK-VII-v1.0/formal/Interpreter.v#L7) | проверено |
| `SURKVII.Interpreter.r_fetch` | [SURK-VII-v1.0/formal/Interpreter.v:16](SURK-VII-v1.0/formal/Interpreter.v#L16) | проверено |
| `SURKVII.Interpreter.fetch_head` | [SURK-VII-v1.0/formal/Interpreter.v:20](SURK-VII-v1.0/formal/Interpreter.v#L20) | проверено |
| `SURKVII.Interpreter.fetch_tail` | [SURK-VII-v1.0/formal/Interpreter.v:22](SURK-VII-v1.0/formal/Interpreter.v#L22) | проверено |
| `SURKVII.Interpreter.fetch_table` | [SURK-VII-v1.0/formal/Interpreter.v:24](SURK-VII-v1.0/formal/Interpreter.v#L24) | проверено |
| `SURKVII.Interpreter.in_loop` | [SURK-VII-v1.0/formal/Interpreter.v:31](SURK-VII-v1.0/formal/Interpreter.v#L31) | проверено |
| `SURKVII.Interpreter.with_arg` | [SURK-VII-v1.0/formal/Interpreter.v:34](SURK-VII-v1.0/formal/Interpreter.v#L34) | проверено |
| `SURKVII.Interpreter.r_table` | [SURK-VII-v1.0/formal/Interpreter.v:45](SURK-VII-v1.0/formal/Interpreter.v#L45) | проверено |
| `SURKVII.Interpreter.fetch_instruction` | [SURK-VII-v1.0/formal/Interpreter.v:56](SURK-VII-v1.0/formal/Interpreter.v#L56) | проверено |
| `SURKVII.Interpreter.r_instr` | [SURK-VII-v1.0/formal/Interpreter.v:62](SURK-VII-v1.0/formal/Interpreter.v#L62) | проверено |
| `SURKVII.Interpreter.reg_at_make` | [SURK-VII-v1.0/formal/Interpreter.v:71](SURK-VII-v1.0/formal/Interpreter.v#L71) | проверено |
| `SURKVII.Interpreter.set_matches` | [SURK-VII-v1.0/formal/Interpreter.v:94](SURK-VII-v1.0/formal/Interpreter.v#L94) | проверено |
| `SURKVII.Interpreter.tick_busy` | [SURK-VII-v1.0/formal/Interpreter.v:100](SURK-VII-v1.0/formal/Interpreter.v#L100) | проверено |
| `SURKVII.Interpreter.done_fixed` | [SURK-VII-v1.0/formal/Interpreter.v:117](SURK-VII-v1.0/formal/Interpreter.v#L117) | проверено |
| `SURKVII.Interpreter.done_iter` | [SURK-VII-v1.0/formal/Interpreter.v:119](SURK-VII-v1.0/formal/Interpreter.v#L119) | проверено |
| `SURKVII.Interpreter.bounded_correct` | [SURK-VII-v1.0/formal/Interpreter.v:121](SURK-VII-v1.0/formal/Interpreter.v#L121) | проверено |
| `SURKVII.Interpreter.r_reg` | [SURK-VII-v1.0/formal/Interpreter.v:134](SURK-VII-v1.0/formal/Interpreter.v#L134) | проверено |
| `SURKVII.Interpreter.r_set` | [SURK-VII-v1.0/formal/Interpreter.v:137](SURK-VII-v1.0/formal/Interpreter.v#L137) | проверено |
| `SURKVII.Interpreter.r_start` | [SURK-VII-v1.0/formal/Interpreter.v:146](SURK-VII-v1.0/formal/Interpreter.v#L146) | проверено |
| `SURKVII.Interpreter.r_busy` | [SURK-VII-v1.0/formal/Interpreter.v:151](SURK-VII-v1.0/formal/Interpreter.v#L151) | проверено |
| `SURKVII.Interpreter.r_done` | [SURK-VII-v1.0/formal/Interpreter.v:153](SURK-VII-v1.0/formal/Interpreter.v#L153) | проверено |
| `SURKVII.Interpreter.r_transition` | [SURK-VII-v1.0/formal/Interpreter.v:155](SURK-VII-v1.0/formal/Interpreter.v#L155) | проверено |
| `SURKVII.Interpreter.lift_callback` | [SURK-VII-v1.0/formal/Interpreter.v:179](SURK-VII-v1.0/formal/Interpreter.v#L179) | проверено |
| `SURKVII.Interpreter.r_bounded` | [SURK-VII-v1.0/formal/Interpreter.v:185](SURK-VII-v1.0/formal/Interpreter.v#L185) | проверено |
| `SURKVII.Interpreter.r_call_virtual` | [SURK-VII-v1.0/formal/Interpreter.v:198](SURK-VII-v1.0/formal/Interpreter.v#L198) | проверено |
| `SURKVII.Interpreter.r_call_empty` | [SURK-VII-v1.0/formal/Interpreter.v:217](SURK-VII-v1.0/formal/Interpreter.v#L217) | проверено |
| `SURKVII.Interpreter.r_call_same` | [SURK-VII-v1.0/formal/Interpreter.v:220](SURK-VII-v1.0/formal/Interpreter.v#L220) | проверено |
| `SURKVII.Interpreter.computes_compose` | [SURK-VII-v1.0/formal/Interpreter.v:223](SURK-VII-v1.0/formal/Interpreter.v#L223) | проверено |
| `SURKVII.Interpreter.ordinary_bounded_index` | [SURK-VII-v1.0/formal/Interpreter.v:229](SURK-VII-v1.0/formal/Interpreter.v#L229) | проверено |
| `SURKVII.Interpreter.r_z` | [SURK-VII-v1.0/formal/Interpreter.v:239](SURK-VII-v1.0/formal/Interpreter.v#L239) | проверено |
| `SURKVII.Interpreter.packed_output` | [SURK-VII-v1.0/formal/Interpreter.v:245](SURK-VII-v1.0/formal/Interpreter.v#L245) | проверено |
| `SURKVII.JointApprox.choice_matrix` | [SURK-VII-v1.0/formal/JointApprox.v:16](SURK-VII-v1.0/formal/JointApprox.v#L16) | проверено |
| `SURKVII.JointApprox.increasing_mono` | [SURK-VII-v1.0/formal/JointApprox.v:23](SURK-VII-v1.0/formal/JointApprox.v#L23) | проверено |
| `SURKVII.JointApprox.coherent_closed` | [SURK-VII-v1.0/formal/JointApprox.v:29](SURK-VII-v1.0/formal/JointApprox.v#L29) | проверено |
| `SURKVII.JointApprox.coherent_exact` | [SURK-VII-v1.0/formal/JointApprox.v:48](SURK-VII-v1.0/formal/JointApprox.v#L48) | проверено |
| `SURKVII.JointApprox.joint_cover` | [SURK-VII-v1.0/formal/JointApprox.v:59](SURK-VII-v1.0/formal/JointApprox.v#L59) | проверено |
| `SURKVII.JointApprox.cover_joint` | [SURK-VII-v1.0/formal/JointApprox.v:71](SURK-VII-v1.0/formal/JointApprox.v#L71) | проверено |
| `SURKVII.JointApprox.joint_ambient` | [SURK-VII-v1.0/formal/JointApprox.v:81](SURK-VII-v1.0/formal/JointApprox.v#L81) | проверено |
| `SURKVII.JointApprox.ambient_joint` | [SURK-VII-v1.0/formal/JointApprox.v:89](SURK-VII-v1.0/formal/JointApprox.v#L89) | проверено |
| `SURKVII.JointApprox.uniform_piece` | [SURK-VII-v1.0/formal/JointApprox.v:108](SURK-VII-v1.0/formal/JointApprox.v#L108) | проверено |
| `SURKVII.JointApprox.t08_three_forms` | [SURK-VII-v1.0/formal/JointApprox.v:128](SURK-VII-v1.0/formal/JointApprox.v#L128) | проверено |
| `SURKVII.JRReduction.outside_cons` | [SURK-VII-v1.0/formal/JRReduction.v:11](SURK-VII-v1.0/formal/JRReduction.v#L11) | проверено |
| `SURKVII.JRReduction.outside_cut` | [SURK-VII-v1.0/formal/JRReduction.v:14](SURK-VII-v1.0/formal/JRReduction.v#L14) | проверено |
| `SURKVII.JRReduction.outside_open` | [SURK-VII-v1.0/formal/JRReduction.v:24](SURK-VII-v1.0/formal/JRReduction.v#L24) | проверено |
| `SURKVII.JRReduction.cylinder_open` | [SURK-VII-v1.0/formal/JRReduction.v:30](SURK-VII-v1.0/formal/JRReduction.v#L30) | проверено |
| `SURKVII.JRReduction.cylinder_closed` | [SURK-VII-v1.0/formal/JRReduction.v:32](SURK-VII-v1.0/formal/JRReduction.v#L32) | проверено |
| `SURKVII.JRReduction.closed_and` | [SURK-VII-v1.0/formal/JRReduction.v:34](SURK-VII-v1.0/formal/JRReduction.v#L34) | проверено |
| `SURKVII.JRReduction.closed_extensional` | [SURK-VII-v1.0/formal/JRReduction.v:42](SURK-VII-v1.0/formal/JRReduction.v#L42) | проверено |
| `SURKVII.JRReduction.small_mono` | [SURK-VII-v1.0/formal/JRReduction.v:56](SURK-VII-v1.0/formal/JRReduction.v#L56) | проверено |
| `SURKVII.JRReduction.small_empty` | [SURK-VII-v1.0/formal/JRReduction.v:58](SURK-VII-v1.0/formal/JRReduction.v#L58) | проверено |
| `SURKVII.JRReduction.small_countable` | [SURK-VII-v1.0/formal/JRReduction.v:66](SURK-VII-v1.0/formal/JRReduction.v#L66) | проверено |
| `SURKVII.JRReduction.small_merge` | [SURK-VII-v1.0/formal/JRReduction.v:75](SURK-VII-v1.0/formal/JRReduction.v#L75) | проверено |
| `SURKVII.JRReduction.closed_cont_small` | [SURK-VII-v1.0/formal/JRReduction.v:81](SURK-VII-v1.0/formal/JRReduction.v#L81) | проверено |
| `SURKVII.JRReduction.no_pieces_small` | [SURK-VII-v1.0/formal/JRReduction.v:89](SURK-VII-v1.0/formal/JRReduction.v#L89) | проверено |
| `SURKVII.JRReduction.irred_mono` | [SURK-VII-v1.0/formal/JRReduction.v:94](SURK-VII-v1.0/formal/JRReduction.v#L94) | проверено |
| `SURKVII.JRReduction.irred_remove_target` | [SURK-VII-v1.0/formal/JRReduction.v:96](SURK-VII-v1.0/formal/JRReduction.v#L96) | проверено |
| `SURKVII.JRReduction.irred_narrow` | [SURK-VII-v1.0/formal/JRReduction.v:102](SURK-VII-v1.0/formal/JRReduction.v#L102) | проверено |
| `SURKVII.JRReduction.irred_conflict` | [SURK-VII-v1.0/formal/JRReduction.v:110](SURK-VII-v1.0/formal/JRReduction.v#L110) | проверено |
| `SURKVII.JRReduction.small_regions` | [SURK-VII-v1.0/formal/JRReduction.v:128](SURK-VII-v1.0/formal/JRReduction.v#L128) | проверено |
| `SURKVII.JRReduction.fresh_word` | [SURK-VII-v1.0/formal/JRReduction.v:140](SURK-VII-v1.0/formal/JRReduction.v#L140) | проверено |
| `SURKVII.JRReduction.outside_closed_part` | [SURK-VII-v1.0/formal/JRReduction.v:192](SURK-VII-v1.0/formal/JRReduction.v#L192) | проверено |
| `SURKVII.JRReduction.irred_targets_mono` | [SURK-VII-v1.0/formal/JRReduction.v:215](SURK-VII-v1.0/formal/JRReduction.v#L215) | проверено |
| `SURKVII.JRReduction.protect_list` | [SURK-VII-v1.0/formal/JRReduction.v:222](SURK-VII-v1.0/formal/JRReduction.v#L222) | проверено |
| `SURKVII.Jump.divmod_instruction` | [SURK-VII-v1.0/formal/Jump.v:8](SURK-VII-v1.0/formal/Jump.v#L8) | проверено |
| `SURKVII.Jump.advance_dec_jump` | [SURK-VII-v1.0/formal/Jump.v:15](SURK-VII-v1.0/formal/Jump.v#L15) | проверено |
| `SURKVII.Jump.unpack_pack` | [SURK-VII-v1.0/formal/Jump.v:27](SURK-VII-v1.0/formal/Jump.v#L27) | проверено |
| `SURKVII.Jump.unpack_bound` | [SURK-VII-v1.0/formal/Jump.v:33](SURK-VII-v1.0/formal/Jump.v#L33) | проверено |
| `SURKVII.Jump.instruction_bound` | [SURK-VII-v1.0/formal/Jump.v:39](SURK-VII-v1.0/formal/Jump.v#L39) | проверено |
| `SURKVII.Jump.instruction_past_end` | [SURK-VII-v1.0/formal/Jump.v:48](SURK-VII-v1.0/formal/Jump.v#L48) | проверено |
| `SURKVII.Jump.nth_double` | [SURK-VII-v1.0/formal/Jump.v:71](SURK-VII-v1.0/formal/Jump.v#L71) | проверено |
| `SURKVII.Jump.wrapper_at` | [SURK-VII-v1.0/formal/Jump.v:84](SURK-VII-v1.0/formal/Jump.v#L84) | проверено |
| `SURKVII.Jump.wrapper_halt` | [SURK-VII-v1.0/formal/Jump.v:98](SURK-VII-v1.0/formal/Jump.v#L98) | проверено |
| `SURKVII.Jump.write_reg_other` | [SURK-VII-v1.0/formal/Jump.v:112](SURK-VII-v1.0/formal/Jump.v#L112) | проверено |
| `SURKVII.Jump.wrap_preserves_step` | [SURK-VII-v1.0/formal/Jump.v:115](SURK-VII-v1.0/formal/Jump.v#L115) | проверено |
| `SURKVII.Jump.wrap_halt_rule` | [SURK-VII-v1.0/formal/Jump.v:171](SURK-VII-v1.0/formal/Jump.v#L171) | проверено |
| `SURKVII.Jump.wrap_runs_forward` | [SURK-VII-v1.0/formal/Jump.v:199](SURK-VII-v1.0/formal/Jump.v#L199) | проверено |
| `SURKVII.Jump.wrap_runs_backward` | [SURK-VII-v1.0/formal/Jump.v:212](SURK-VII-v1.0/formal/Jump.v#L212) | проверено |
| `SURKVII.Jump.diagonal_wrapper` | [SURK-VII-v1.0/formal/Jump.v:232](SURK-VII-v1.0/formal/Jump.v#L232) | проверено |
| `SURKVII.Jump.jump_strict_independent` | [SURK-VII-v1.0/formal/Jump.v:244](SURK-VII-v1.0/formal/Jump.v#L244) | проверено |
| `SURKVII.Language.slots` | [SURK-VII-v1.0/formal/Language.v:55](SURK-VII-v1.0/formal/Language.v#L55) | проверено |
| `SURKVII.Language.ev_local` | [SURK-VII-v1.0/formal/Language.v:67](SURK-VII-v1.0/formal/Language.v#L67) | проверено |
| `SURKVII.Language.ev_subst` | [SURK-VII-v1.0/formal/Language.v:77](SURK-VII-v1.0/formal/Language.v#L77) | проверено |
| `SURKVII.Language.max_list_bound` | [SURK-VII-v1.0/formal/Language.v:81](SURK-VII-v1.0/formal/Language.v#L81) | проверено |
| `SURKVII.Language.pref_weaken` | [SURK-VII-v1.0/formal/Language.v:89](SURK-VII-v1.0/formal/Language.v#L89) | проверено |
| `SURKVII.Language.pref_refl` | [SURK-VII-v1.0/formal/Language.v:91](SURK-VII-v1.0/formal/Language.v#L91) | проверено |
| `SURKVII.Language.pref_sym` | [SURK-VII-v1.0/formal/Language.v:93](SURK-VII-v1.0/formal/Language.v#L93) | проверено |
| `SURKVII.Language.pref_trans` | [SURK-VII-v1.0/formal/Language.v:95](SURK-VII-v1.0/formal/Language.v#L95) | проверено |
| `SURKVII.Language.eqs_sym` | [SURK-VII-v1.0/formal/Language.v:97](SURK-VII-v1.0/formal/Language.v#L97) | проверено |
| `SURKVII.Language.eqs_trans` | [SURK-VII-v1.0/formal/Language.v:99](SURK-VII-v1.0/formal/Language.v#L99) | проверено |
| `SURKVII.Language.prefix_length` | [SURK-VII-v1.0/formal/Language.v:101](SURK-VII-v1.0/formal/Language.v#L101) | проверено |
| `SURKVII.Language.prefix_nth` | [SURK-VII-v1.0/formal/Language.v:103](SURK-VII-v1.0/formal/Language.v#L103) | проверено |
| `SURKVII.Language.prefix_eq` | [SURK-VII-v1.0/formal/Language.v:109](SURK-VII-v1.0/formal/Language.v#L109) | проверено |
| `SURKVII.Language.cylinder_prefix` | [SURK-VII-v1.0/formal/Language.v:116](SURK-VII-v1.0/formal/Language.v#L116) | проверено |
| `SURKVII.Language.cylinder_word` | [SURK-VII-v1.0/formal/Language.v:123](SURK-VII-v1.0/formal/Language.v#L123) | проверено |
| `SURKVII.Language.cylinder_transfer` | [SURK-VII-v1.0/formal/Language.v:125](SURK-VII-v1.0/formal/Language.v#L125) | проверено |
| `SURKVII.Language.cylinder_padded` | [SURK-VII-v1.0/formal/Language.v:128](SURK-VII-v1.0/formal/Language.v#L128) | проверено |
| `SURKVII.Language.finite_horizon` | [SURK-VII-v1.0/formal/Language.v:132](SURK-VII-v1.0/formal/Language.v#L132) | проверено |
| `SURKVII.Language.words_spec` | [SURK-VII-v1.0/formal/Language.v:143](SURK-VII-v1.0/formal/Language.v#L143) | проверено |
| `SURKVII.Language.row_correct` | [SURK-VII-v1.0/formal/Language.v:158](SURK-VII-v1.0/formal/Language.v#L158) | проверено |
| `SURKVII.Language.rows_correct` | [SURK-VII-v1.0/formal/Language.v:175](SURK-VII-v1.0/formal/Language.v#L175) | проверено |
| `SURKVII.Language.formula_table_correct` | [SURK-VII-v1.0/formal/Language.v:184](SURK-VII-v1.0/formal/Language.v#L184) | проверено |
| `SURKVII.Language.table_formula` | [SURK-VII-v1.0/formal/Language.v:194](SURK-VII-v1.0/formal/Language.v#L194) | проверено |
| `SURKVII.Language.schedule_bounds` | [SURK-VII-v1.0/formal/Language.v:201](SURK-VII-v1.0/formal/Language.v#L201) | проверено |
| `SURKVII.Language.word_codec` | [SURK-VII-v1.0/formal/Language.v:214](SURK-VII-v1.0/formal/Language.v#L214) | проверено |
| `SURKVII.Language.replace_correct` | [SURK-VII-v1.0/formal/Language.v:229](SURK-VII-v1.0/formal/Language.v#L229) | проверено |
| `SURKVII.Levels.truth_bit_spec` | [SURK-VII-v1.0/formal/Levels.v:6](SURK-VII-v1.0/formal/Levels.v#L6) | проверено |
| `SURKVII.Levels.truth_bit_ext` | [SURK-VII-v1.0/formal/Levels.v:8](SURK-VII-v1.0/formal/Levels.v#L8) | проверено |
| `SURKVII.Levels.not_all_dec` | [SURK-VII-v1.0/formal/Levels.v:10](SURK-VII-v1.0/formal/Levels.v#L10) | проверено |
| `SURKVII.Levels.sameP_sym` | [SURK-VII-v1.0/formal/Levels.v:16](SURK-VII-v1.0/formal/Levels.v#L16) | проверено |
| `SURKVII.Levels.finite_from_uniform` | [SURK-VII-v1.0/formal/Levels.v:18](SURK-VII-v1.0/formal/Levels.v#L18) | проверено |
| `SURKVII.Levels.t01_finite` | [SURK-VII-v1.0/formal/Levels.v:32](SURK-VII-v1.0/formal/Levels.v#L32) | проверено |
| `SURKVII.Levels.t01_local` | [SURK-VII-v1.0/formal/Levels.v:49](SURK-VII-v1.0/formal/Levels.v#L49) | проверено |
| `SURKVII.Levels.stable_delta` | [SURK-VII-v1.0/formal/Levels.v:60](SURK-VII-v1.0/formal/Levels.v#L60) | проверено |
| `SURKVII.Levels.finite_bound` | [SURK-VII-v1.0/formal/Levels.v:82](SURK-VII-v1.0/formal/Levels.v#L82) | проверено |
| `SURKVII.Levels.least_nat` | [SURK-VII-v1.0/formal/Levels.v:92](SURK-VII-v1.0/formal/Levels.v#L92) | проверено |
| `SURKVII.Levels.delta_stable` | [SURK-VII-v1.0/formal/Levels.v:102](SURK-VII-v1.0/formal/Levels.v#L102) | проверено |
| `SURKVII.Levels.t01_stable` | [SURK-VII-v1.0/formal/Levels.v:151](SURK-VII-v1.0/formal/Levels.v#L151) | проверено |
| `SURKVII.Levels.t01_full` | [SURK-VII-v1.0/formal/Levels.v:157](SURK-VII-v1.0/formal/Levels.v#L157) | проверено |
| `SURKVII.Levels.finite_local` | [SURK-VII-v1.0/formal/Levels.v:171](SURK-VII-v1.0/formal/Levels.v#L171) | проверено |
| `SURKVII.Levels.stable_det` | [SURK-VII-v1.0/formal/Levels.v:176](SURK-VII-v1.0/formal/Levels.v#L176) | проверено |
| `SURKVII.Levels.t01_chain` | [SURK-VII-v1.0/formal/Levels.v:184](SURK-VII-v1.0/formal/Levels.v#L184) | проверено |
| `SURKVII.Levels.cylinder_append` | [SURK-VII-v1.0/formal/Levels.v:197](SURK-VII-v1.0/formal/Levels.v#L197) | проверено |
| `SURKVII.Levels.cylinder_snoc` | [SURK-VII-v1.0/formal/Levels.v:202](SURK-VII-v1.0/formal/Levels.v#L202) | проверено |
| `SURKVII.Levels.prefix_snoc` | [SURK-VII-v1.0/formal/Levels.v:210](SURK-VII-v1.0/formal/Levels.v#L210) | проверено |
| `SURKVII.Levels.compact_full_stream` | [SURK-VII-v1.0/formal/Levels.v:217](SURK-VII-v1.0/formal/Levels.v#L217) | проверено |
| `SURKVII.Levels.compact_local_table` | [SURK-VII-v1.0/formal/Levels.v:248](SURK-VII-v1.0/formal/Levels.v#L248) | проверено |
| `SURKVII.Levels.t02_compact` | [SURK-VII-v1.0/formal/Levels.v:274](SURK-VII-v1.0/formal/Levels.v#L274) | проверено |
| `SURKVII.Levels.closed_fiber` | [SURK-VII-v1.0/formal/Levels.v:282](SURK-VII-v1.0/formal/Levels.v#L282) | проверено |
| `SURKVII.Levels.t02_countable` | [SURK-VII-v1.0/formal/Levels.v:293](SURK-VII-v1.0/formal/Levels.v#L293) | проверено |
| `SURKVII.Levels.compact_is_closed` | [SURK-VII-v1.0/formal/Levels.v:312](SURK-VII-v1.0/formal/Levels.v#L312) | проверено |
| `SURKVII.Levels.t02_finite_image` | [SURK-VII-v1.0/formal/Levels.v:331](SURK-VII-v1.0/formal/Levels.v#L331) | проверено |
| `SURKVII.Limit.diff_zero` | [SURK-VII-v1.0/formal/Limit.v:9](SURK-VII-v1.0/formal/Limit.v#L9) | проверено |
| `SURKVII.Limit.parameterized_change_search` | [SURK-VII-v1.0/formal/Limit.v:13](SURK-VII-v1.0/formal/Limit.v#L13) | проверено |
| `SURKVII.Limit.r_kstage` | [SURK-VII-v1.0/formal/Limit.v:35](SURK-VII-v1.0/formal/Limit.v#L35) | проверено |
| `SURKVII.Limit.r_stage` | [SURK-VII-v1.0/formal/Limit.v:43](SURK-VII-v1.0/formal/Limit.v#L43) | проверено |
| `SURKVII.Limit.uniform_bounded_stage` | [SURK-VII-v1.0/formal/Limit.v:54](SURK-VII-v1.0/formal/Limit.v#L54) | проверено |
| `SURKVII.Limit.halting_oracle_to_limit` | [SURK-VII-v1.0/formal/Limit.v:59](SURK-VII-v1.0/formal/Limit.v#L59) | проверено |
| `SURKVII.Limit.limit_to_halting_oracle` | [SURK-VII-v1.0/formal/Limit.v:68](SURK-VII-v1.0/formal/Limit.v#L68) | проверено |
| `SURKVII.Limit.shoenfield_independent` | [SURK-VII-v1.0/formal/Limit.v:96](SURK-VII-v1.0/formal/Limit.v#L96) | проверено |
| `SURKVII.Machine.singleton_local` | [SURK-VII-v1.0/formal/Machine.v:6](SURK-VII-v1.0/formal/Machine.v#L6) | проверено |
| `SURKVII.Machine.singleton_formula_eval` | [SURK-VII-v1.0/formal/Machine.v:16](SURK-VII-v1.0/formal/Machine.v#L16) | проверено |
| `SURKVII.Machine.singleton_limits` | [SURK-VII-v1.0/formal/Machine.v:31](SURK-VII-v1.0/formal/Machine.v#L31) | проверено |
| `SURKVII.Machine.bounded_oracle_converges` | [SURK-VII-v1.0/formal/Machine.v:42](SURK-VII-v1.0/formal/Machine.v#L42) | проверено |
| `SURKVII.Machine.named_haltset` | [SURK-VII-v1.0/formal/Machine.v:57](SURK-VII-v1.0/formal/Machine.v#L57) | проверено |
| `SURKVII.Machine.named_jump_ext` | [SURK-VII-v1.0/formal/Machine.v:63](SURK-VII-v1.0/formal/Machine.v#L63) | проверено |
| `SURKVII.Machine.jump2_named` | [SURK-VII-v1.0/formal/Machine.v:66](SURK-VII-v1.0/formal/Machine.v#L66) | проверено |
| `SURKVII.Machine.jump2_not_reduces` | [SURK-VII-v1.0/formal/Machine.v:74](SURK-VII-v1.0/formal/Machine.v#L74) | проверено |
| `SURKVII.Machine.haltset_not_decidable` | [SURK-VII-v1.0/formal/Machine.v:80](SURK-VII-v1.0/formal/Machine.v#L80) | проверено |
| `SURKVII.Machine.oracle_identity` | [SURK-VII-v1.0/formal/Machine.v:83](SURK-VII-v1.0/formal/Machine.v#L83) | проверено |
| `SURKVII.Machine.haltset_reduces_self` | [SURK-VII-v1.0/formal/Machine.v:89](SURK-VII-v1.0/formal/Machine.v#L89) | проверено |
| `SURKVII.Machine.haltset_stage_converges` | [SURK-VII-v1.0/formal/Machine.v:95](SURK-VII-v1.0/formal/Machine.v#L95) | проверено |
| `SURKVII.MachineModel.unpack_cantor` | [SURK-VII-v1.0/formal/MachineModel.v:11](SURK-VII-v1.0/formal/MachineModel.v#L11) | проверено |
| `SURKVII.MachineModel.pack_cantor` | [SURK-VII-v1.0/formal/MachineModel.v:19](SURK-VII-v1.0/formal/MachineModel.v#L19) | проверено |
| `SURKVII.MachineModel.pack_left` | [SURK-VII-v1.0/formal/MachineModel.v:25](SURK-VII-v1.0/formal/MachineModel.v#L25) | проверено |
| `SURKVII.MachineModel.pack_right` | [SURK-VII-v1.0/formal/MachineModel.v:27](SURK-VII-v1.0/formal/MachineModel.v#L27) | проверено |
| `SURKVII.MachineModel.pair_codec` | [SURK-VII-v1.0/formal/MachineModel.v:34](SURK-VII-v1.0/formal/MachineModel.v#L34) | проверено |
| `SURKVII.MachineModel.code_divmod` | [SURK-VII-v1.0/formal/MachineModel.v:55](SURK-VII-v1.0/formal/MachineModel.v#L55) | проверено |
| `SURKVII.MachineModel.decode_with_fuel` | [SURK-VII-v1.0/formal/MachineModel.v:60](SURK-VII-v1.0/formal/MachineModel.v#L60) | проверено |
| `SURKVII.MachineModel.code_roundtrip` | [SURK-VII-v1.0/formal/MachineModel.v:96](SURK-VII-v1.0/formal/MachineModel.v#L96) | проверено |
| `SURKVII.MachineModel.instruction_code` | [SURK-VII-v1.0/formal/MachineModel.v:108](SURK-VII-v1.0/formal/MachineModel.v#L108) | проверено |
| `SURKVII.MachineTrace.fuel_from_monotone` | [SURK-VII-v1.0/formal/MachineTrace.v:5](SURK-VII-v1.0/formal/MachineTrace.v#L5) | проверено |
| `SURKVII.MachineTrace.fuel_monotone` | [SURK-VII-v1.0/formal/MachineTrace.v:13](SURK-VII-v1.0/formal/MachineTrace.v#L13) | проверено |
| `SURKVII.MachineTrace.advance_oracle_ext` | [SURK-VII-v1.0/formal/MachineTrace.v:18](SURK-VII-v1.0/formal/MachineTrace.v#L18) | проверено |
| `SURKVII.MachineTrace.oracle_run_ext` | [SURK-VII-v1.0/formal/MachineTrace.v:26](SURK-VII-v1.0/formal/MachineTrace.v#L26) | проверено |
| `SURKVII.MachineTrace.one_oracle_trace` | [SURK-VII-v1.0/formal/MachineTrace.v:32](SURK-VII-v1.0/formal/MachineTrace.v#L32) | проверено |
| `SURKVII.MachineTrace.finite_oracle_trace` | [SURK-VII-v1.0/formal/MachineTrace.v:43](SURK-VII-v1.0/formal/MachineTrace.v#L43) | проверено |
| `SURKVII.MachineTrace.finite_halting_approx` | [SURK-VII-v1.0/formal/MachineTrace.v:59](SURK-VII-v1.0/formal/MachineTrace.v#L59) | проверено |
| `SURKVII.Numeric.clear_ok` | [SURK-VII-v1.0/formal/Numeric.v:8](SURK-VII-v1.0/formal/Numeric.v#L8) | проверено |
| `SURKVII.Numeric.move_ok` | [SURK-VII-v1.0/formal/Numeric.v:18](SURK-VII-v1.0/formal/Numeric.v#L18) | проверено |
| `SURKVII.Numeric.scatter_ok` | [SURK-VII-v1.0/formal/Numeric.v:37](SURK-VII-v1.0/formal/Numeric.v#L37) | проверено |
| `SURKVII.Numeric.duplicate_ok` | [SURK-VII-v1.0/formal/Numeric.v:55](SURK-VII-v1.0/formal/Numeric.v#L55) | проверено |
| `SURKVII.Numeric.literal_ok` | [SURK-VII-v1.0/formal/Numeric.v:72](SURK-VII-v1.0/formal/Numeric.v#L72) | проверено |
| `SURKVII.Numeric.r_var` | [SURK-VII-v1.0/formal/Numeric.v:93](SURK-VII-v1.0/formal/Numeric.v#L93) | проверено |
| `SURKVII.Numeric.r_const` | [SURK-VII-v1.0/formal/Numeric.v:100](SURK-VII-v1.0/formal/Numeric.v#L100) | проверено |
| `SURKVII.Numeric.r_succ` | [SURK-VII-v1.0/formal/Numeric.v:106](SURK-VII-v1.0/formal/Numeric.v#L106) | проверено |
| `SURKVII.Numeric.r_ask` | [SURK-VII-v1.0/formal/Numeric.v:112](SURK-VII-v1.0/formal/Numeric.v#L112) | проверено |
| `SURKVII.Numeric.r_if` | [SURK-VII-v1.0/formal/Numeric.v:118](SURK-VII-v1.0/formal/Numeric.v#L118) | проверено |
| `SURKVII.Numeric.r_ext` | [SURK-VII-v1.0/formal/Numeric.v:131](SURK-VII-v1.0/formal/Numeric.v#L131) | проверено |
| `SURKVII.Numeric.r_adapt` | [SURK-VII-v1.0/formal/Numeric.v:135](SURK-VII-v1.0/formal/Numeric.v#L135) | проверено |
| `SURKVII.Numeric.lift_loop` | [SURK-VII-v1.0/formal/Numeric.v:146](SURK-VII-v1.0/formal/Numeric.v#L146) | проверено |
| `SURKVII.Numeric.take_ok` | [SURK-VII-v1.0/formal/Numeric.v:151](SURK-VII-v1.0/formal/Numeric.v#L151) | проверено |
| `SURKVII.Numeric.r_fold` | [SURK-VII-v1.0/formal/Numeric.v:161](SURK-VII-v1.0/formal/Numeric.v#L161) | проверено |
| `SURKVII.Numeric.initial_rep` | [SURK-VII-v1.0/formal/Numeric.v:215](SURK-VII-v1.0/formal/Numeric.v#L215) | проверено |
| `SURKVII.Numeric.assemble_length` | [SURK-VII-v1.0/formal/Numeric.v:218](SURK-VII-v1.0/formal/Numeric.v#L218) | проверено |
| `SURKVII.Numeric.end_halts` | [SURK-VII-v1.0/formal/Numeric.v:220](SURK-VII-v1.0/formal/Numeric.v#L220) | проверено |
| `SURKVII.Numeric.r_computes` | [SURK-VII-v1.0/formal/Numeric.v:222](SURK-VII-v1.0/formal/Numeric.v#L222) | проверено |
| `SURKVII.Representation.t12_pullback` | [SURK-VII-v1.0/formal/Representation.v:10](SURK-VII-v1.0/formal/Representation.v#L10) | проверено |
| `SURKVII.Representation.c11_structure` | [SURK-VII-v1.0/formal/Representation.v:47](SURK-VII-v1.0/formal/Representation.v#L47) | проверено |
| `SURKVII.Representation.c12_future` | [SURK-VII-v1.0/formal/Representation.v:67](SURK-VII-v1.0/formal/Representation.v#L67) | проверено |
| `SURKVII.Representation.c13_cycle` | [SURK-VII-v1.0/formal/Representation.v:95](SURK-VII-v1.0/formal/Representation.v#L95) | проверено |
| `SURKVII.Resources.tree_trace_local` | [SURK-VII-v1.0/formal/Resources.v:14](SURK-VII-v1.0/formal/Resources.v#L14) | проверено |
| `SURKVII.Resources.flip_else` | [SURK-VII-v1.0/formal/Resources.v:24](SURK-VII-v1.0/formal/Resources.v#L24) | проверено |
| `SURKVII.Resources.parity_range_flip` | [SURK-VII-v1.0/formal/Resources.v:26](SURK-VII-v1.0/formal/Resources.v#L26) | проверено |
| `SURKVII.Resources.parity_flip` | [SURK-VII-v1.0/formal/Resources.v:40](SURK-VII-v1.0/formal/Resources.v#L40) | проверено |
| `SURKVII.Resources.parity_tree_spec` | [SURK-VII-v1.0/formal/Resources.v:47](SURK-VII-v1.0/formal/Resources.v#L47) | проверено |
| `SURKVII.Resources.parity_lower` | [SURK-VII-v1.0/formal/Resources.v:57](SURK-VII-v1.0/formal/Resources.v#L57) | проверено |
| `SURKVII.Resources.parity_single_query` | [SURK-VII-v1.0/formal/Resources.v:76](SURK-VII-v1.0/formal/Resources.v#L76) | проверено |
| `SURKVII.Resources.parity_finite_preserved` | [SURK-VII-v1.0/formal/Resources.v:80](SURK-VII-v1.0/formal/Resources.v#L80) | проверено |
| `SURKVII.Resources.nonconstant_read` | [SURK-VII-v1.0/formal/Resources.v:86](SURK-VII-v1.0/formal/Resources.v#L86) | проверено |
| `SURKVII.Resources.c08_parity_queries` | [SURK-VII-v1.0/formal/Resources.v:94](SURK-VII-v1.0/formal/Resources.v#L94) | проверено |
| `SURKVII.Resources.subst_support` | [SURK-VII-v1.0/formal/Resources.v:121](SURK-VII-v1.0/formal/Resources.v#L121) | проверено |
| `SURKVII.Resources.support_covers` | [SURK-VII-v1.0/formal/Resources.v:134](SURK-VII-v1.0/formal/Resources.v#L134) | проверено |
| `SURKVII.Resources.t10_query_budget` | [SURK-VII-v1.0/formal/Resources.v:146](SURK-VII-v1.0/formal/Resources.v#L146) | проверено |
| `SURKVII.Resources.c09_budget` | [SURK-VII-v1.0/formal/Resources.v:171](SURK-VII-v1.0/formal/Resources.v#L171) | проверено |
| `SURKVII.Resources.c08_finite_queries` | [SURK-VII-v1.0/formal/Resources.v:211](SURK-VII-v1.0/formal/Resources.v#L211) | проверено |
| `SURKVII.Search.lift_one` | [SURK-VII-v1.0/formal/Search.v:9](SURK-VII-v1.0/formal/Search.v#L9) | проверено |
| `SURKVII.Search.bind_bound` | [SURK-VII-v1.0/formal/Search.v:12](SURK-VII-v1.0/formal/Search.v#L12) | проверено |
| `SURKVII.Search.trial` | [SURK-VII-v1.0/formal/Search.v:22](SURK-VII-v1.0/formal/Search.v#L22) | проверено |
| `SURKVII.Search.search_forward` | [SURK-VII-v1.0/formal/Search.v:25](SURK-VII-v1.0/formal/Search.v#L25) | проверено |
| `SURKVII.Search.search_sound` | [SURK-VII-v1.0/formal/Search.v:51](SURK-VII-v1.0/formal/Search.v#L51) | проверено |
| `SURKVII.Search.r_until` | [SURK-VII-v1.0/formal/Search.v:75](SURK-VII-v1.0/formal/Search.v#L75) | проверено |
| `SURKVII.Specialize.spec_sites` | [SURK-VII-v1.0/formal/Specialize.v:14](SURK-VII-v1.0/formal/Specialize.v#L14) | проверено |
| `SURKVII.Specialize.spec_entry` | [SURK-VII-v1.0/formal/Specialize.v:23](SURK-VII-v1.0/formal/Specialize.v#L23) | проверено |
| `SURKVII.Specialize.special_run_iff` | [SURK-VII-v1.0/formal/Specialize.v:33](SURK-VII-v1.0/formal/Specialize.v#L33) | проверено |
| `SURKVII.Specialize.assemble_cat` | [SURK-VII-v1.0/formal/Specialize.v:48](SURK-VII-v1.0/formal/Specialize.v#L48) | проверено |
| `SURKVII.Specialize.literal_ops` | [SURK-VII-v1.0/formal/Specialize.v:52](SURK-VII-v1.0/formal/Specialize.v#L52) | проверено |
| `SURKVII.Specialize.spec_ops` | [SURK-VII-v1.0/formal/Specialize.v:56](SURK-VII-v1.0/formal/Specialize.v#L56) | проверено |
| `SURKVII.Specialize.encode_append` | [SURK-VII-v1.0/formal/Specialize.v:64](SURK-VII-v1.0/formal/Specialize.v#L64) | проверено |
| `SURKVII.Specialize.encode_repeat` | [SURK-VII-v1.0/formal/Specialize.v:66](SURK-VII-v1.0/formal/Specialize.v#L66) | проверено |
| `SURKVII.Specialize.r_prepend` | [SURK-VII-v1.0/formal/Specialize.v:69](SURK-VII-v1.0/formal/Specialize.v#L69) | проверено |
| `SURKVII.Specialize.r_spec` | [SURK-VII-v1.0/formal/Specialize.v:71](SURK-VII-v1.0/formal/Specialize.v#L71) | проверено |
| `SURKVII.Streams.least_bit` | [SURK-VII-v1.0/formal/Streams.v:12](SURK-VII-v1.0/formal/Streams.v#L12) | проверено |
| `SURKVII.Streams.first_unique` | [SURK-VII-v1.0/formal/Streams.v:19](SURK-VII-v1.0/formal/Streams.v#L19) | проверено |
| `SURKVII.Streams.impulse_hit` | [SURK-VII-v1.0/formal/Streams.v:27](SURK-VII-v1.0/formal/Streams.v#L27) | проверено |
| `SURKVII.Streams.impulse_before` | [SURK-VII-v1.0/formal/Streams.v:29](SURK-VII-v1.0/formal/Streams.v#L29) | проверено |
| `SURKVII.Streams.impulse_pref` | [SURK-VII-v1.0/formal/Streams.v:32](SURK-VII-v1.0/formal/Streams.v#L32) | проверено |
| `SURKVII.Streams.first_impulse` | [SURK-VII-v1.0/formal/Streams.v:35](SURK-VII-v1.0/formal/Streams.v#L35) | проверено |
| `SURKVII.Streams.c01_first_gap` | [SURK-VII-v1.0/formal/Streams.v:44](SURK-VII-v1.0/formal/Streams.v#L44) | проверено |
| `SURKVII.Streams.any_one_spec` | [SURK-VII-v1.0/formal/Streams.v:67](SURK-VII-v1.0/formal/Streams.v#L67) | проверено |
| `SURKVII.Streams.tail_settles` | [SURK-VII-v1.0/formal/Streams.v:77](SURK-VII-v1.0/formal/Streams.v#L77) | проверено |
| `SURKVII.Streams.c02_not_local` | [SURK-VII-v1.0/formal/Streams.v:89](SURK-VII-v1.0/formal/Streams.v#L89) | проверено |
| `SURKVII.Streams.c02_classical` | [SURK-VII-v1.0/formal/Streams.v:97](SURK-VII-v1.0/formal/Streams.v#L97) | проверено |
| `SURKVII.Streams.c02_requires_lpo` | [SURK-VII-v1.0/formal/Streams.v:103](SURK-VII-v1.0/formal/Streams.v#L103) | проверено |
| `SURKVII.Streams.late_zero_stage` | [SURK-VII-v1.0/formal/Streams.v:111](SURK-VII-v1.0/formal/Streams.v#L111) | проверено |
| `SURKVII.Streams.append_order` | [SURK-VII-v1.0/formal/Streams.v:123](SURK-VII-v1.0/formal/Streams.v#L123) | проверено |
| `SURKVII.Streams.growing_union` | [SURK-VII-v1.0/formal/Streams.v:126](SURK-VII-v1.0/formal/Streams.v#L126) | проверено |
| `SURKVII.Streams.no_infinite_zero_prefix` | [SURK-VII-v1.0/formal/Streams.v:142](SURK-VII-v1.0/formal/Streams.v#L142) | проверено |
| `SURKVII.Streams.inf_saturated` | [SURK-VII-v1.0/formal/Streams.v:144](SURK-VII-v1.0/formal/Streams.v#L144) | проверено |
| `SURKVII.Streams.c03_inf` | [SURK-VII-v1.0/formal/Streams.v:149](SURK-VII-v1.0/formal/Streams.v#L149) | проверено |
| `SURKVII.Streams.c05_tails` | [SURK-VII-v1.0/formal/Streams.v:198](SURK-VII-v1.0/formal/Streams.v#L198) | проверено |
| `SURKVII.Streams.c06_moving` | [SURK-VII-v1.0/formal/Streams.v:217](SURK-VII-v1.0/formal/Streams.v#L217) | проверено |
| `SURKVII.Streams.positions_step` | [SURK-VII-v1.0/formal/Streams.v:234](SURK-VII-v1.0/formal/Streams.v#L234) | проверено |
| `SURKVII.Streams.positions_mono` | [SURK-VII-v1.0/formal/Streams.v:236](SURK-VII-v1.0/formal/Streams.v#L236) | проверено |
| `SURKVII.Streams.positions_strict` | [SURK-VII-v1.0/formal/Streams.v:238](SURK-VII-v1.0/formal/Streams.v#L238) | проверено |
| `SURKVII.Streams.positions_bound` | [SURK-VII-v1.0/formal/Streams.v:240](SURK-VII-v1.0/formal/Streams.v#L240) | проверено |
| `SURKVII.Streams.gap_at` | [SURK-VII-v1.0/formal/Streams.v:242](SURK-VII-v1.0/formal/Streams.v#L242) | проверено |
| `SURKVII.Streams.gap_infinite` | [SURK-VII-v1.0/formal/Streams.v:248](SURK-VII-v1.0/formal/Streams.v#L248) | проверено |
| `SURKVII.Streams.next_hit` | [SURK-VII-v1.0/formal/Streams.v:250](SURK-VII-v1.0/formal/Streams.v#L250) | проверено |
| `SURKVII.Streams.gap_realization` | [SURK-VII-v1.0/formal/Streams.v:261](SURK-VII-v1.0/formal/Streams.v#L261) | проверено |
| `SURKVII.Streams.gap_image` | [SURK-VII-v1.0/formal/Streams.v:290](SURK-VII-v1.0/formal/Streams.v#L290) | проверено |
| `SURKVII.Streams.prefix_positions` | [SURK-VII-v1.0/formal/Streams.v:298](SURK-VII-v1.0/formal/Streams.v#L298) | проверено |
| `SURKVII.Streams.gap_local` | [SURK-VII-v1.0/formal/Streams.v:331](SURK-VII-v1.0/formal/Streams.v#L331) | проверено |
| `SURKVII.Streams.local_family_stable` | [SURK-VII-v1.0/formal/Streams.v:338](SURK-VII-v1.0/formal/Streams.v#L338) | проверено |
| `SURKVII.Streams.cylinder_last` | [SURK-VII-v1.0/formal/Streams.v:356](SURK-VII-v1.0/formal/Streams.v#L356) | проверено |
| `SURKVII.Streams.extending_cylinder` | [SURK-VII-v1.0/formal/Streams.v:361](SURK-VII-v1.0/formal/Streams.v#L361) | проверено |
| `SURKVII.Streams.cylinder_in_closed_cover` | [SURK-VII-v1.0/formal/Streams.v:373](SURK-VII-v1.0/formal/Streams.v#L373) | проверено |
| `SURKVII.Streams.ones_append` | [SURK-VII-v1.0/formal/Streams.v:444](SURK-VII-v1.0/formal/Streams.v#L444) | проверено |
| `SURKVII.Streams.ones_next` | [SURK-VII-v1.0/formal/Streams.v:446](SURK-VII-v1.0/formal/Streams.v#L446) | проверено |
| `SURKVII.Streams.count_mono` | [SURK-VII-v1.0/formal/Streams.v:449](SURK-VII-v1.0/formal/Streams.v#L449) | проверено |
| `SURKVII.Streams.count_zeros` | [SURK-VII-v1.0/formal/Streams.v:451](SURK-VII-v1.0/formal/Streams.v#L451) | проверено |
| `SURKVII.Streams.count_at_position` | [SURK-VII-v1.0/formal/Streams.v:457](SURK-VII-v1.0/formal/Streams.v#L457) | проверено |
| `SURKVII.Streams.position_from_count` | [SURK-VII-v1.0/formal/Streams.v:473](SURK-VII-v1.0/formal/Streams.v#L473) | проверено |
| `SURKVII.Streams.extend_at_spec` | [SURK-VII-v1.0/formal/Streams.v:480](SURK-VII-v1.0/formal/Streams.v#L480) | проверено |
| `SURKVII.Streams.next_parity_escape` | [SURK-VII-v1.0/formal/Streams.v:500](SURK-VII-v1.0/formal/Streams.v#L500) | проверено |
| `SURKVII.Streams.c07_preserves_no_joint` | [SURK-VII-v1.0/formal/Streams.v:526](SURK-VII-v1.0/formal/Streams.v#L526) | проверено |
| `SURKVII.Streams.c07_not_sigma_compact` | [SURK-VII-v1.0/formal/Streams.v:540](SURK-VII-v1.0/formal/Streams.v#L540) | проверено |
| `SURKVII.Streams.c05_open_witness` | [SURK-VII-v1.0/formal/Streams.v:586](SURK-VII-v1.0/formal/Streams.v#L586) | проверено |
| `SURKVII.Substitution.t07_stage` | [SURK-VII-v1.0/formal/Substitution.v:11](SURK-VII-v1.0/formal/Substitution.v#L11) | проверено |
| `SURKVII.Substitution.read_old` | [SURK-VII-v1.0/formal/Substitution.v:21](SURK-VII-v1.0/formal/Substitution.v#L21) | проверено |
| `SURKVII.Substitution.read_new` | [SURK-VII-v1.0/formal/Substitution.v:23](SURK-VII-v1.0/formal/Substitution.v#L23) | проверено |
| `SURKVII.Substitution.eval_old` | [SURK-VII-v1.0/formal/Substitution.v:25](SURK-VII-v1.0/formal/Substitution.v#L25) | проверено |
| `SURKVII.Substitution.embed_stable` | [SURK-VII-v1.0/formal/Substitution.v:28](SURK-VII-v1.0/formal/Substitution.v#L28) | проверено |
| `SURKVII.Substitution.t07_joint_preserves` | [SURK-VII-v1.0/formal/Substitution.v:35](SURK-VII-v1.0/formal/Substitution.v#L35) | проверено |
| `SURKVII.Substitution.joint_implies_saturated` | [SURK-VII-v1.0/formal/Substitution.v:44](SURK-VII-v1.0/formal/Substitution.v#L44) | проверено |
| `SURKVIII.C28.head_dec` | [SURK-VIII-v1.0/formal/C28.v:48](SURK-VIII-v1.0/formal/C28.v#L48) | проверено |
| `SURKVIII.C28.contact_dec` | [SURK-VIII-v1.0/formal/C28.v:50](SURK-VIII-v1.0/formal/C28.v#L50) | проверено |
| `SURKVIII.C28.heads_app` | [SURK-VIII-v1.0/formal/C28.v:131](SURK-VIII-v1.0/formal/C28.v#L131) | проверено |
| `SURKVIII.C28.log_app` | [SURK-VIII-v1.0/formal/C28.v:133](SURK-VIII-v1.0/formal/C28.v#L133) | проверено |
| `SURKVIII.C28.heads_answer` | [SURK-VIII-v1.0/formal/C28.v:135](SURK-VIII-v1.0/formal/C28.v#L135) | проверено |
| `SURKVIII.C28.log_built` | [SURK-VIII-v1.0/formal/C28.v:137](SURK-VIII-v1.0/formal/C28.v#L137) | проверено |
| `SURKVIII.C28.newest_answer` | [SURK-VIII-v1.0/formal/C28.v:139](SURK-VIII-v1.0/formal/C28.v#L139) | проверено |
| `SURKVIII.C28.site_answer` | [SURK-VIII-v1.0/formal/C28.v:141](SURK-VIII-v1.0/formal/C28.v#L141) | проверено |
| `SURKVIII.C28.newest_built` | [SURK-VIII-v1.0/formal/C28.v:143](SURK-VIII-v1.0/formal/C28.v#L143) | проверено |
| `SURKVIII.C28.site_built` | [SURK-VIII-v1.0/formal/C28.v:145](SURK-VIII-v1.0/formal/C28.v#L145) | проверено |
| `SURKVIII.C28.accessible_cal` | [SURK-VIII-v1.0/formal/C28.v:147](SURK-VIII-v1.0/formal/C28.v#L147) | проверено |
| `SURKVIII.C28.newest_accessible` | [SURK-VIII-v1.0/formal/C28.v:149](SURK-VIII-v1.0/formal/C28.v#L149) | проверено |
| `SURKVIII.C28.accessible_app` | [SURK-VIII-v1.0/formal/C28.v:154](SURK-VIII-v1.0/formal/C28.v#L154) | проверено |
| `SURKVIII.C28.step_shape` | [SURK-VIII-v1.0/formal/C28.v:163](SURK-VIII-v1.0/formal/C28.v#L163) | проверено |
| `SURKVIII.C28.reach_depth` | [SURK-VIII-v1.0/formal/C28.v:172](SURK-VIII-v1.0/formal/C28.v#L172) | проверено |
| `SURKVIII.C28.head_depth` | [SURK-VIII-v1.0/formal/C28.v:186](SURK-VIII-v1.0/formal/C28.v#L186) | проверено |
| `SURKVIII.C28.newest_unique` | [SURK-VIII-v1.0/formal/C28.v:193](SURK-VIII-v1.0/formal/C28.v#L193) | проверено |
| `SURKVIII.C28.log_accessible` | [SURK-VIII-v1.0/formal/C28.v:208](SURK-VIII-v1.0/formal/C28.v#L208) | проверено |
| `SURKVIII.C28.reach_consistent` | [SURK-VIII-v1.0/formal/C28.v:217](SURK-VIII-v1.0/formal/C28.v#L217) | проверено |
| `SURKVIII.C28.transfer` | [SURK-VIII-v1.0/formal/C28.v:225](SURK-VIII-v1.0/formal/C28.v#L225) | проверено |
| `SURKVIII.C28.nested` | [SURK-VIII-v1.0/formal/C28.v:238](SURK-VIII-v1.0/formal/C28.v#L238) | проверено |
| `SURKVIII.C28.stop_last` | [SURK-VIII-v1.0/formal/C28.v:254](SURK-VIII-v1.0/formal/C28.v#L254) | проверено |
| `SURKVIII.C28.advance` | [SURK-VIII-v1.0/formal/C28.v:263](SURK-VIII-v1.0/formal/C28.v#L263) | проверено |
| `SURKVIII.C28.flip_at` | [SURK-VIII-v1.0/formal/C28.v:281](SURK-VIII-v1.0/formal/C28.v#L281) | проверено |
| `SURKVIII.C28.flip_off` | [SURK-VIII-v1.0/formal/C28.v:283](SURK-VIII-v1.0/formal/C28.v#L283) | проверено |
| `SURKVIII.C28.signal_flip` | [SURK-VIII-v1.0/formal/C28.v:285](SURK-VIII-v1.0/formal/C28.v#L285) | проверено |
| `SURKVIII.C28.known_logged` | [SURK-VIII-v1.0/formal/C28.v:299](SURK-VIII-v1.0/formal/C28.v#L299) | проверено |
| `SURKVIII.C28.C28_contract` | [SURK-VIII-v1.0/formal/C28.v:322](SURK-VIII-v1.0/formal/C28.v#L322) | проверено |
| `SURKVIII.C28.C28_fresh` | [SURK-VIII-v1.0/formal/C28.v:330](SURK-VIII-v1.0/formal/C28.v#L330) | проверено |
| `SURKVIII.C28.old_bit` | [SURK-VIII-v1.0/formal/C28.v:348](SURK-VIII-v1.0/formal/C28.v#L348) | проверено |
| `SURKVIII.C28.no_bit` | [SURK-VIII-v1.0/formal/C28.v:350](SURK-VIII-v1.0/formal/C28.v#L350) | проверено |
| `SURKVIII.C28.new_bit` | [SURK-VIII-v1.0/formal/C28.v:352](SURK-VIII-v1.0/formal/C28.v#L352) | проверено |
| `SURKVIII.C28.new_to_old` | [SURK-VIII-v1.0/formal/C28.v:357](SURK-VIII-v1.0/formal/C28.v#L357) | проверено |
| `SURKVIII.C28.new_to_old_all` | [SURK-VIII-v1.0/formal/C28.v:363](SURK-VIII-v1.0/formal/C28.v#L363) | проверено |
| `SURKVIII.C28.keep_eval` | [SURK-VIII-v1.0/formal/C28.v:366](SURK-VIII-v1.0/formal/C28.v#L366) | проверено |
| `SURKVIII.C28.spot_at` | [SURK-VIII-v1.0/formal/C28.v:372](SURK-VIII-v1.0/formal/C28.v#L372) | проверено |
| `SURKVIII.C28.spot_old` | [SURK-VIII-v1.0/formal/C28.v:374](SURK-VIII-v1.0/formal/C28.v#L374) | проверено |
| `SURKVIII.C28.q_not_old` | [SURK-VIII-v1.0/formal/C28.v:381](SURK-VIII-v1.0/formal/C28.v#L381) | проверено |
| `SURKVIII.C28.q_new` | [SURK-VIII-v1.0/formal/C28.v:386](SURK-VIII-v1.0/formal/C28.v#L386) | проверено |
| `SURKVIII.C28.finite_stable` | [SURK-VIII-v1.0/formal/C28.v:388](SURK-VIII-v1.0/formal/C28.v#L388) | проверено |
| `SURKVIII.C28.local_det` | [SURK-VIII-v1.0/formal/C28.v:390](SURK-VIII-v1.0/formal/C28.v#L390) | проверено |
| `SURKVIII.C28.growth_all` | [SURK-VIII-v1.0/formal/C28.v:392](SURK-VIII-v1.0/formal/C28.v#L392) | проверено |
| `SURKVIII.C28.C28_growth` | [SURK-VIII-v1.0/formal/C28.v:417](SURK-VIII-v1.0/formal/C28.v#L417) | проверено |
| `SURKVIII.C28.C28_profiles` | [SURK-VIII-v1.0/formal/C28.v:428](SURK-VIII-v1.0/formal/C28.v#L428) | проверено |
| `SURKVIII.C28.C28_posterior` | [SURK-VIII-v1.0/formal/C28.v:446](SURK-VIII-v1.0/formal/C28.v#L446) | проверено |
| `SURKVIII.C28.checker_spec` | [SURK-VIII-v1.0/formal/C28.v:451](SURK-VIII-v1.0/formal/C28.v#L451) | проверено |
| `SURKVIII.C28.signal_true` | [SURK-VIII-v1.0/formal/C28.v:460](SURK-VIII-v1.0/formal/C28.v#L460) | проверено |
| `SURKVIII.C28.checked_wired` | [SURK-VIII-v1.0/formal/C28.v:463](SURK-VIII-v1.0/formal/C28.v#L463) | проверено |
| `SURKVIII.C28.checker_sound` | [SURK-VIII-v1.0/formal/C28.v:479](SURK-VIII-v1.0/formal/C28.v#L479) | проверено |
| `SURKVIII.C28.C28_signature` | [SURK-VIII-v1.0/formal/C28.v:486](SURK-VIII-v1.0/formal/C28.v#L486) | проверено |
| `SURKVIII.C28.C28_knowledge` | [SURK-VIII-v1.0/formal/C28.v:499](SURK-VIII-v1.0/formal/C28.v#L499) | проверено |
| `SURKVIII.C28.guaranteed_access` | [SURK-VIII-v1.0/formal/C28.v:516](SURK-VIII-v1.0/formal/C28.v#L516) | проверено |
| `SURKVIII.C28.trail_facts` | [SURK-VIII-v1.0/formal/C28.v:534](SURK-VIII-v1.0/formal/C28.v#L534) | проверено |
| `SURKVIII.C28.find_none` | [SURK-VIII-v1.0/formal/C28.v:549](SURK-VIII-v1.0/formal/C28.v#L549) | проверено |
| `SURKVIII.C28.find_last` | [SURK-VIII-v1.0/formal/C28.v:556](SURK-VIII-v1.0/formal/C28.v#L556) | проверено |
| `SURKVIII.C28.trail_turn` | [SURK-VIII-v1.0/formal/C28.v:562](SURK-VIII-v1.0/formal/C28.v#L562) | проверено |
| `SURKVIII.C28.trail_reach` | [SURK-VIII-v1.0/formal/C28.v:588](SURK-VIII-v1.0/formal/C28.v#L588) | проверено |
| `SURKVIII.C28.trail_stop` | [SURK-VIII-v1.0/formal/C28.v:595](SURK-VIII-v1.0/formal/C28.v#L595) | проверено |
| `SURKVIII.C28.trail_done` | [SURK-VIII-v1.0/formal/C28.v:599](SURK-VIII-v1.0/formal/C28.v#L599) | проверено |
| `SURKVIII.C28.C28_access` | [SURK-VIII-v1.0/formal/C28.v:606](SURK-VIII-v1.0/formal/C28.v#L606) | проверено |
| `SURKVIII.C28.C28_reads` | [SURK-VIII-v1.0/formal/C28.v:620](SURK-VIII-v1.0/formal/C28.v#L620) | проверено |
| `SURKVIII.C28.C28_cycle` | [SURK-VIII-v1.0/formal/C28.v:646](SURK-VIII-v1.0/formal/C28.v#L646) | проверено |
| `SURKVIII.C28.C28_cut` | [SURK-VIII-v1.0/formal/C28.v:676](SURK-VIII-v1.0/formal/C28.v#L676) | проверено |
| `SURKVIII.C28Checks.reference_policy_all_wirings` | [SURK-VIII-v1.0/formal/C28Checks.v:22](SURK-VIII-v1.0/formal/C28Checks.v#L22) | проверено |
| `SURKVIII.C28Checks.too_deep_horizon_fails` | [SURK-VIII-v1.0/formal/C28Checks.v:24](SURK-VIII-v1.0/formal/C28Checks.v#L24) | проверено |
| `SURKVIII.C28Checks.one_mount_after_cut` | [SURK-VIII-v1.0/formal/C28Checks.v:25](SURK-VIII-v1.0/formal/C28Checks.v#L25) | проверено |
| `SURKVIII.C28Checks.two_mounts_after_cut_fail` | [SURK-VIII-v1.0/formal/C28Checks.v:26](SURK-VIII-v1.0/formal/C28Checks.v#L26) | проверено |
| `SURKVIII.C28Checks.two_mounts_without_gate_fail` | [SURK-VIII-v1.0/formal/C28Checks.v:27](SURK-VIII-v1.0/formal/C28Checks.v#L27) | проверено |
| `SURKVIII.C28Checks.unread_mount_refused` | [SURK-VIII-v1.0/formal/C28Checks.v:29](SURK-VIII-v1.0/formal/C28Checks.v#L29) | проверено |
| `SURKVIII.C28Checks.first_mount_guaranteed` | [SURK-VIII-v1.0/formal/C28Checks.v:31](SURK-VIII-v1.0/formal/C28Checks.v#L31) | проверено |
| `SURKVIII.C28Checks.nothing_known_before_reading` | [SURK-VIII-v1.0/formal/C28Checks.v:43](SURK-VIII-v1.0/formal/C28Checks.v#L43) | проверено |
| `SURKVIII.C28Checks.answer_gives_one_code` | [SURK-VIII-v1.0/formal/C28Checks.v:46](SURK-VIII-v1.0/formal/C28Checks.v#L46) | проверено |
| `SURKVIII.C28Checks.wrong_socket_breaks_contract` | [SURK-VIII-v1.0/formal/C28Checks.v:49](SURK-VIII-v1.0/formal/C28Checks.v#L49) | проверено |
| `SURKVIII.Z1.swap_inj` | [SURK-VIII-v1.0/formal/Z1.v:66](SURK-VIII-v1.0/formal/Z1.v#L66) | проверено |
| `SURKVIII.Z1.ext_inj` | [SURK-VIII-v1.0/formal/Z1.v:75](SURK-VIII-v1.0/formal/Z1.v#L75) | проверено |
| `SURKVIII.Z1.ext_spec` | [SURK-VIII-v1.0/formal/Z1.v:80](SURK-VIII-v1.0/formal/Z1.v#L80) | проверено |
| `SURKVIII.Z1.place_eq` | [SURK-VIII-v1.0/formal/Z1.v:96](SURK-VIII-v1.0/formal/Z1.v#L96) | проверено |
| `SURKVIII.Z1.cipher_exists` | [SURK-VIII-v1.0/formal/Z1.v:102](SURK-VIII-v1.0/formal/Z1.v#L102) | проверено |
| `SURKVIII.Z1.plain_cipher` | [SURK-VIII-v1.0/formal/Z1.v:121](SURK-VIII-v1.0/formal/Z1.v#L121) | проверено |
| `SURKVIII.Z1.Z1_cipher` | [SURK-VIII-v1.0/formal/Z1.v:124](SURK-VIII-v1.0/formal/Z1.v#L124) | проверено |
| `SURKVIII.Z1.run_det` | [SURK-VIII-v1.0/formal/Z1.v:142](SURK-VIII-v1.0/formal/Z1.v#L142) | проверено |
| `SURKVIII.Z1.run_same` | [SURK-VIII-v1.0/formal/Z1.v:148](SURK-VIII-v1.0/formal/Z1.v#L148) | проверено |
| `SURKVIII.Z1.finds_det` | [SURK-VIII-v1.0/formal/Z1.v:156](SURK-VIII-v1.0/formal/Z1.v#L156) | проверено |
| `SURKVIII.Z1.pair_or_same` | [SURK-VIII-v1.0/formal/Z1.v:166](SURK-VIII-v1.0/formal/Z1.v#L166) | проверено |
| `SURKVIII.Z1.splits_not_same` | [SURK-VIII-v1.0/formal/Z1.v:186](SURK-VIII-v1.0/formal/Z1.v#L186) | проверено |
| `SURKVIII.Z1.sweep_run` | [SURK-VIII-v1.0/formal/Z1.v:192](SURK-VIII-v1.0/formal/Z1.v#L192) | проверено |
| `SURKVIII.Z1.explains_dec` | [SURK-VIII-v1.0/formal/Z1.v:210](SURK-VIII-v1.0/formal/Z1.v#L210) | проверено |
| `SURKVIII.Z1.explains_place` | [SURK-VIII-v1.0/formal/Z1.v:217](SURK-VIII-v1.0/formal/Z1.v#L217) | проверено |
| `SURKVIII.Z1.Z1_criterion` | [SURK-VIII-v1.0/formal/Z1.v:232](SURK-VIII-v1.0/formal/Z1.v#L232) | проверено |
| `SURKVIII.Z1.Z1_definition` | [SURK-VIII-v1.0/formal/Z1.v:271](SURK-VIII-v1.0/formal/Z1.v#L271) | проверено |
| `SURKVIII.Z1.Z1_switch` | [SURK-VIII-v1.0/formal/Z1.v:294](SURK-VIII-v1.0/formal/Z1.v#L294) | проверено |
| `SURKVIII.Z1.Z1_unknown` | [SURK-VIII-v1.0/formal/Z1.v:302](SURK-VIII-v1.0/formal/Z1.v#L302) | проверено |
| `SURKVIII.Z1.Z1_C28` | [SURK-VIII-v1.0/formal/Z1.v:352](SURK-VIII-v1.0/formal/Z1.v#L352) | проверено |
| `SURKVIII.Z1.length_path` | [SURK-VIII-v1.0/formal/Z1.v:494](SURK-VIII-v1.0/formal/Z1.v#L494) | проверено |
| `SURKVIII.Z1.path_ext` | [SURK-VIII-v1.0/formal/Z1.v:496](SURK-VIII-v1.0/formal/Z1.v#L496) | проверено |
| `SURKVIII.Z1.right_path` | [SURK-VIII-v1.0/formal/Z1.v:503](SURK-VIII-v1.0/formal/Z1.v#L503) | проверено |
| `SURKVIII.Z1.right_app` | [SURK-VIII-v1.0/formal/Z1.v:505](SURK-VIII-v1.0/formal/Z1.v#L505) | проверено |
| `SURKVIII.Z1.out_right` | [SURK-VIII-v1.0/formal/Z1.v:511](SURK-VIII-v1.0/formal/Z1.v#L511) | проверено |
| `SURKVIII.Z1.out_dead` | [SURK-VIII-v1.0/formal/Z1.v:513](SURK-VIII-v1.0/formal/Z1.v#L513) | проверено |
| `SURKVIII.Z1.right_dec` | [SURK-VIII-v1.0/formal/Z1.v:515](SURK-VIII-v1.0/formal/Z1.v#L515) | проверено |
| `SURKVIII.Z1.longer` | [SURK-VIII-v1.0/formal/Z1.v:517](SURK-VIII-v1.0/formal/Z1.v#L517) | проверено |
| `SURKVIII.Z1.shown_app` | [SURK-VIII-v1.0/formal/Z1.v:520](SURK-VIII-v1.0/formal/Z1.v#L520) | проверено |
| `SURKVIII.Z1.shown_ext` | [SURK-VIII-v1.0/formal/Z1.v:527](SURK-VIII-v1.0/formal/Z1.v#L527) | проверено |
| `SURKVIII.Z1.Z1_device` | [SURK-VIII-v1.0/formal/Z1.v:536](SURK-VIII-v1.0/formal/Z1.v#L536) | проверено |
| `SURKVIII.Z1.rewire_at` | [SURK-VIII-v1.0/formal/Z1.v:551](SURK-VIII-v1.0/formal/Z1.v#L551) | проверено |
| `SURKVIII.Z1.rewire_off` | [SURK-VIII-v1.0/formal/Z1.v:553](SURK-VIII-v1.0/formal/Z1.v#L553) | проверено |
| `SURKVIII.Z1.out_agree` | [SURK-VIII-v1.0/formal/Z1.v:555](SURK-VIII-v1.0/formal/Z1.v#L555) | проверено |
| `SURKVIII.Z1.out_rewire` | [SURK-VIII-v1.0/formal/Z1.v:561](SURK-VIII-v1.0/formal/Z1.v#L561) | проверено |
| `SURKVIII.Z1.right_rewire` | [SURK-VIII-v1.0/formal/Z1.v:568](SURK-VIII-v1.0/formal/Z1.v#L568) | проверено |
| `SURKVIII.Z1.only_at` | [SURK-VIII-v1.0/formal/Z1.v:574](SURK-VIII-v1.0/formal/Z1.v#L574) | проверено |
| `SURKVIII.Z1.only_off` | [SURK-VIII-v1.0/formal/Z1.v:576](SURK-VIII-v1.0/formal/Z1.v#L576) | проверено |
| `SURKVIII.Z1.outs_only` | [SURK-VIII-v1.0/formal/Z1.v:579](SURK-VIII-v1.0/formal/Z1.v#L579) | проверено |
| `SURKVIII.Z1.grew_wire` | [SURK-VIII-v1.0/formal/Z1.v:585](SURK-VIII-v1.0/formal/Z1.v#L585) | проверено |
| `SURKVIII.Z1.Z1_wire` | [SURK-VIII-v1.0/formal/Z1.v:593](SURK-VIII-v1.0/formal/Z1.v#L593) | проверено |
| `SURKVIII.Z1.sites_app` | [SURK-VIII-v1.0/formal/Z1.v:617](SURK-VIII-v1.0/formal/Z1.v#L617) | проверено |
| `SURKVIII.Z1.sites_shown` | [SURK-VIII-v1.0/formal/Z1.v:619](SURK-VIII-v1.0/formal/Z1.v#L619) | проверено |
| `SURKVIII.Z1.sites_built` | [SURK-VIII-v1.0/formal/Z1.v:621](SURK-VIII-v1.0/formal/Z1.v#L621) | проверено |
| `SURKVIII.Z1.site_shown` | [SURK-VIII-v1.0/formal/Z1.v:623](SURK-VIII-v1.0/formal/Z1.v#L623) | проверено |
| `SURKVIII.Z1.site_built` | [SURK-VIII-v1.0/formal/Z1.v:625](SURK-VIII-v1.0/formal/Z1.v#L625) | проверено |
| `SURKVIII.Z1.fits_nil` | [SURK-VIII-v1.0/formal/Z1.v:627](SURK-VIII-v1.0/formal/Z1.v#L627) | проверено |
| `SURKVIII.Z1.fits_prefix` | [SURK-VIII-v1.0/formal/Z1.v:629](SURK-VIII-v1.0/formal/Z1.v#L629) | проверено |
| `SURKVIII.Z1.fits_built` | [SURK-VIII-v1.0/formal/Z1.v:631](SURK-VIII-v1.0/formal/Z1.v#L631) | проверено |
| `SURKVIII.Z1.fits_shown` | [SURK-VIII-v1.0/formal/Z1.v:637](SURK-VIII-v1.0/formal/Z1.v#L637) | проверено |
| `SURKVIII.Z1.step_shape` | [SURK-VIII-v1.0/formal/Z1.v:646](SURK-VIII-v1.0/formal/Z1.v#L646) | проверено |
| `SURKVIII.Z1.reach_fits` | [SURK-VIII-v1.0/formal/Z1.v:650](SURK-VIII-v1.0/formal/Z1.v#L650) | проверено |
| `SURKVIII.Z1.Z1_posterior` | [SURK-VIII-v1.0/formal/Z1.v:657](SURK-VIII-v1.0/formal/Z1.v#L657) | проверено |
| `SURKVIII.Z1.through` | [SURK-VIII-v1.0/formal/Z1.v:669](SURK-VIII-v1.0/formal/Z1.v#L669) | проверено |
| `SURKVIII.Z1.extends` | [SURK-VIII-v1.0/formal/Z1.v:677](SURK-VIII-v1.0/formal/Z1.v#L677) | проверено |
| `SURKVIII.Z1.open_next` | [SURK-VIII-v1.0/formal/Z1.v:685](SURK-VIII-v1.0/formal/Z1.v#L685) | проверено |
| `SURKVIII.Z1.mount_known` | [SURK-VIII-v1.0/formal/Z1.v:690](SURK-VIII-v1.0/formal/Z1.v#L690) | проверено |
| `SURKVIII.Z1.Z1_knowledge` | [SURK-VIII-v1.0/formal/Z1.v:703](SURK-VIII-v1.0/formal/Z1.v#L703) | проверено |
| `SURKVIII.Z1.sites_ask` | [SURK-VIII-v1.0/formal/Z1.v:737](SURK-VIII-v1.0/formal/Z1.v#L737) | проверено |
| `SURKVIII.Z1.site_ask` | [SURK-VIII-v1.0/formal/Z1.v:739](SURK-VIII-v1.0/formal/Z1.v#L739) | проверено |
| `SURKVIII.Z1.sites_hist` | [SURK-VIII-v1.0/formal/Z1.v:741](SURK-VIII-v1.0/formal/Z1.v#L741) | проверено |
| `SURKVIII.Z1.site_hist` | [SURK-VIII-v1.0/formal/Z1.v:746](SURK-VIII-v1.0/formal/Z1.v#L746) | проверено |
| `SURKVIII.Z1.sites_split` | [SURK-VIII-v1.0/formal/Z1.v:748](SURK-VIII-v1.0/formal/Z1.v#L748) | проверено |
| `SURKVIII.Z1.hist_last` | [SURK-VIII-v1.0/formal/Z1.v:756](SURK-VIII-v1.0/formal/Z1.v#L756) | проверено |
| `SURKVIII.Z1.probe_tells` | [SURK-VIII-v1.0/formal/Z1.v:760](SURK-VIII-v1.0/formal/Z1.v#L760) | проверено |
| `SURKVIII.Z1.target_ok` | [SURK-VIII-v1.0/formal/Z1.v:786](SURK-VIII-v1.0/formal/Z1.v#L786) | проверено |
| `SURKVIII.Z1.hist_path` | [SURK-VIII-v1.0/formal/Z1.v:792](SURK-VIII-v1.0/formal/Z1.v#L792) | проверено |
| `SURKVIII.Z1.asked_known` | [SURK-VIII-v1.0/formal/Z1.v:813](SURK-VIII-v1.0/formal/Z1.v#L813) | проверено |
| `SURKVIII.Z1.fits_rewire` | [SURK-VIII-v1.0/formal/Z1.v:822](SURK-VIII-v1.0/formal/Z1.v#L822) | проверено |
| `SURKVIII.Z1.hist_unknown` | [SURK-VIII-v1.0/formal/Z1.v:840](SURK-VIII-v1.0/formal/Z1.v#L840) | проверено |
| `SURKVIII.Z1.length_sites_hist` | [SURK-VIII-v1.0/formal/Z1.v:848](SURK-VIII-v1.0/formal/Z1.v#L848) | проверено |
| `SURKVIII.Z1.open_path` | [SURK-VIII-v1.0/formal/Z1.v:850](SURK-VIII-v1.0/formal/Z1.v#L850) | проверено |
| `SURKVIII.Z1.prober_turn` | [SURK-VIII-v1.0/formal/Z1.v:857](SURK-VIII-v1.0/formal/Z1.v#L857) | проверено |
| `SURKVIII.Z1.turn_reach` | [SURK-VIII-v1.0/formal/Z1.v:897](SURK-VIII-v1.0/formal/Z1.v#L897) | проверено |
| `SURKVIII.Z1.prober_reach` | [SURK-VIII-v1.0/formal/Z1.v:904](SURK-VIII-v1.0/formal/Z1.v#L904) | проверено |
| `SURKVIII.Z1.probes_app` | [SURK-VIII-v1.0/formal/Z1.v:913](SURK-VIII-v1.0/formal/Z1.v#L913) | проверено |
| `SURKVIII.Z1.probes_hist` | [SURK-VIII-v1.0/formal/Z1.v:915](SURK-VIII-v1.0/formal/Z1.v#L915) | проверено |
| `SURKVIII.Z1.prober_done` | [SURK-VIII-v1.0/formal/Z1.v:920](SURK-VIII-v1.0/formal/Z1.v#L920) | проверено |
| `SURKVIII.Z1.Z1_cycle` | [SURK-VIII-v1.0/formal/Z1.v:931](SURK-VIII-v1.0/formal/Z1.v#L931) | проверено |
| `SURKVIII.Z1.levels_last` | [SURK-VIII-v1.0/formal/Z1.v:949](SURK-VIII-v1.0/formal/Z1.v#L949) | проверено |
| `SURKVIII.Z1.site_last` | [SURK-VIII-v1.0/formal/Z1.v:956](SURK-VIII-v1.0/formal/Z1.v#L956) | проверено |
| `SURKVIII.Z1.reach_levels` | [SURK-VIII-v1.0/formal/Z1.v:958](SURK-VIII-v1.0/formal/Z1.v#L958) | проверено |
| `SURKVIII.Z1.site_level` | [SURK-VIII-v1.0/formal/Z1.v:976](SURK-VIII-v1.0/formal/Z1.v#L976) | проверено |
| `SURKVIII.Z1.in_sites` | [SURK-VIII-v1.0/formal/Z1.v:987](SURK-VIII-v1.0/formal/Z1.v#L987) | проверено |
| `SURKVIII.Z1.blocked` | [SURK-VIII-v1.0/formal/Z1.v:996](SURK-VIII-v1.0/formal/Z1.v#L996) | проверено |
| `SURKVIII.Z1.toward_path` | [SURK-VIII-v1.0/formal/Z1.v:1032](SURK-VIII-v1.0/formal/Z1.v#L1032) | проверено |
| `SURKVIII.Z1.still_allowed` | [SURK-VIII-v1.0/formal/Z1.v:1043](SURK-VIII-v1.0/formal/Z1.v#L1043) | проверено |
| `SURKVIII.Z1.guaranteed_covers` | [SURK-VIII-v1.0/formal/Z1.v:1045](SURK-VIII-v1.0/formal/Z1.v#L1045) | проверено |
| `SURKVIII.Z1.Z1_access` | [SURK-VIII-v1.0/formal/Z1.v:1063](SURK-VIII-v1.0/formal/Z1.v#L1063) | проверено |
| `SURKVIII.Z1.sites_mounted` | [SURK-VIII-v1.0/formal/Z1.v:1082](SURK-VIII-v1.0/formal/Z1.v#L1082) | проверено |
| `SURKVIII.Z1.mounted_S` | [SURK-VIII-v1.0/formal/Z1.v:1087](SURK-VIII-v1.0/formal/Z1.v#L1087) | проверено |
| `SURKVIII.Z1.lucky_reach` | [SURK-VIII-v1.0/formal/Z1.v:1089](SURK-VIII-v1.0/formal/Z1.v#L1089) | проверено |
| `SURKVIII.Z1.Z1_controls` | [SURK-VIII-v1.0/formal/Z1.v:1102](SURK-VIII-v1.0/formal/Z1.v#L1102) | проверено |
| `SURKVIII.Z1Checks.wire_accepted` | [SURK-VIII-v1.0/formal/Z1Checks.v:27](SURK-VIII-v1.0/formal/Z1Checks.v#L27) | проверено |
| `SURKVIII.Z1Checks.c28_port_rejected` | [SURK-VIII-v1.0/formal/Z1Checks.v:31](SURK-VIII-v1.0/formal/Z1Checks.v#L31) | проверено |
| `SURKVIII.Z1Checks.polarity_rejected` | [SURK-VIII-v1.0/formal/Z1Checks.v:33](SURK-VIII-v1.0/formal/Z1Checks.v#L33) | проверено |
| `SURKVIII.Z1Checks.fixed_place_rejected` | [SURK-VIII-v1.0/formal/Z1Checks.v:35](SURK-VIII-v1.0/formal/Z1Checks.v#L35) | проверено |
| `SURKVIII.Z1Checks.kernel_alone_rejected` | [SURK-VIII-v1.0/formal/Z1Checks.v:38](SURK-VIII-v1.0/formal/Z1Checks.v#L38) | проверено |
| `SURKVIII.Z1Checks.one_sided_growth_rejected` | [SURK-VIII-v1.0/formal/Z1Checks.v:41](SURK-VIII-v1.0/formal/Z1Checks.v#L41) | проверено |
| `SURKVIII.Z1Checks.visible_switch_rejected` | [SURK-VIII-v1.0/formal/Z1Checks.v:44](SURK-VIII-v1.0/formal/Z1Checks.v#L44) | проверено |
| `SURKVIII.Z1Checks.hidden_switch_accepted` | [SURK-VIII-v1.0/formal/Z1Checks.v:47](SURK-VIII-v1.0/formal/Z1Checks.v#L47) | проверено |
| `SURKVIII.Z1Checks.unknown_input_open_port` | [SURK-VIII-v1.0/formal/Z1Checks.v:53](SURK-VIII-v1.0/formal/Z1Checks.v#L53) | проверено |
| `SURKVIII.Z1Checks.unknown_input_wire_fails` | [SURK-VIII-v1.0/formal/Z1Checks.v:55](SURK-VIII-v1.0/formal/Z1Checks.v#L55) | проверено |
| `SURKVIII.Z1Checks.two_readings_find_the_wire` | [SURK-VIII-v1.0/formal/Z1Checks.v:62](SURK-VIII-v1.0/formal/Z1Checks.v#L62) | проверено |
| `SURKVIII.Z1Checks.xorb_inj` | [SURK-VIII-v1.0/formal/Z1Checks.v:87](SURK-VIII-v1.0/formal/Z1Checks.v#L87) | проверено |
| `SURKVIII.Z1Checks.worlds_are_allowed` | [SURK-VIII-v1.0/formal/Z1Checks.v:89](SURK-VIII-v1.0/formal/Z1Checks.v#L89) | проверено |
| `SURKVIII.Z1Checks.reference_policy_all_worlds` | [SURK-VIII-v1.0/formal/Z1Checks.v:110](SURK-VIII-v1.0/formal/Z1Checks.v#L110) | проверено |
| `SURKVIII.Z1Checks.covers_counts` | [SURK-VIII-v1.0/formal/Z1Checks.v:120](SURK-VIII-v1.0/formal/Z1Checks.v#L120) | проверено |
| `SURKVIII.Z1Checks.policy_works_exactly_on_covers` | [SURK-VIII-v1.0/formal/Z1Checks.v:125](SURK-VIII-v1.0/formal/Z1Checks.v#L125) | проверено |
| `SURKVIII.Z1Checks.interventions_break_the_policy` | [SURK-VIII-v1.0/formal/Z1Checks.v:130](SURK-VIII-v1.0/formal/Z1Checks.v#L130) | проверено |
| `SURKVIII.Z1Checks.first_mount_guaranteed` | [SURK-VIII-v1.0/formal/Z1Checks.v:135](SURK-VIII-v1.0/formal/Z1Checks.v#L135) | проверено |
| `SURKVIII.Z1Checks.wrong_mount_possible_and_dead` | [SURK-VIII-v1.0/formal/Z1Checks.v:141](SURK-VIII-v1.0/formal/Z1Checks.v#L141) | проверено |
| `SURKVIII.Z1Checks.sites_open_in_order` | [SURK-VIII-v1.0/formal/Z1Checks.v:145](SURK-VIII-v1.0/formal/Z1Checks.v#L145) | проверено |
| `SURKVIII.Z1Checks.nothing_known_before_probe` | [SURK-VIII-v1.0/formal/Z1Checks.v:148](SURK-VIII-v1.0/formal/Z1Checks.v#L148) | проверено |
| `SURKVIII.Z1Checks.two_readings_give_the_code` | [SURK-VIII-v1.0/formal/Z1Checks.v:156](SURK-VIII-v1.0/formal/Z1Checks.v#L156) | проверено |
| `SURKVIII.Z1Checks.covers_can_hold_and_fail` | [SURK-VIII-v1.0/formal/Z1Checks.v:164](SURK-VIII-v1.0/formal/Z1Checks.v#L164) | проверено |

<!-- END GENERATED VERIFICATION -->
