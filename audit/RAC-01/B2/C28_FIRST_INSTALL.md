# C28. Условия первой установки и область Sound

**Вывод.** Для физического C28 при горизонте ≥1 достаточно одного подлинного чтения корня и кода Direct с прочитанным битом. В исходном линейном адаптере никакая последовательность запросов не открывает первую установку. Нарушение универсального Sound имеет другой свидетель — состояние с поддельным журналом. S04 допускает первый шаг вручную, но меняет длину следующей подписи. S05 доказывает принятие прямого ответа в отдельном ядре. Соответствие двух запусков остаётся открытым.

## Авторское условие и исходные типы

На заморозке `590bb0a94ff5c229951c226dfa107bc867215564` см. `SURK-VIII-v1.0/REFLEXIVE_TRANSITION.md`, C28, «Единое правило сборки», «Необходимость и достаточность обратной связи». Головка должна передавать независимый вход x_v для **всех** x. Это требует p=θ_v. В начале доверен корневой контакт, требуется проверка подписи и соответствия соединения коду, свободное место, материал и цена. После первого правильного монтажа адрес равен [p]. В CutAfterFirst первый результат сохраняется, следующие сырые сигналы вне корня постоянны. При k=0 целевая трасса пуста. В `PD_FINAL_CONTRACTS.md` строка C28 фиксирует одну целевую строку на установку и плату за материал, запись, проверку и исполнение.

Далее источник — `55f35ea08fb13a5366129b5e6b45458299ddfe8a`, каталог `SURK-VIII-v1.0/drafts`. Имена без префикса ниже относятся к указанному файлу.

| Определение | Область и вычисление |
|---|---|
| C28Operational: Node, Theta, Eval, Frame | Node=list bool, Theta и Eval имеют тип Node→bool и отвечают за разные величины θ и x. Frame=(current, heads, auth:list(Node×bool), log:list(Cmd×option bool), reads:nat). initial=frame [] [] [] [] 0. |
| Cmd, step, accepts | Read w разрешён при w∈current::heads. Он дописывает сырой ответ в log, увеличивает reads и дописывает (w,b) в auth лишь для trustedb. В Live b=θ(w), в CutAfterFirst доверен только корень. Install p c требует одновременно accepts=true и p=θ(current). Direct сверяет lookup current auth с p. DependentRoot возможен лишь в Dependent при current=[false], корневом ответе false и p=false. |
| Первый физический шаг | Для любого θ положим b=θ([]). После Read [] имеем current=[], heads=[], auth=[([],b)], reads=1. Install b Direct записывает heads=[[]], current=[b], сохраняет auth и reads. При k=1 finite_policy останавливается. Немедленный Install из initial отвергнут отсутствием записи. |
| F2 и кодирование | row=list bool, valid n v означает length v=n. dot сворачивает XOR попарных AND по combine. sub n X Y означает включение span X в span Y. Вложенный words 0=[] и индуктивно words k=[]; nC=0, enc θ=[], pos [] w=0, coordC w=[true]. Условие valid_rows nC (LAA initial) ложно. Словарь F2.words — отдельное определение. |
| LinearAccess: Frame, initial, query_step | Внешний кадр (st,known,completed,public_commands,spent) стартует с st=C28.initial и пустыми списками, spent=0. Read a разрешён при span n (A st) a. Добавляет (a,dot a v) в known, команду и цену α, сохраняет st и completed. Следовательно, произвольный префикс чтений оставляет **вложенный auth** пустым. |
| signature, install_step | y=map XOR (combine (offset s) (map (λa.dot a v) (rows s))). Mount y c требует Accept s q y c и y=signature s v при q=known. Обновляет st через phi, добавляет snapshot (s,y,q), команду и install_cost. |
| C28LinearInstance | LArows f=map (λp.coordC(fst p)) (auth f), LAoffset — столько же false. LAA f=map coordC (current::heads). LAAccept f q y c ⇔ ∃p, y=[p] ∧ accepts Independent f p Direct=true. Оба аргумента q и c игнорируются. LAmk всегда Direct. LAphi меняет физический кадр лишь для [b], дописывает Install, сохраняет auth и reads. LAinstall=0. |
| Sound и CompleteLinear | Sound ≡ ∀s q y c v, valid n v → authentic q → consistent v q → Accept s q y c → y=signature s v. Здесь authentic q=valid_rows n (map fst q), consistent v q=∀a b, (a,b)∈q → dot a v=b. CompleteLinear ≡ ∀s q v, те же три гипотезы → sub n (rows s) (map fst q) → Accept s q (signature s v) (make_cert s q (signature s v)). Оба типа квантифицируют произвольное s. |

## Три независимые проверки исходной формулировки

1. **Достижимость.** Перед первым Mount вложенное st=initial. Подпись равна [], а принятие требует [p] и успешный lookup, невозможный при auth=[]. Это противоречие не зависит от нулевой размерности. S05 формализует локальную несовместимость guards и индукцию по собственной проекции query_stays. Для исходного LA.run аргумент ручной по query_step/run_next. Слева C28_LA_independent при k=1 имеется остановленная трасса выше, справа нет кадра с одной установкой. При k=0 политика немедленной остановки подходит с обеих сторон.
2. **Sound.** Для любого k берём s=frame [] [] [([],true)] [] 0, q=[], v=[], y=[true], c=Direct. Мир валиден, поскольку nC=0. Пустой q имеет допустимые строки и согласован с v. Direct находит true, а единственная строка подписи даёт dot [true] []=false при нулевом смещении. Заключение [true]=[false] ложно. Состояние не обязано быть достижимым. При пустом auth исходный Accept, напротив, ложен. Физическая run_auth требует реального запуска и valid_theta, а LA.run_authentic говорит об ответах known. Ни одна из этих гипотез не удостоверяет произвольный внутренний журнал в Sound.
3. **Полнота.** При s=initial, q=[], v=[] выполнены valid, authentic, consistent и sub 0 [] [] по рефлексивности. Требуемый Accept для y=[] невозможен даже при произвольном c. Это опровергает подстановку в общий CompleteLinear. На снимке отсутствует завершённая теорема полноты данного адаптера.

## S04. Что менялось между снимками

| Коммит | Изменение и его граница |
|---|---|
| c654873 | words_eq 0=[[]], следующий уровень дописывает бит к каждому слову предыдущего уровня. words_le накапливает разные уровни; вне шара coordC возвращает nC нулей. LArows=LAA=координаты current::heads и offset той же длины. Приём требует c=Direct, существование согласованного с q мира-свидетеля с данной подписью и покрытие **всего** LAA пространством строк q. LAmk по-прежнему Direct. cut_rank заменён запретом succeeds 2. Диагностика останавливается на имени consistent. |
| 1ac10ce | Изменяет GraphFactors, AccessRegression и FiniteSupport. Диагностика C28 повторяет ошибку ссылки. |
| fc278bb | В LAAccept явно раскрыты согласованность, подпись и map fst q. Так устранена ошибка области видимости. Теперь не найдено имя IH в old_words_empty. |
| c3905cb | Индукционная гипотеза названа IHm. Следующий сбой в words_le_root. |
| f2cba2c | Изменены последующие скрипты words_le_nonempty и nC_positive. В строке 404, символы 47–52, остаётся тактика right в доказательстве words_le_root: при IHm: In [] (words_le m) надо получить In [] (words_le m ++ words_eq (S m)). Левое слагаемое при переменном m не раскрывается в cons, тактика выбора дизъюнкта неприменима. Членство следует из включения левого списка в конкатенацию. В строке 5 C28Semantic не находит C28Operational. |
| 0ba7bc6 | Добавлены только журналы f2cba2c. Указание RESPONSE на 33/33 и на проверку всего раздела R4_Regression противоречит этому прогону. На coordC_valid и coordC_enc_dot в тексте стоит Admitted. |

**Первая установка S04 вручную.** Пусть e=coordC [], v=enc θ, b=θ([]). Корень принадлежит шару при любом k; для физического первого шага нужен k≥1. Запрос e из [e] даёт q=[(e,b)]. Рефлексивность sub nC [e] [e], мир-свидетель v и нулевое смещение дают Accept initial q [b] Direct и нужную подпись. Для общего Sound ещё требуется показать равенство dot на всех строках LAA для двух миров, согласованных с одним q; существующий свидетель в новом Accept даже не ограничен valid nC. Достаточен аргумент линейности по допустимым строкам q с усечением/дополнением мира при необходимости. Для CompleteLinear покрытие требуется для rows, здесь rows=LAA, свидетель — сам v и make_cert=Direct. Это ручные аргументы о новом предикате.

После первой установки LArows содержит две строки, поэтому следующая подпись длины два, а LAphi при такой подписи возвращает прежнее состояние. Внешний install_step всё равно может увеличить completed. Уже после первого запроса внутренние reads/auth не отражают этот запрос, а стоимость установки нулевая. S04 снимает первое препятствие, но его дальнейшие шаги, бюджет и физические heads нельзя восстановить одним счётчиком completed.

## S05. Откуда берутся термы

Штатный extract.py overlay `ae0a6d27df077f5bc303eb8324b6f6cc00321305` проверяет SHA-256 четырёх шаблонов reference и извлекает только определения. Из F2 взяты row/valid/valid_rows/zero/xorv/dot/span_enum/span/sub. Из LinearAccess — Answer, transcript_rows, consistent, signature и типы Snapshot/Cmd/Frame/Policy. Из C28 — Node, миры, профиль и режим, проверки доступа, signal, физические кадры, lookup/accepts/step и определения от words до LAmk. Из AccessRegression — state_of, CBState, CBpolicy. Перечень с индивидуальными хешами — extraction.json. Секции и модули реконструированы; node_dec реализован конструктивно, authentic получил явный n, Cost заменён на unit/nat для управления CBpolicy. Исходные LA.step/run, законы цен и теоремы с допущениями не импортированы.

FiniteCarrier заново определяет уровни, шар, coord, enc и рекурсивный dot. Порядок перечисления отличается от S04. 23 леммы относятся к этим функциям. Counterexamples определяет sig, SourceSound, forged, query_stays и вспомогательные примеры над извлечением. AdapterCore вводит Physical=(current,installed), target=coord (through k) current, rows=[target], offset=[false], access по current::installed. Его accept требует фактического членства (target,b) в q и y=[b]. Это unit-сертификат. В ядре отсутствуют отношение запуска и слой стоимости.

Полные имена и типы в печати Rocq приведены в [R4_TYPES.txt](R4_TYPES.txt). В частности, при неявно указанном ниже префиксе **только внутри формул** FC=FiniteCarrier.FiniteCarrier, AC=AdapterCore.AdapterCore:

| Полное имя | Тип (∀ связывает все указанные параметры) |
|---|---|
| FiniteCarrier.FiniteCarrier.enc_extract | ∀k θ w, length w≤k → FC.dot (FC.coord (FC.through k) w) (FC.enc (FC.through k) θ)=θ w |
| Counterexamples.empty_initial_signature | ∀k v, sig k C28.initial v=[] |
| Counterexamples.no_first_mount | ∀k q y c v, C28.LAAccept C28.initial q y c → y=sig k C28.initial v → False |
| Counterexamples.no_mount_after_queries | ∀k s q y c v, query_stays s → C28.LAAccept s q y c → y=sig k s v → False |
| Counterexamples.sound_false | ∀k, ¬ SourceSound k |
| Counterexamples.no_complete_initial | ∀k q v c, ¬ C28.LAAccept C28.initial q (sig k C28.initial v) c |
| AdapterCore.AdapterCore.all_state_wellformed | ∀k, (∀s, Forall (λa.length a=length (FC.through k)) (AC.access k s)) ∧ (∀s, Forall (λa.length a=length (FC.through k)) (AC.rows k s)) ∧ (∀s, length (AC.offset s)=length (AC.rows k s)) |
| AdapterCore.AdapterCore.transcript_sound | ∀k s q y c v, AC.consistent v q → AC.accept k s q y c → y=AC.signature k s v |
| AdapterCore.AdapterCore.direct_complete | ∀k s q v, AC.consistent v q → In (AC.target k s,FC.dot (AC.target k s) v) q → AC.accept k s q (AC.signature k s v) tt |
| AdapterCore.AdapterCore.target_world_agreement | ∀k s θ, length (AC.current s)≤k → AC.signature k s (FC.enc (FC.through k) θ)=[θ(AC.current s)] |
| AdapterCore.AdapterCore.first_install_possible | ∀k b, AC.accept k (AC.physical [] []) [(AC.target k (AC.physical [] []),b)] [b] tt |

**Критерий применения к первой установке.** Для k≥1 задать интерпретацию Physical в LA.State, исходную цену α и install_cost, phi и перевод Direct↔tt. Доказать для всех θ с v=enc θ одну и ту же публичную политику «прочесть e, смонтировать возвращённый b, остановиться». Построить два исходных LA.step из initial: разрешённый Read e с b=dot e v=θ([]), затем Mount [b] tt с обоими guards. Построить соответствующие два C28.step; отношение конечных кадров должно отождествлять current=[b], heads=[[]], один snapshot с правильной подписью, known с доверенным чтением, порядок команд и цену одного чтения и одной установки. Для общей полноты отдельно построить make_cert при одном лишь sub n (rows s) (map fst q), включая случай, когда сам target отсутствует в q. Для полного горизонта нужны сохранение отношения на каждом префиксе, корректная остановка и обратный перевод в согласованной грамматике. Ни одно из этих заключений не входит в first_install_possible.
