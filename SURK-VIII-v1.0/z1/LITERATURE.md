# Литература к вопросу З1

25.12.2026 · прицельный поиск, не полный обзор · [основной документ](README.md)

## Вывод

**Построение целиком не встретилось, но почти все его части известны.** Это не доказывает новизну: поиск был ограниченным, его границы указаны в конце.

| | Часть построения | Известна ли | Откуда | Чего не встретилось |
|---|---|---|---|---|
| **K1** | Место роста: пары, которые новый прибор различает, а старые нет | Да | Ellerman 2013, §4.1: та же разность множеств пар | — |
| **K2** | Место роста зависит от скрытого параметра | Да, как явление | Macias и др. 2016, с. 6: поворот клетки решает, какую сторону она читает. Whitnall и др. 2014, Definition 2 | Формулировка относительно старых показаний |
| **K3** | Параметр узнают пробой самого прибора | Да | Bshouty и Haddad-Zaknoon 2019, Lemma 13: поиск существенной переменной. Macias и др. 2016 | — |
| **K4** | Проверка шифром: важны только совпадения показаний | Да | Определение — Shannon в изложении Hunt и др. 2023. Принцип — Philipona и др. 2003, Censi и Murray 2011. Невозможность — Whitnall и др. 2014, Propositions 1–3 | Применение как признака «знание от роста, а не от второго сигнала» |
| **K5** | При неизвестном входе показания разных миров не должны пересекаться | Да | Vidal и др. 2003, Lemma 1; Nikoukhah и Campbell 2002, (1) | — |
| **K6** | Нет общего нового вопроса, значит, рост неотделим от знания | Только составляющая | Общая часть двух разбиений: Gács и Körner, Aumann 1976, Ellerman 2013 | Сам вывод о неотделимости |
| **K7** | Цепочка: узнанное ставит следующий прибор | Да, как инженерный приём | Macias 2011, с. 176; Macias и др. 2016, с. 7; DeHon и др. 2003, с. 173 | Точная гарантия, при которой каждый прибор даёт рост при любом `b` и сам под любым шифром раскрывает следующий бит |
| | Прибор показывает бит только при незаметном условии | Да, как явление | Аппаратные закладки с редким триггером, раздел 9 | Вывод, что провод устроен так же, и граница «видит ли это система» |

**Что это значит для З1:**

- **Известное.** Критерий, запрет при неизвестном входе и цена `1 + ⌈log₂ m⌉` прямо следуют из известных результатов. Главный пример `x_b` сам по себе не нов. Отвергнутая полярность `x₀ ⊕ b` — частный случай Proposition 2(a) у Whitnall и др. (наш вывод).
- **Возможный собственный вклад.** Определение роста как единственного источника знания, граница между портом и ростом, неотделимость и точная теорема о цепочке. Их новизна **не установлена**.

## Ближайшие предшественники

1. **Macias (2011); Macias, Teuscher, Durbeck (2016).** Ближе всего по смыслу: скрытый поворот клетки узнают пробой самой клетки и только потом собирают ею следующие. Нет понятия роста, проверки шифром и теорем.
2. **Whitnall, Oswald, Standaert (2014).** Скрытый ключ ищут только по тому, какие выходы равны, и доказывают, когда это невозможно. Нет старых приборов, роста и цепочки.
3. **Decker, Draisma, Wocjan (2009) и задачи о скрытой подгруппе.** Та же логика шифра: значения перемешаны, важны только совпадения.
4. **Philipona и др. (2003), Shannon (1953), Crutchfield (1990).** Общий принцип: от перекодировки не зависит только то, что оставляет показания прежними.
5. **DeHon, Lincoln, Savage (2003); Rachlin (2010).** Случайно собранный дешифратор, адреса которого узнают пробой, а найденное помогает искать дальше.

## Как читать подробности

- **K1–K7** — части построения из таблицы выше.
- **Есть** — в работе есть то же утверждение или приём, пусть в другой области. **Частично** — есть часть, особый случай или только слова. **Нет** — в прочитанной части этого нет.
- **Прочитано не всё.** Целиком или почти целиком прочитаны шесть работ: Macias и др. (2016), Heath и др., Philipona и др., отчёт Angluin и др., Cariani, Aumann. У остальных — только указанные места, поэтому «нет» относится к ним, а не ко всей работе.
- **Страницы** указаны печатные, если не сказано иное. У авторских копий и препринтов нумерация своя, это отмечено.
- **Цитаты** в кавычках “…” дословные, каждая найдена скриптом в тексте работы. Многоточие отмечает пропуск.
- **Наш вывод** — рассуждение исполнителя, в источнике его нет.

## 1. Сборка при неизвестных соединениях

### 1.1. Самособранные клетки с неизвестным поворотом

**Работа:** N. J. Macias, C. Teuscher, L. J. K. Durbeck. *Design of Introspective Circuits for Analysis of Cell-Level Dis-orientation in Self-Assembled Cellular Systems*. Frontiers in Robotics and AI 3:2, 2016. https://doi.org/10.3389/frobt.2016.00002

**Место:** §3.1, с. 4–5; §4–4.1, с. 5–6, рис. 3–6; §4.2, с. 7; §5.1, с. 9; §6, с. 10–11. **Прочитано:** полный текст.

> “Even though a cell may be mis-oriented, it can still be programed from any chosen side: the problem is that the program loaded into a cell will likely act differently from what is expected. Fortunately, it is this very fact that makes it possible to detect a cell’s orientation.” (с. 6)

> “each cell must be analyzed, and any rotation compensated for, before it can be used to configure other cells” (с. 7)

- **K2 есть.** При одной и той же программе клетка читает одну из четырёх сторон, какую — решает скрытый поворот: “the other three read data from a cell other than” (с. 6). Это главный пример `x_b` с четырьмя входами.
- **K3 есть.** В клетку посылают известный сигнал и ждут эхо. Отдельный датчик поворота авторы рассмотрели и отклонили (с. 5).
- **K7 есть как приём.** Проверенные клетки становятся схемой, которая проверяет и собирает следующие.
- **K1 частично.** Готовая клетка открывает доступ к следующим, но рост различимости входов не сформулирован. **K4, K5, K6 нет.**
- **Отличия.** Меняют программу клетки (четыре варианта), а не вход. Эхо узнают по значению. Теорем нет, проверено моделированием, а управление во многом оставалось у внешней программы (с. 11). Она же делает первые шаги: “Since initially the entire matrix is dis-oriented, the first steps of the analysis algorithm must be performed on an external system” (с. 9).

**Рядом, раньше и ближе всего к K7:** N. J. Macias. *Self-Modifying Circuitry for Efficient, Defect-Tolerant Handling of Trillion-Element Reconfigurable Devices*. Диссертация, Virginia Tech, 2011. https://vtechworks.lib.vt.edu/handle/10919/27665 · §3.2.3, с. 75–76; §3.3.3, с. 94–96; §6.4.1, с. 176. Прочитаны эти фрагменты и аннотация.

> “an initial set of known-good elements are used to test nearby elements; newly-discovered good elements are incorporated into the testing circuit, allowing more elements to be tested in parallel” (с. 176)

Скрыто здесь другое: исправен ли участок. О неисправном говорит неудача, а не место роста.

### 1.2. Случайно собранный дешифратор адресов

**Работа:** A. DeHon, P. Lincoln, J. E. Savage. *Stochastic Assembly of Sublithographic Nanoscale Interfaces*. IEEE Transactions on Nanotechnology 2(3):165–174, 2003. https://doi.org/10.1109/TNANO.2003.816658 · копия: https://cs.brown.edu/people/jsavage/nano.decoders.pdf

**Место:** §VIII «Discovering Code Words», с. 173. **Прочитано:** аннотация и §VIII.

> “Once we know which column addresses are present, we can then test each row address using the known column addresses.” (с. 173)

- **K2 есть:** какие адреса работают, решает случай при сборке. **K3 есть:** адреса узнают пробной записью и чтением самого устройства.
- **K7 частично:** найденные столбцы служат для проверки строк. Многоступенчатая сборка тем же приёмом названа будущей работой.
- **K1 и K4 частично:** открывается доступ к проводам, а ответ — только «работает» или «нет». **K5, K6 нет.**

**Рядом:** E. Rachlin. *Reliable Computing at the Nanoscale*. Диссертация, Brown University, 2010. https://cs.brown.edu/people/erachlin/papers/phd_thesis.pdf · §3.3, с. 31–33; гл. 8, с. 106–111. Прочитаны эти части. Проба говорит лишь, включён ли хоть один провод, но этого хватает: “it is sufficiently powerful to determine which subsets of MWs address individual NWs” (с. 106).

### 1.3. Машина, которая проверяет сама себя

**Работа:** J. R. Heath, P. J. Kuekes, G. S. Snider, R. S. Williams. *A Defect-Tolerant Computer Architecture: Opportunities for Nanotechnology*. Science 280:1716–1721, 1998. https://doi.org/10.1126/science.280.5370.1716 · копия: https://fab.cba.mit.edu/classes/862.16/notes/computation/Heath-1998.pdf

**Место:** раздел «Defect Tolerance», с. 1719. **Прочитано:** почти полный текст.

> “There is an obvious problem in having a device test itself when one does not know whether anything is working. How do you trust the testers?” (с. 1719)

- **K2, K3 и K7 частично:** скрыты дефекты, их находят пробами самой машины, затем настраивают её в обход. **K1, K4, K5, K6 нет.**
- **Отличие.** Начальную проверку делала отдельная рабочая станция (с. 1719).

**Рядом:** S. C. Goldstein, D. L. Rosewater. Патент US 7,064,000 B2, *Methods of chemically assembled electronic nanotechnology circuit fabrication*. https://patents.google.com/patent/US7064000B2/en · раздел «Defect Tolerance». Прочитан этот раздел: “the already tested area of the nano-fabric 200 acts as a host for testing the remainder of the nano-fabric 200”.

### 1.4. Опознание жил кабеля

**Работа:** D. E. Knuth. *The Knowlton–Graham Partition Problem*. J. Combin. Theory Ser. A 73(1):185–189, 1996. https://doi.org/10.1006/jcta.1996.0015 · препринт: https://arxiv.org/abs/math/9502237

**Место:** с. 1–2 препринта. **Прочитано:** с. 1–2.

> “The person at the other end now uses properties of conductivity to tell what row each wire belongs to.” (с. 2)

- **K3 есть:** на одном конце делают известные соединения, на другом смотрят, что с чем соединено. **K4 есть:** используется только «соединены» или «нет».
- **K2 частично:** скрыто соответствие концов. **K7 частично:** второй шаг опирается на узнанное в первом, но шагов всего два. **K1, K5, K6 нет.**

## 2. Важны только совпадения

### 2.1. Поиск ключа по классам равных выходов

**Работа:** C. Whitnall, E. Oswald, F.-X. Standaert. *The Myth of Generic DPA… and the Magic of Learning*. CT-RSA 2014, LNCS 8366, с. 183–205. https://doi.org/10.1007/978-3-319-04852-9_10 · копия автора: https://perso.uclouvain.be/fstandae/PUBLIS/138.pdf

**Место (страницы копии):** постановка, с. 3; §3.1–3.2 и Definition 2, с. 7; §3.3 и Propositions 1–3, с. 8–10. **Прочитано:** с. 1–11 и 19–23 из 23.

> “The generic power model associated with key hypothesis k ∈ K is the nominal mapping to the equivalence classes induced by the key-hypothesised target function” (Definition 2, с. 7)

> “No generic strategy is able to distinguish the correct key k∗ from an alternative hypothesis k if” обе функции взаимно однозначны (Proposition 1, с. 9)

- **K2 есть:** скрытый ключ решает, какие входы дают равный выход. **K3 есть:** открытые тексты известны.
- **K4 есть.** Значения понимаются “as arbitrary labels only” (с. 7). Доказаны и условия невозможности (Propositions 1–3). Их общий смысл: если при двух ключах входы разбиты одинаково, различить ключи нельзя.
- **K1, K5, K6, K7 нет.** Старых приборов нет.
- **Отличия.** Неизвестная функция утечки одна для всех ключей, у нас шифр может зависеть от `b` и `e`. Propositions 2–3 относятся только к ключу, который прибавляется ко входу. Так записывается `x₀ ⊕ b`, но не `x_b` (наш вывод). К `x_b` подходят только общие определения. Постановка статистическая, с шумом.

### 2.2. Кодировка не скрывает совпадений

**Работа:** S. J. A. de Hoogh, R. Rietman, L. M. G. M. Tolhuizen (Koninklijke Philips). Патент US 11,310,030 B2, *Cryptographic device and method*, приоритет 2017, выдан 2022. https://patents.google.com/patent/US11310030B2/en

**Место:** описание, абзац о collision attack (в веб-версии без номера). **Прочитано:** этот абзац.

> “the encoding E obfuscates the value of byte x, but when a collision occurs on byte x, then it also occurs on the program variable E(x)”

- **K4 есть почти дословно,** как замечание, а не теорема: “the mere fact that a collision occurs, reveals information on the key”.
- **K2, K3 частично:** совпадения зависят от ключа, вход меняют. **K1, K5, K6, K7 нет.** О кодировке, которая зависит от ключа или прежних показаний, речи нет.

### 2.3. Неизвестные датчики и независимость от кода

**Работа:** D. Philipona, J. K. O’Regan, J.-P. Nadal, O. Coenen. *Perception of the structure of the physical world using unknown multimodal sensors and effectors*. NIPS 2003. https://papers.neurips.cc/paper_files/paper/2003/file/20c9f5700da1088260df60fcc5df2b53-Paper.pdf

**Место (страницы файла):** §1, с. 2; §2.1, Property 1, с. 3. **Прочитано:** полный текст, 8 с.

> “transformations of the organism-environment system which leave the sensory inputs unchanged will do this independently of the code or the structure of sensors, and are in fact the only aspects of the sensorimotor law that are independent of the code” (с. 2)

- **K4 есть как принцип.** Property 1: два закона совпадают с точностью до взаимно однозначной перекодировки ровно тогда, когда у них одни и те же преобразования, не меняющие показаний.
- **K3 частично:** известны собственные команды, но и их действие неизвестно. **K2 частично:** строение датчиков скрыто. **K1, K5, K6, K7 нет.**
- **Отличие.** Ищут свойства пространства, а не скрытый параметр прибора. Модель гладкая, не конечная.

### 2.4. Скрытый многочлен и скрытая подгруппа

**Работа:** T. Decker, J. Draisma, P. Wocjan. *Efficient Quantum Algorithm for Identifying Hidden Polynomials*. Quantum Information and Computation 9(3–4):215–230, 2009. https://doi.org/10.26421/QIC9.3-4-3 · препринт: https://arxiv.org/abs/0706.1219

**Место:** Definition 2.1, Remarks 2.2–2.3, с. 2–3. **Прочитано:** с. 1–4.

> “Due to the permutation π the function values B(r, s) themselves are useless. We need to obtain at least one collision” (с. 3)

- **K2, K3, K4 есть.** Скрытый объект решает, где значения равны, запросы выбирают сами, а значения перемешаны неизвестной перестановкой. **K1, K5, K6, K7 нет.**
- **Отличие.** Цель — число запросов и квантовая скорость. Перестановка одна, старых показаний нет.

**Рядом:**

- A. M. Childs, W. van Dam. *Quantum algorithms for algebraic problems*. Rev. Mod. Phys. 82:1–52, 2010. https://doi.org/10.1103/RevModPhys.82.1 · https://arxiv.org/abs/0812.0380 · §IX.A, с. 39 препринта. Прочитаны фрагменты: “we prefer to assume that the association of function values to level sets is arbitrary”.
- A. M. Childs, L. J. Schulman, U. V. Vazirani. *Quantum algorithms for hidden nonlinear structures*. FOCS 2007, с. 395–404. https://doi.org/10.1109/FOCS.2007.18 · https://arxiv.org/abs/0705.2784 · с. 2 препринта, прочитаны с. 1–5.
- D. R. Simon. *On the Power of Quantum Computation*. SIAM J. Comput. 26(5):1474–1483, 1997. https://doi.org/10.1137/S0097539796298637 · §3.1, Definition 3.1, с. 1479, прочитан фрагмент. Скрытую маску `s` находят только по тому, какие значения равны.

### 2.5. Информация как класс перекодировок

**Работа:** S. Hunt, D. Sands, S. Stucki. *Reconciling Shannon and Scott with a Lattice of Computable Information*. PACMPL 7 (POPL), статья 68, 2023. https://doi.org/10.1145/3571740 · https://arxiv.org/abs/2211.10099. Работа излагает C. E. Shannon, *The Lattice Theory of Information*, 1953 (сам текст Шеннона не открылся).

**Место:** с. 68:2–68:6, Definition 1 и Proposition 1. **Прочитано:** §§1–2.2.

> “idea was to view the information itself as the set of functions which are equivalent, up to bijective postprocessing” (с. 68:2)

- **K4 есть как определение.** Информация функции — это её ядро: “can be represented simply by its kernel” (с. 68:3).
- **K1 есть:** порядок «больше информации» и объединение двух функций. **K6 частично:** есть общая часть двух функций, вывода о неотделимости нет. **K2, K3, K5, K7 нет.**
- Проверка шифром в полной силе говорит о шенноновском элементе информации пары `(e, f_b)` (наш вывод).

**Рядом:**

- J. P. Crutchfield. *Information and Its Metric*. В сб. Nonlinear Structures in Physical Systems, Springer, 1990, с. 119–130. https://doi.org/10.1007/978-1-4612-3440-1_12 · копия: https://csc.ucdavis.edu/~cmg/papers/IAIM.pdf · с. 5 файла, прочитаны с. 1–5: “one refers to that entity shared by all sources that are equivalent up to recoding”.
- I. Delsol, O. Rioul, J. Béguinot, V. Rabiet, A. Souloumiac. *An information theoretic condition for perfect reconstruction*. 2023. https://arxiv.org/abs/2306.15540 · §2.1–2.2, с. 2–4, прочитаны эти разделы.

## 3. Точное обучение запросами и опыты над автоматами

### 3.1. Схема, которую изучают подстановкой значений

**Работа:** D. Angluin, J. Aspnes, J. Chen, Y. Wu. *Learning a Circuit by Injecting Values*. Отчёт YALEU/DCS/TR-1341, 2005; позже STOC 2006 и J. Comput. System Sci. 75(1):60–77, 2009, https://doi.org/10.1016/j.jcss.2008.07.004. Копия отчёта: https://engineering.yale.edu/download_file/view/2ffb948a-d60e-4cda-b860-87c12ed03ef7/431

**Место (страницы отчёта):** аннотация; определение exposing, с. 7; §7, Theorem 27, с. 15. **Прочитано:** отчёт почти полностью, журнальная версия — нет.

> “but only the value of the circuit’s single output wire may be observed” (аннотация)

- **K3 есть:** меняют значение одного провода и смотрят, изменился ли выход схемы.
- **K7 частично:** изученный элемент продлевает следующий опыт к своим входам. Это цепочка опытов над готовой схемой, а не сборка приборов.
- **K4 частично:** значения, которые дальше не различаются, склеиваются в один класс. **K2 частично:** скрыта вся схема. **K1, K5, K6 нет.**

### 3.2. Поиск существенной переменной

**Работа:** N. H. Bshouty, A. Costa. *Exact Learning of Juntas from Membership Queries*. Theoretical Computer Science 742:82–97, 2018. https://doi.org/10.1016/j.tcs.2017.12.032 · читался препринт 2017 года: https://arxiv.org/abs/1706.06934

**Место:** с. 5, 12 и Lemma 11, с. 20. **Прочитано:** с. 1–6, 11–13, 20.

> “we can find the set of relevant variables by comparing the value of the target function f on the first assignment in each block with the value of f on each one of the other assignments in the block” (с. 12)

- **K3 есть:** меняют значения переменных и смотрят, изменился ли ответ. Поиск делением пополам назван там общеизвестным (с. 20).
- **K2 и K4 частично:** от скрытой переменной зависит, какие входы различаются, а поиск опирается на сравнение «равно или нет», но отдельно это не выделено. **K1, K5, K6, K7 нет.**

**Рядом:** N. H. Bshouty, C. A. Haddad-Zaknoon. *Adaptive Exact Learning of Decision Trees from Membership Queries*. 2019. https://arxiv.org/abs/1901.07750 · Lemma 13, с. 15, прочитаны с. 15–17. Класс `{x₁, …, xₙ}` изучают за `⌈log₂ n⌉` запросов. **При `n = 2` это и есть главный пример `x_b`** (наш вывод). Под шифром нужно ещё одно показание-образец, поэтому поиск провода среди `m` входов за `1 + ⌈log₂ m⌉` показаний — прямое следствие известного (наш вывод).

### 3.3. Разбиение по запросам «то же или другое»

**Работа:** X. Liu, S. Mukherjee. *Tight query complexity bounds for learning graph partitions*. COLT 2022 (место публикации по поиску). https://arxiv.org/abs/2112.07897

**Место:** §1.2.1, с. 2–3. **Прочитано:** с. 1–4.

> “applicable to a much more general discrete setting: learning partitions of any finite n-element set into k parts” (с. 3)

- **K3, K4 есть:** о паре элементов узнают только, в одном ли они классе. **K2 частично:** скрыто само разбиение, а не параметр. **K1, K5, K6, K7 нет.**

**Рядом:** L. Reyzin, N. Srivastava. *Learning and Verifying Graphs using Queries with a Focus on Edge Counting*. ALT 2007, с. 285–297. https://doi.org/10.1007/978-3-540-75225-7_24. Прочитаны фрагменты. Отсюда взят исходный алгоритм.

### 3.4. Мысленные опыты над автоматами

**Работа:** E. F. Moore. *Gedanken-experiments on Sequential Machines*. В сб. Automata Studies, Princeton, 1956, с. 129–153. https://doi.org/10.1515/9781400882618-006 · копия: https://www.cs.cmu.edu/~cdm/resources/Moore1956-gedanken-experiments.pdf

**Место:** Theorem 2, с. 140. **Прочитано:** с. 129–144.

> “it will never be possible to perform experiments on a completely unknown machine which will suffice to identify it from among the class of all sequential machines. If, however, we restrict the class to be a smaller one, it may be possible.” (с. 140)

- **K3 есть:** устройство узнают по его ответам на выбранные входы. **Остального нет.** Предел здесь иной, чем в K5: неизвестен не вход, а размер автомата.

## 4. Активная идентификация

### 4.1. Дуальное управление

**Работа:** А. А. Фельдбаум. «Теория дуального управления. I». Автоматика и телемеханика 21(9):1240–1249, 1960. https://www.mathnet.ru/eng/at12624

**Место:** с. 1244. **Прочитано:** с. 1240–1245.

> “В то время как в разомкнутой системе возможно лишь изучение путем пассивного наблюдения, в замкнутой схеме рис. 3 это изучение может быть активным.” (с. 1244)

- **K3 есть в общем виде:** объект «прощупывают» воздействиями. **Остального нет.** Объект задан, новых приборов система не строит.

### 4.2. Какой режим включён, если вход не помогает

**Работа:** R. Vidal, A. Chiuso, S. Soatto, S. Sastry. *Observability of Linear Hybrid Systems*. HSCC 2003, LNCS 2623, с. 526–539. https://doi.org/10.1007/3-540-36580-X_38

**Место (страницы копии авторов):** Lemma 1, Example 1, Remark 2, с. 5; Remark 8, с. 8. **Прочитано:** с. 1–8, 11–14.

> “the rank-2n condition implies that the intersection of the observability subspaces of each pair of linear systems must be trivial” (Remark 2, с. 5)

- **K5 есть (линейный случай).** Режим виден при любом неизвестном начальном состоянии ровно тогда, когда выходы разных режимов не пересекаются, кроме нуля. Example 1: `y = c₁x` и `y = c₂x` при неизвестном `x` неразличимы.
- **K2 частично:** от режима зависит закон выхода. **K3 частично:** сказано, что узнаваемость модели, в отличие от наблюдаемости, зависит от входа. **K1, K4, K6, K7 нет.**

### 4.3. Режим узнают выбранным управлением

**Работа:** E. De Santis, M. D. Di Benedetto, G. Pola. *Observability and Detectability of Linear Switching Systems: A Structural Approach*. 2008. https://arxiv.org/abs/0802.4045

**Место:** с. 4, Definition 3.1; Theorem 3.4, с. 5. **Прочитано:** с. 2–6.

> “property were required for any input function, then any GLSw–system would never be observable” (с. 4)

- **K3, K5 есть вместе.** При подходящем управлении режим узнаётся, а требовать этого при любом входе нельзя. **K2 частично. K1, K4, K6, K7 нет.**

### 4.4. Проверочный сигнал для поиска отказа

**Работа:** R. Nikoukhah, S. L. Campbell. *Active Failure Detection: Auxiliary Signal Design and On-line Detection*. IEEE Mediterranean Conf. on Control and Automation, 2002 (место публикации по поиску). https://slc.math.ncsu.edu/PAPERS/MED2002RSfinal2.pdf

**Место:** с. 2, формула (1). **Прочитано:** с. 1–2.

> “For guaranteed detection we need that” `A₀(v) ∩ A₁(v) = ∅` (с. 2)

- **K3 есть:** заранее подбирают вход `v`, который разводит две модели. **K5 есть как условие:** выходы при известном `v` и неизвестных помехах не должны пересекаться. **K2 частично. K1, K4, K6, K7 нет.**

**Рядом:** S. L. Campbell, R. Nikoukhah. *The Design of Auxiliary Signals for Robust Active Failure Detection in Uncertain Systems*. MTNS, 2002 (год по свойствам файла). https://mtns.math.nd.edu/papers/16863_4.pdf · формула (1.1), с. 1, прочитаны с. 1–2. Там же пример: отказ тормозов незаметен, пока водитель их не попробует.

### 4.5. Один и тот же опыт с известным и неизвестным входом

**Работа:** A. F. Villaverde, N. Tsiantis, J. R. Banga. *Full observability and estimation of unknown inputs, states and parameters of nonlinear biological models*. J. R. Soc. Interface 16:20190043, 2019. https://doi.org/10.1098/rsif.2019.0043

**Место:** §3.1, модель C2M, формулы (3.1)–(3.2). **Прочитано:** фрагменты.

> “If both b and u(t) are unknown, obviously only their product can be estimated.” (§3.1)

- **K3 есть:** параметры находятся при известном входе, который меняется. **K5 частично:** при неизвестном входе та же модель не наблюдаема. **Остального нет.** Это пример, а не общая теорема.

### 4.6. Слепая идентификация

**Работа:** K. Abed-Meraim, W. Qiu, Y. Hua. *Blind System Identification*. Proc. IEEE 85(8):1310–1322, 1997. https://doi.org/10.1109/5.622507 · копия: https://escholarship.org/uc/item/1898x24v

**Место:** с. 1313. **Прочитано:** с. 1310–1313.

> “a given output can only at best imply a unique input and a unique system matrix up to an unknown scalar” (с. 1313)

- **K5 частично:** по одному выходу остаётся неустранимая неоднозначность. **K3 частично:** один известный отсчёт входа её снимает (с. 1313). **Остального нет.** Здесь полагаются на структуру сигнала, а не на произвольный вход.

## 5. Самомоделирование и сенсомоторика

### 5.1. Поведение не должно зависеть от кодировки

**Работа:** A. Censi, R. M. Murray. *Uncertain semantics, representation nuisances, and necessary invariance properties of bootstrapping agents*. IEEE ICDL 2011. https://doi.org/10.1109/DEVLRN.2011.6037313 · копия: http://www.cds.caltech.edu/~murray/preprints/cm11-icdl.pdf

**Место:** с. 3–5. **Прочитано:** с. 1–5 по изображениям страниц.

> “If an agent could use truly ‘uninterpreted’ data streams, then its behavior would be invariant to any transformation that maintains the information content” (с. 3)

- **K4 есть как требование,** и с тем же образом шифра: “Encryption is a 1-to-1 map that does not change the informative content of the observations” (с. 3). Полную независимость от перекодировки авторы считают скорее теоретической возможностью, если значений много (с. 4).
- **Остального нет.** Скрытый параметр прибора не ищут.

### 5.2. Неинтерпретированные датчики

**Работа:** D. Pierce, B. Kuipers. *Map Learning with Uninterpreted Sensors and Effectors*. Artificial Intelligence 92:169–227, 1997. https://doi.org/10.1016/S0004-3702(96)00051-3

**Место (страницы препринта):** аннотация и с. 2. **Прочитано:** с. 1–4 и поиск по тексту.

> “The sensorimotor apparatus is uninterpreted, meaning that the agent that is learning how to use the robot has no a priori knowledge of the meaning of the sensors” (с. 2)

- **K2, K3 частично:** строение датчиков скрыто, его узнают собственными движениями. **K7 частично:** каждый следующий уровень управления строится на предыдущем.
- **K4 частично, скорее нет:** используется близость числовых значений, а она не переживает произвольный шифр. **K1, K5, K6 нет.**

### 5.3. Каталог совпадений

**Работа:** A. V. Terekhov, J. K. O’Regan. *Space as an Invention of Active Agents*. Frontiers in Robotics and AI 3:4, 2016. https://doi.org/10.3389/frobt.2016.00004

**Место:** с. 3. **Прочитано:** фрагмент вокруг этого места.

> “the agent will thus naturally make a catalog of these coincidences” (с. 3)

- **K3 есть, K4 есть как приём:** после собственного движения сравнивают только, стало ли показание прежним. **K2 частично. K1, K5, K6, K7 нет.** Ищут строение пространства.

### 5.4. Подбор опыта по расхождению моделей

**Работа:** J. C. Bongard, H. Lipson. *Nonlinear System Identification Using Coevolution of Models and Tests*. IEEE Trans. Evolutionary Computation 9(4):361–384, 2005. https://doi.org/10.1109/TEVC.2005.850293

**Место:** с. 361–362. **Прочитано:** с. 361–362 и поиск по тексту.

> “the fitness of candidate tests is their ability to make the models disagree in their predictions” (с. 361)

- **K3 есть. Остального нет.** Тот же приём стоит в уже учтённой работе Bongard, Zykov, Lipson (2006).

### 5.5. Самокалибровка: два контраста

- **E. Grossmann, J. A. Gaspar, F. Orabona.** *Discrete camera calibration from pixel streams*. Computer Vision and Image Understanding 114:198–209, 2010. https://doi.org/10.1016/j.cviu.2009.03.009. Место: с. 199. Прочитано: с. 198–199. “we wish to exclude known calibration objects and other controlled stimuli”. **K2, K3 частично, остального нет:** расположение пикселей узнают без калибровочного объекта, но за счёт статистики изображений.
- **P. Mittendorfer, E. Yoshida, G. Cheng.** *Realizing whole-body tactile interactions with a self-organizing, multi-modal artificial skin on a humanoid robot*. Advanced Robotics 29(1):51–67, 2015. https://doi.org/10.1080/01691864.2014.952493. Место: аннотация. Прочитано: аннотация. “the robot uses open-loop exploration motions, and distributed accelerometers in the artificial skin cells”. **K2 частично, остального нет:** место клетки кожи узнают отдельным каналом, как в отвергнутом случае `(x₀, b)`.

### 5.6. Новые датчики создают новые различия

**Работа:** P. Cariani. *Epistemic Autonomy through Adaptive Sensing*. Proc. IEEE ISIC/CIRA/ISAS Joint Conf., 1998, с. 718–723. https://doi.org/10.1109/ISIC.1998.713808 · копия: https://www.gwern.net/doc/transhumanism/1998-cariani.pdf

**Место:** с. 718, 720, 722. **Прочитано:** большая часть из 6 с.

> “New sensing operations not only require new sensor hardware, but also new coordinative capabilities in order to make use of the additional sensory distinctions that have been created.” (с. 722)

- **K1 есть словами:** новый датчик добавляет различия, которых не даст никакая обработка старых. **K2, K7 частично, словами. K3–K6 нет.** Замечено и то, что новым различием надо ещё научиться пользоваться.

**Рядом:** J. Bird, P. Layzell. *The Evolved Radio and its Implications for Modelling the Evolution of Novel Sensors*. CEC 2002. https://doi.org/10.1109/CEC.2002.1004522. Прочитаны фрагменты: “determines which of the infinite number of environmental perturbations act as useful stimuli”.

## 6. Проектирование экспериментов

### 6.1. Последовательная проверка гипотез

**Работа:** M. Naghshvar, T. Javidi. *Active Sequential Hypothesis Testing*. Annals of Statistics 41(6):2703–2738, 2013. https://doi.org/10.1214/13-AOS1144 · https://arxiv.org/abs/1203.4626

**Место (страницы препринта):** с. 4–5; Assumption 1, с. 10; §7.1, с. 24. **Прочитано:** фрагменты с. 2–5, 10, 24.

> “Assumption 1 ensures the possibility of discrimination between any two hypotheses, hence ensuring Problem (P) has a meaningful solution.” (с. 10)

- **K3 есть:** для любых двух гипотез должно найтись действие, которое их различает. Утверждение 1 из [README](README.md#утверждения) — его точный вариант для сравнений «то же или другое» (наш вывод).
- **K4 нет, наоборот:** законы наблюдений предполагаются известными (с. 4). **Остального нет.**

**Рядом:** H. Dette, V. B. Melas, P. Shpilev. *T-optimal designs for discrimination between two polynomial models*. Annals of Statistics 40(1):188–205, 2012. https://doi.org/10.1214/11-AOS956 · с. 4 препринта, прочитан фрагмент. План выбирают так, чтобы сильнее развести две модели: “the design which maximizes the minimal deviation between the model”. K3 есть, остального нет.

### 6.2. Опыт, который открывает новые опыты

**Работа:** S. Boodaghians, F. Fusco, P. Lazos, S. Leonardi. *Pandora’s Box Problem with Order Constraints*. Mathematics of Operations Research 48(1):498–519, 2023. https://doi.org/10.1287/moor.2022.1271 · https://arxiv.org/abs/2002.06968

**Место:** аннотация и с. 2 препринта. **Прочитано:** с. 1–2.

> “opening an expensive box with little reward may be needed in order to access more valuable and inexpensive boxes” (с. 2)

- **K7 частично:** открытая коробка даёт доступ к следующим. **Остального нет.** Какие коробки откроются, известно заранее, узнавать это не надо.

### 6.3. Сравнение экспериментов, закон которых неизвестен

**Работа:** Z. Wang. *Informativeness orders over ambiguous experiments*. J. Economic Theory 222, 105937, 2024. https://doi.org/10.1016/j.jet.2024.105937 · читался препринт от 21.01.2022: https://zichangwang.squarespace.com/s/IOAE.pdf

**Место:** с. 1–3; Definition 4, с. 10. **Прочитано:** с. 1–6 и определения.

> “We treat this space and the dependence of the experiments on it as commonly understood by both the modeler and the DM.” (с. 3)

- **K1, K2 частично:** сравнивают информативность опытов, закон которых зависит от неизвестного состояния. **K3–K7 нет.** Скрытое состояние не узнают пробами, а только учитывают при выборе.

## 7. Рост различимости и общая часть

### 7.1. Новое различие как разность множеств пар

**Работа:** D. Ellerman. *Information as Distinctions: New Foundations for Information Theory*. 2013. https://arxiv.org/abs/1301.5607

**Место:** §2.2, с. 4–5; §4.1, с. 15. **Прочитано:** §2 и §4.1.

> “how might one measure the new information that is provided by π that was not already in σ?” (с. 15)

- **K1 есть.** Ответ автора: “we take the difference between the dit sets”, то есть пары, которые различает `π`, но не `σ`. **Это в точности место роста `N_b`** при `π = ker f_b`, `σ = ker e` (наш вывод).
- **K6 частично:** определено общее огрубление двух разбиений. **K2, K3, K4, K5, K7 нет.** Скрытого параметра нет.

### 7.2. Общая часть двух источников

**Работа:** P. K. Banerjee. *Some new insights into information decomposition in complex systems based on common information*. 2014. https://arxiv.org/abs/1503.00709. Работа излагает P. Gács, J. Körner, *Common information is far less than mutual information*, 1973 (сам текст не открылся).

**Место:** §2.1–2.2, с. 3–4. **Прочитано:** с. 3–4.

> “any other common function of X and Y is a function of” наибольшей общей функции (с. 4)

- **K6 частично:** «нет общего роста» — это тривиальная общая часть относительно старых приборов. Вывода, что тогда рост неотделим от знания о скрытом параметре, нет. **K1 частично. K2, K3, K4, K5, K7 нет.**

**Рядом:**

- L. Csirmaz. *A short proof of the Gács–Körner theorem*. 2023. https://arxiv.org/abs/2306.14718 · с. 1, прочитана с. 1. Общая часть “is zero unless the non-zero elements of the joint probability matrix have a block structure”.
- R. J. Aumann. *Agreeing to Disagree*. Annals of Statistics 4(6):1236–1239, 1976. https://www.jstor.org/stable/2958591 · с. 1236–1237, прочитан полный текст. Общее огрубление двух разбиений описывает то, что известно обоим наблюдателям. Два варианта прибора можно считать такими наблюдателями (наш вывод).

## 8. Философия измерения и экономика

### 8.1. Круг экспериментатора

**Работа:** A. Franklin, S. Perovic. *Experiment in Physics*. Stanford Encyclopedia of Philosophy. https://plato.stanford.edu/entries/physics-experiment/

**Место:** §2.2.1 и §2.3. **Прочитано:** фрагменты. Это обзор. Книга H. M. Collins, *Changing Order* (1985) и статья Franklin (1994) не открылись.

> “What scientists take to be a correct result is one obtained with a good, that is, properly functioning, experimental apparatus. But a good experimental apparatus is simply one that gives correct results.” (§2.2.1)

- **K5 частично, словами:** если неизвестны и прибор, и сигнал, одно через другое не проверить. **K3 частично, словами:** выход Франклина — калибровка независимо установленным сигналом. **Остального нет.**

**Рядом:** страница H. M. Collins о главе 4 той же книги, https://sites.cardiff.ac.uk/harrycollins/?p=159, прочитан фрагмент. Он возражает против калибровки: “one could argue about whether the surrogate force mimics GW”.

### 8.2. Закон прибора нельзя проверить, не зная величины

**Работа:** H. Chang. *Inventing Temperature*. Oxford University Press, 2004. **Книга не открылась,** ниже два пересказа.

- **J. Bain,** конспект лекции по главе 2. https://research.engineering.nyu.edu/~jbain/heat/Lectures/02.ChangChap2.pdf. Прочитано начало конспекта. “cannot be discovered or tested empirically”: для этого надо знать и величину, и показание.
- **E. Tal,** *Measurement in Science*, Stanford Encyclopedia of Philosophy. https://plato.stanford.edu/entries/measurement-science/. Прочитаны фрагменты. Каждый новый эталон “respects existing traditions while at the same time correcting them”.

**K5 частично, K7 частично,** то и другое словами. **Остального нет.**

### 8.3. Обучение, когда неизвестно, что значит сигнал

**Работа:** D. Acemoglu, V. Chernozhukov, M. Yildiz. *Fragility of asymptotic agreement under Bayesian learning*. Theoretical Economics 11:187–225, 2016. https://doi.org/10.3982/TE436

**Место:** с. 188–189, 213–215; Assumption 2, с. 214; Theorem 6, с. 215. **Прочитано:** с. 187–196, 213–216.

> “An immediate implication of the full support assumption is that there will be no full identification.” (с. 189)

- **K5 есть, в вероятностной форме.** Если наборы возможных частот при разных состояниях не пересекаются, состояние узнаётся: “full identification ensures asymptotic learning” (с. 215). Если возможны любые частоты, полной уверенности не будет никогда.
- **K2 частично:** смысл сигнала неизвестен. **K3 нет:** об активном выборе сказано лишь, что без этого условия он не поможет (с. 213). **K1, K4, K6, K7 нет.**

### 8.4. Чем лучше знаешь вход, тем лучше узнаёшь источник

**Работа:** R. Sethi, M. Yildiz. *Communication with Unknown Perspectives*. Econometrica 84(6):2029–2069, 2016. https://doi.org/10.3982/ECTA13320

**Место:** с. 2030, 2036–2037. **Прочитано:** с. 2029–2038.

> “Better informed observers learn more about the perspectives of their targets since they have more precise beliefs about the signal that the target is likely to have received.” (с. 2030)

- **K3, K5 частично:** скрытую предвзятость эксперта узнают по его же мнениям, и чем точнее известен вход, тем лучше. **K7 частично:** узнанное влияет на выбор следующего эксперта. **K2 частично. K1, K4, K6 нет.** Гауссова модель, используются сами значения.

## 9. Прибор, который показывает бит при незаметном условии

Раздел добавлен после основного поиска, по трём отдельным запросам.

### 9.1. Аппаратные закладки

**Работы:**

- Y. Lyu, P. Mishra. *Scalable Activation of Rare Triggers in Hardware Trojans by Repeated Maximal Clique Sampling*. IEEE TCAD 40(7):1287–1300, 2021. https://doi.org/10.1109/TCAD.2020.3019984 · копия: https://www.cise.ufl.edu/research/cad/Publications/tcad20trigger.pdf · с. 1 копии. Прочитаны аннотация и введение.
- Y. Liu, A. Jayasena, P. Mishra, A. Srivastava. *TroLL: Exploiting Structural Similarities between Logic Locking and Hardware Trojans*. IEEE TCAD 45(3):1304–1314, 2026. https://doi.org/10.1109/TCAD.2025.3601074 · препринт: https://arxiv.org/abs/2309.15067 · §II.A, с. 2 препринта. Прочитаны аннотация и §II.A.

> “These malicious modifications may alter the original functionality or leak secret information. To remain covert under in-field testing, a hardware Trojan is carefully designed to be triggered by extremely rare circuit input events.” (Lyu и Mishra, с. 1)

> “The trigger is a condition that activates the HWT, and the payload is the effect of the HWT once activated.” (Liu и др., с. 2)

- **Совпадает:** схема ведёт себя обычно, а при редком входе выдаёт секрет. Это прибор с секретным входом из [основного документа](README.md#что-не-выдержало-проверки).
- **Отличается:** закладку ищут как вредную, рост различимости не рассматривают. Вывода, что обычный прибор с неизвестным подключением устроен так же, в прочитанном нет.

### 9.2. Неизвестно, на что подействовало вмешательство

**Работа:** P. Lippe, S. Magliacane, S. Löwe, Y. M. Asano, T. Cohen, E. Gavves. *BISCUIT: Causal Representation Learning from Binary Interactions*. 2023. https://arxiv.org/abs/2306.09643. **Прочитано:** аннотация.

> “often the targets it affects remain unknown” (аннотация)

- **K3 частично:** скрытые величины узнают по собственным вмешательствам. **Остального нет.** Неизвестна цель действия, а не вход датчика, и вывод статистический.

## Уже учтено в репозитории, но ближе, чем там отмечено

- **Angluin, *Queries and Concept Learning* (1988).** Записана к T30, T31 и T36. Для З1 она ближе: главный пример — точное обучение запросами, а K4 — та же задача, где вместо функции учат множество неразличимых пар (наш вывод). Заново не читалась.
- **Canonne, Gur (2017).** Записана к T37 и C28: прежний ответ указывает адрес следующего запроса. Это ближайшая строгая форма цепочки K7. Заново не читалась.
- **Bongard, Zykov, Lipson, *Resilient Machines Through Continuous Self-Modeling* (2006).** https://doi.org/10.1126/science.1133687. Записана как пример самомоделирования. Для K3 важен выбор движения, которое “causes the most disagreement across the predicted sensor signals” (третья страница файла).

## Работа × K1–K7

| Работа | K1 | K2 | K3 | K4 | K5 | K6 | K7 |
|---|---|---|---|---|---|---|---|
| 1.1 Macias 2011; Macias и др. 2016 | частично | **есть** | **есть** | нет | нет | нет | **есть** |
| 1.2 DeHon и др. 2003; Rachlin 2010 | частично | **есть** | **есть** | частично | нет | нет | частично |
| 1.3 Heath и др. 1998; патент Goldstein | нет | частично | частично | нет | нет | нет | частично |
| 1.4 Knuth 1995 | нет | частично | **есть** | **есть** | нет | нет | частично |
| 2.1 Whitnall и др. 2014 | нет | **есть** | **есть** | **есть** | нет | нет | нет |
| 2.2 Патент de Hoogh и др. | нет | частично | частично | **есть** | нет | нет | нет |
| 2.3 Philipona и др. 2003 | нет | частично | частично | **есть** | нет | нет | нет |
| 2.4 Decker и др. 2009; Childs и др.; Simon | нет | **есть** | **есть** | **есть** | нет | нет | нет |
| 2.5 Shannon 1953 в изложении Hunt и др.; Crutchfield; Delsol и др. | **есть** | нет | нет | **есть** | нет | частично | нет |
| 3.1 Angluin и др. 2005 | нет | частично | **есть** | частично | нет | нет | частично |
| 3.2 Bshouty и Costa; Bshouty и Haddad-Zaknoon | нет | частично | **есть** | частично | нет | нет | нет |
| 3.3 Liu и Mukherjee; Reyzin и Srivastava | нет | частично | **есть** | **есть** | нет | нет | нет |
| 3.4 Moore 1956 | нет | нет | **есть** | нет | нет | нет | нет |
| 4.1 Фельдбаум 1960 | нет | нет | **есть** | нет | нет | нет | нет |
| 4.2 Vidal и др. 2003 | нет | частично | частично | нет | **есть** | нет | нет |
| 4.3 De Santis и др. 2008 | нет | частично | **есть** | нет | **есть** | нет | нет |
| 4.4 Nikoukhah и Campbell 2002 | нет | частично | **есть** | нет | **есть** | нет | нет |
| 4.5 Villaverde и др. 2019 | нет | нет | **есть** | нет | частично | нет | нет |
| 4.6 Abed-Meraim и др. 1997 | нет | нет | частично | нет | частично | нет | нет |
| 5.1 Censi и Murray 2011 | нет | нет | нет | **есть** | нет | нет | нет |
| 5.2 Pierce и Kuipers 1997 | нет | частично | частично | частично | нет | нет | частично |
| 5.3 Terekhov и O’Regan 2016 | нет | частично | **есть** | **есть** | нет | нет | нет |
| 5.4 Bongard и Lipson 2005 | нет | нет | **есть** | нет | нет | нет | нет |
| 5.5 Grossmann и др. 2010 | нет | частично | частично | нет | нет | нет | нет |
| 5.5 Mittendorfer и др. 2015 | нет | частично | нет | нет | нет | нет | нет |
| 5.6 Cariani 1998 | **есть** | частично | нет | нет | нет | нет | частично |
| 6.1 Naghshvar и Javidi; Dette и др. | нет | нет | **есть** | нет | нет | нет | нет |
| 6.2 Boodaghians и др. | нет | нет | нет | нет | нет | нет | частично |
| 6.3 Wang 2022 | частично | частично | нет | нет | нет | нет | нет |
| 7.1 Ellerman 2013 | **есть** | нет | нет | нет | нет | частично | нет |
| 7.2 Gács и Körner в изложении Banerjee; Csirmaz; Aumann | частично | нет | нет | нет | нет | частично | нет |
| 8.1 Collins и Franklin, обзор | нет | нет | частично | нет | частично | нет | нет |
| 8.2 Chang, пересказы | нет | нет | нет | нет | частично | нет | частично |
| 8.3 Acemoglu и др. 2016 | нет | частично | нет | нет | **есть** | нет | нет |
| 8.4 Sethi и Yildiz 2016 | нет | частично | частично | нет | частично | нет | частично |

Ни в одной строке K6 не отмечен как «есть». Ни в одной K4 и K7 не стоят вместе как «есть».

## Запросы

99 запросов, все в обычном режиме, расширенный не использовался. Сгруппированы по темам.

- **Совпадения и перекодировка (18):** hidden polynomial up to permutation; Decker–Draisma–Wocjan; Simon 1994; Shannon lattice theory of information; Crutchfield information metric; Landauer–Redmond lattice of information; Rioul «véritable théorie»; exact learning up to relabeling of outputs; level sets and unknown transformation; Myth of Generic DPA; side-channel collision attack; Veyrat-Charvillon–Standaert; Mutual Information Analysis; white-box encodings; Rivain–Wang; collision on encoded value.
- **Общая часть (6):** Gács–Körner common information; Wolf–Wullschleger zero-error; Aumann meet of partitions; certain answers and meet.
- **Активная идентификация (13):** active mode observability; Baglietto–Battistelli–Scardovi; Nikoukhah auxiliary signal; Babaali–Pappas; Küsters–Trenn; Vidal и др.; blind identification; Feldbaum dual control; input-dependent identifiability; Martinelli unknown input observability.
- **Датчики и самомоделирование (14):** uninterpreted sensors; Philipona и др.; Censi–Murray; Bongard–Lipson; discrete camera calibration; interaction-grounded learning; calibration-free BCI; Terekhov–O’Regan; robot skin self-calibration; Kwiatkowski–Lipson; Cariani, Pask; self-constructed sensors; modular robots.
- **Планы опытов и экономика (13):** T-optimal design; Chernoff sequential design; Gensbittel–Renou–Tomala; Wang ambiguous experiments; Brooks–Frankel–Kamenica; Pandora with constraints; unknown information partition; instruments built sequentially; Epstein–Halevy; Acemoglu и др.; Sethi–Yildiz.
- **Запросы, автоматы, соединения (24):** value injection queries; relevant variables, juntas; same-set queries; label queries; Moore 1956; Graham–Knowlton; Kautz, Jarwala–Yau; Teramac; nanowire decoder; NanoFabrics; Mishra–Goldstein; Cell Matrix, Supercell; Macias 2011; daisy-chain discovery; unknown orientation; selective failure attack.
- **Граница «порт или рост» (3), после основного поиска:** hardware Trojan trigger; controllability and observability; unknown sensor target.
- **Философия и самопроверка измерений (8):** experimenters’ regress; Chang; surrogate signal calibration; self-testing quantum apparatus.

## Что поиском не охвачено

- **Граница «порт или рост».** По ней сделано только три запроса. Аппаратные закладки и проверка схем в тестовом режиме просмотрены бегло.
- **Самосборка и самопроверка схем.** Прочитаны единицы работ. Здесь вероятнее всего найти более точную форму K7.
- **Криптография по побочным каналам и белый ящик.** Прочитаны одна статья и один патент. Здесь вероятнее всего найти более общую форму K4.
- **Переключаемые системы и неизвестный вход.** Прочитаны работы линейного случая, обзора области нет.
- **Причинный вывод по вмешательствам, квантовое самотестирование, диагностика отказов дискретных систем** — почти не смотрелись.
- **Язык и регион.** Поисковик работает по США. Из русскоязычных работ найден и прочитан только Фельдбаум.

## Где нет уверенности

- **K6.** Устойчивого термина для «нет общего роста» нет, поэтому пропустить предшественника легко.
- **Страницы.** Для Whitnall и др., Vidal и др., Pierce и Kuipers, Naghshvar и Javidi указаны страницы авторских копий или препринтов.
- **Angluin и др.** Читался отчёт 2005 года, в журнальной версии нумерация может отличаться.
- **Патенты** читались по распознанному тексту Google Patents, номера абзацев там не видны.
- **Место публикации** Liu и Mukherjee, а также Nikoukhah и Campbell взято из поиска, в самих текстах его нет. Остальные DOI сверены с Crossref.

**Не открылся первичный текст.** От имени этих работ выше ничего не утверждается, кроме пересказов, где прямо сказано, чей это пересказ.

- **По теме K4:** Shannon 1953; Landauer и Redmond 1993; Rivain и Wang 2019 (*Analysis and Improvement of Differential Computation Attacks against Internally-Encoded White-Box Implementations*); Schramm и др. 2003; Veyrat-Charvillon и Standaert 2011; Philipona и др., *Neural Computation* 2003.
- **По теме K6:** Gács и Körner 1973; Wolf и Wullschleger 2004.
- **По теме K7:** Durbeck и Macias 2002; Macias и Durbeck 2002 (*Self-assembling circuits with autonomous fault handling*); Goldstein и Budiu 2001 (*NanoFabrics*); Mishra и Goldstein 2003.
- **По активной идентификации:** Babaali и Pappas 2005; Baglietto и др. 2007 (только аннотация); Küsters и Trenn 2018; Nikoukhah 1998.
- **По соединениям и запросам:** Graham 1966; Goyal, Lodha, Muthukrishnan 2006; Kautz 1974; Angluin и др. 2009 (label queries).
- **По планам опытов и экономике:** Chernoff 1959; Atkinson и Fedorov 1975; Gensbittel, Renou, Tomala 2015.
- **По философии и сенсомоторике:** Collins 1985; Franklin 1994; Chang 1995 и 2004; работы Pask 1958–1959; Kwiatkowski и Lipson 2019.

Сайты, отказавшие в автоматическом доступе, не обходились.
