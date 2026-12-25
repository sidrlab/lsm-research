(* SURK-VIII, question Z1: growth of distinguishability as the source of the
   next knowledge. Source: z1/README.md, commit 96e876e, accepted in 74a88aa.
   Definitions and the thirteen theorems Z1_* are the statements approved by
   the author on 25.12.2026, see Z1_TYPES.md for their meaning and limits.
   Not covered: the lower bound of two readings, prices for m inputs,
   inseparability, noise. C28.v is used as it is. *)
From Stdlib Require Import Lists.List Bool.Bool Arith.PeanoNat Lia.
From SURKVIII Require C28.
Import ListNotations.

(* ==== 1. Growth and its place ==== *)
(* X inputs, E readings of the old devices, Y readings of the new one.
   e must contain every switch the system sets itself, see with_switch. *)
Definition place {X E Y} (e : X -> E) (g : X -> Y) (x y : X) : Prop :=
  e x = e y /\ g x <> g y.
Definition same_place {X E Y} (e : X -> E) (g h : X -> Y) : Prop :=
  forall x y, place e g x y <-> place e h x y.
Definition grew {X E Y} (e : X -> E) (g : X -> Y) : Prop :=
  exists x y, place e g x y.

(* B hidden values, code b the right next code. *)
Definition through_growth {X E Y B C} (e : X -> E) (f : B -> X -> Y)
    (code : B -> C) : Prop :=
  (forall b, grew e (f b)) /\
  (forall b b', same_place e (f b) (f b') -> code b = code b').

(* A cipher may depend on the old reading, not on the input itself.
   It is always chosen after b, so it may depend on b as well. *)
Definition cipher {E Y} (k : E -> Y -> Y) : Prop :=
  forall o y y', k o y = k o y' -> y = y'.

(* The system's own switch S is a part of the old reading. *)
Definition with_switch {S X E} (e : X -> E) : S * X -> S * E :=
  fun p => (fst p, e (snd p)).
(* A port behind a switch: the hidden value in one mode, the input in the other. *)
Definition switched {X Y} (g : X -> Y) (port : Y) : bool * X -> Y :=
  fun p => if fst p then port else g (snd p).

(* ==== 2. Strategies: a function of the public history ==== *)
Inductive Move (Q C : Type) := Ask (q : Q) | Say (c : C).
Arguments Ask {Q C} q. Arguments Say {Q C} c.
Definition Strategy (Q A C : Type) := list (Q * A) -> Move Q C.
Fixpoint run {Q A C} (m : nat) (s : Strategy Q A C) (world : nat -> Q -> A)
    (t : list (Q * A)) : option C :=
  match s t with
  | Say c => Some c
  | Ask q => match m with
             | 0 => None
             | S m' => run m' s world (t ++ [(q, world (length t) q)])
             end
  end.
Definition finds {Q A C} (s : Strategy Q A C) (world : nat -> Q -> A) (c : C) :=
  exists m, run m s world [] = Some c.
Definition asks_only {X A C} (Pi : list X) (s : Strategy X A C) : Prop :=
  forall t x, s t = Ask x -> In x Pi.
(* One reading: the old devices and the ciphered new one. *)
Definition reading {X E Y} (e : X -> E) (k : E -> Y -> Y) (g : X -> Y) (x : X) :=
  (e x, k (e x) (g x)).
Definition plain {E Y} : E -> Y -> Y := fun _ y => y.

Definition Dec (T : Type) := forall a b : T, {a = b} + {a <> b}.

(* ---- A finite matching of readings extends to a cipher. ---- *)
Definition swap {Y} (dY : Dec Y) (a b y : Y) : Y :=
  if dY y a then b else if dY y b then a else y.
Lemma swap_inj {Y} (dY : Dec Y) a b y y' : swap dY a b y = swap dY a b y' -> y = y'.
Proof.
  unfold swap. destruct (dY y a), (dY y' a), (dY y b), (dY y' b); congruence.
Qed.
Fixpoint ext {Y} (dY : Dec Y) (l : list (Y * Y)) (y : Y) : Y :=
  match l with
  | [] => y
  | (a, b) :: r => swap dY (ext dY r a) b (ext dY r y)
  end.
Lemma ext_inj {Y} (dY : Dec Y) l y y' : ext dY l y = ext dY l y' -> y = y'.
Proof.
  revert y y'. induction l as [|[a b] r IH]; intros y y' H; [exact H|].
  apply IH. exact (swap_inj _ _ _ _ _ H).
Qed.
Lemma ext_spec {Y} (dY : Dec Y) l :
  (forall p q, In p l -> In q l -> (fst p = fst q <-> snd p = snd q)) ->
  forall p, In p l -> ext dY l (fst p) = snd p.
Proof.
  induction l as [|[a b] r IH]; intros H p; [intros []|].
  assert (S : forall q, In q r -> ext dY r (fst q) = snd q).
  { apply IH. intros q q' I J. apply H; now right. }
  intros [<-|I]; cbn [ext fst snd].
  - unfold swap. destruct (dY (ext dY r a) (ext dY r a)); congruence.
  - rewrite (S _ I). pose proof (H p (a, b) (or_intror I) (or_introl eq_refl)) as [_ E].
    cbn [fst snd] in E. unfold swap. destruct (dY (snd p) (ext dY r a)) as [C|C].
    + rewrite <- (S _ I) in C. apply ext_inj in C.
      symmetry. exact (proj1 (H p (a, b) (or_intror I) (or_introl eq_refl)) C).
    + destruct (dY (snd p) b) as [D|D]; [|reflexivity].
      exfalso. apply C. rewrite <- (S _ I). now rewrite (E D).
Qed.
Lemma place_eq {X E Y} (dY : Dec Y) (e : X -> E) (g h : X -> Y) x y :
  (place e g x y <-> place e h x y) -> e x = e y -> (g x = g y <-> h x = h y).
Proof.
  unfold place. intros [A B] O.
  destruct (dY (g x) (g y)) as [G|G], (dY (h x) (h y)) as [K|K]; try tauto.
Qed.
Lemma cipher_exists {X E Y} (dE : Dec E) (dY : Dec Y) (e : X -> E)
    (g h : X -> Y) (Pi : list X) :
  (forall x y, In x Pi -> In y Pi -> (place e g x y <-> place e h x y)) ->
  exists k, cipher k /\ forall x, In x Pi -> k (e x) (g x) = h x.
Proof.
  intro H.
  set (l := fun o => map (fun x => (g x, h x))
              (filter (fun x => if dE (e x) o then true else false) Pi)).
  assert (L : forall o p, In p (l o) -> exists x, p = (g x, h x) /\ In x Pi /\ e x = o).
  { intros o p I. apply in_map_iff in I as [x [<- I]]. apply filter_In in I as [I O].
    exists x. destruct (dE (e x) o); [auto|discriminate]. }
  exists (fun o => ext dY (l o)). split.
  - intros o y y'. apply ext_inj.
  - intros x I. apply (ext_spec dY (l (e x))) with (p := (g x, h x)).
    + intros p q P Q. apply L in P as [a [-> [A OA]]]. apply L in Q as [b [-> [B OB]]].
      cbn [fst snd]. apply (place_eq dY e); [now apply H|congruence].
    + apply in_map_iff. exists x. split; [reflexivity|]. apply filter_In.
      split; [exact I|]. destruct (dE (e x) (e x)); congruence.
Qed.
Lemma plain_cipher {E Y} : cipher (@plain E Y).
Proof. intros o y y' H. exact H. Qed.

Theorem Z1_cipher {X E Y} (dE : Dec E) (dY : Dec Y) (e : X -> E)
    (g h : X -> Y) (Pi : list X) :
  (exists k k', cipher k /\ cipher k' /\
     forall x, In x Pi -> reading e k g x = reading e k' h x) <->
  (forall x y, In x Pi -> In y Pi -> (place e g x y <-> place e h x y)).
Proof.
  split.
  - intros [k [k' [K [K' H]]]] x y I J. pose proof (H x I) as Hx. pose proof (H y J) as Hy.
    unfold reading in *. injection Hx as Hx. injection Hy as Hy.
    unfold place. split; intros [O N]; (split; [exact O|]); intro F; apply N;
      rewrite <- O in Hy.
    + apply (K (e x)). congruence.
    + apply (K' (e x)). congruence.
  - intro H. destruct (cipher_exists dE dY e g h Pi H) as [k [K S]].
    exists k, plain. split; [exact K|]. split; [apply plain_cipher|].
    intros x I. unfold reading, plain. now rewrite (S x I).
Qed.

Lemma run_det {Q A C} (s : Strategy Q A C) world m m' t c c' :
  run m s world t = Some c -> run m' s world t = Some c' -> c = c'.
Proof.
  revert m' t. induction m as [|m IH]; intros [|m'] t; cbn;
    destruct (s t); try congruence. apply IH.
Qed.
Lemma run_same {Q A C} (s : Strategy Q A C) (Pi : Q -> Prop) world world' m t :
  (forall t q, s t = Ask q -> Pi q) ->
  (forall i q, Pi q -> world i q = world' i q) ->
  run m s world t = run m s world' t.
Proof.
  intros Al W. revert t. induction m as [|m IH]; intro t; cbn; [reflexivity|].
  destruct (s t) as [q|c] eqn:S; [|reflexivity]. rewrite (W _ q (Al _ _ S)). apply IH.
Qed.
Lemma finds_det {Q A C} (s : Strategy Q A C) (Pi : Q -> Prop) world world' c c' :
  (forall t q, s t = Ask q -> Pi q) ->
  (forall i q, Pi q -> world i q = world' i q) ->
  finds s world c -> finds s world' c' -> c = c'.
Proof.
  intros Al W [m M] [m' M']. rewrite (run_same s Pi _ _ _ _ Al W) in M.
  exact (run_det _ _ _ _ _ _ _ M M').
Qed.
Definition splits {X E Y} (e : X -> E) (g h : X -> Y) (x y : X) : Prop :=
  place e g x y /\ h x = h y \/ place e h x y /\ g x = g y.
Lemma pair_or_same {X E Y} (dE : Dec E) (dY : Dec Y) (e : X -> E)
    (g h : X -> Y) (Pi : list X) :
  (exists x y, In x Pi /\ In y Pi /\ splits e g h x y) \/
  (forall x y, In x Pi -> In y Pi -> (place e g x y <-> place e h x y)).
Proof.
  assert (D : forall x y, {splits e g h x y} + {~ splits e g h x y}).
  { intros x y. unfold splits, place.
    destruct (dE (e x) (e y)), (dY (g x) (g y)), (dY (h x) (h y));
      (left; tauto) || (right; tauto). }
  destruct (Exists_dec (fun x => Exists (splits e g h x) Pi) Pi) as [H|H].
  - intro x. apply Exists_dec. apply D.
  - left. apply Exists_exists in H as [x [I H]]. apply Exists_exists in H as [y [J H]].
    now exists x, y.
  - right. intros x y I J.
    assert (N : ~ splits e g h x y).
    { intro S. apply H, Exists_exists. exists x. split; [exact I|].
      apply Exists_exists. now exists y. }
    unfold splits, place in *.
    destruct (dY (g x) (g y)), (dY (h x) (h y)); tauto.
Qed.
Lemma splits_not_same {X E Y} (e : X -> E) (g h : X -> Y) x y :
  splits e g h x y -> ~ (place e g x y <-> place e h x y).
Proof. unfold splits, place. tauto. Qed.
(* Ask every probe in turn, then decode the whole transcript. *)
Definition sweep {X A C} (Pi : list X) (d : list (X * A) -> C) : Strategy X A C :=
  fun t => match nth_error Pi (length t) with Some x => Ask x | None => Say (d t) end.
Lemma sweep_run {X A C} (Pi : list X) (d : list (X * A) -> C) (w : X -> A) :
  finds (sweep Pi d) (fun _ => w) (d (map (fun x => (x, w x)) Pi)).
Proof.
  assert (G : forall r l, Pi = l ++ r ->
    run (length r) (sweep Pi d) (fun _ => w) (map (fun x => (x, w x)) l) =
    Some (d (map (fun x => (x, w x)) Pi))).
  { induction r as [|x r IH]; intros l ->.
    - cbn. unfold sweep. rewrite length_map, app_nil_r.
      now rewrite (proj2 (nth_error_None l (length l)) (le_n _)).
    - cbn [length run]. unfold sweep at 1. rewrite length_map.
      rewrite nth_error_app2, Nat.sub_diag by apply le_n. cbn [nth_error].
      specialize (IH (l ++ [x])). rewrite map_app in IH. cbn [map] in IH.
      rewrite <- app_assoc in IH. exact (IH eq_refl). }
  exists (length Pi). exact (G Pi [] eq_refl).
Qed.
Definition explains {X E Y} (g : X -> Y) (t : list (X * (E * Y))) : Prop :=
  Forall (fun p => Forall (fun q => fst (snd p) = fst (snd q) ->
    (snd (snd p) = snd (snd q) <-> g (fst p) = g (fst q))) t) t.
Lemma explains_dec {X E Y} (dE : Dec E) (dY : Dec Y) (g : X -> Y)
    (t : list (X * (E * Y))) : {explains g t} + {~ explains g t}.
Proof.
  unfold explains. apply Forall_dec. intro p. apply Forall_dec. intro q.
  destruct (dE (fst (snd p)) (fst (snd q))), (dY (snd (snd p)) (snd (snd q))),
    (dY (g (fst p)) (g (fst q))); (left; tauto) || (right; tauto).
Qed.
Lemma explains_place {X E Y} (dY : Dec Y) (e : X -> E) k (g h : X -> Y) Pi :
  cipher k ->
  (explains h (map (fun x => (x, reading e k g x)) Pi) <->
   forall x y, In x Pi -> In y Pi -> e x = e y -> (g x = g y <-> h x = h y)).
Proof.
  intro K. unfold explains. rewrite Forall_forall. split.
  - intros H x y I J O.
    specialize (H _ (in_map _ _ _ I)). rewrite Forall_forall in H.
    specialize (H _ (in_map _ _ _ J) O). cbn in H. rewrite <- H, O.
    split; [congruence|apply K].
  - intros H p P. apply Forall_forall. intros q Q.
    apply in_map_iff in P as [x [<- I]]. apply in_map_iff in Q as [y [<- J]].
    cbn. intro O. rewrite <- (H x y I J O), O. split; [apply K|congruence].
Qed.

Theorem Z1_criterion {X E Y B C} (dE : Dec E) (dY : Dec Y) (dC : Dec C)
    (e : X -> E) (f : B -> X -> Y) (code : B -> C)
    (Pi : list X) (Bs : list B) (b0 : B) : (forall b, In b Bs) ->
  (exists s, asks_only Pi s /\
     forall b k, cipher k -> finds s (fun _ => reading e k (f b)) (code b)) <->
  (forall b b', code b <> code b' -> exists x y, In x Pi /\ In y Pi /\
     (place e (f b) x y /\ f b' x = f b' y \/
      place e (f b') x y /\ f b x = f b y)).
Proof.
  intro All. split.
  - intros [s [A S]] b b' N.
    destruct (pair_or_same dE dY e (f b) (f b') Pi) as [H|H]; [exact H|].
    exfalso. apply N. destruct (cipher_exists dE dY e _ _ Pi H) as [k [K R]].
    apply (finds_det s (fun x => In x Pi) _ _ _ _ A) with
      (2 := S b k K) (3 := S b' plain plain_cipher).
    intros _ x I. unfold reading, plain. now rewrite (R x I).
  - intro H.
    set (d := fun t => match find (fun b => if explains_dec dE dY (f b) t
                                            then true else false) Bs with
                       | Some b => code b | None => code b0 end).
    exists (sweep Pi d). split.
    + intros t x. unfold sweep. destruct (nth_error Pi (length t)) eqn:N; [|discriminate].
      intros [= <-]. exact (nth_error_In _ _ N).
    + intros b k K.
      assert (Eq0 : d (map (fun x => (x, reading e k (f b) x)) Pi) = code b).
      { unfold d. destruct (find _ Bs) as [b'|] eqn:F.
        - apply find_some in F as [_ F].
          destruct (explains_dec dE dY (f b') _) as [G|]; [|discriminate].
          pose proof (proj1 (explains_place dY e k (f b) (f b') Pi K) G) as G'.
          destruct (dC (code b') (code b)) as [|N]; [assumption|exfalso].
          destruct (H _ _ N) as [x [y [I [J [[[O P] Q]|[[O P] Q]]]]]];
            specialize (G' x y I J O); tauto.
        - exfalso. apply (find_none _ _ F b) in All.
          destruct (explains_dec dE dY (f b) _) as [|G]; [discriminate|].
          apply G, (proj2 (explains_place dY e k (f b) (f b) Pi K)). tauto. }
      rewrite <- Eq0. apply sweep_run.
Qed.

(* When the probes represent every input, the test is the definition itself. *)
Theorem Z1_definition {X E Y B C} (dE : Dec E) (dY : Dec Y) (dC : Dec C)
    (e : X -> E) (f : B -> X -> Y) (code : B -> C)
    (Pi : list X) (Bs : list B) (b0 : B) : (forall b, In b Bs) ->
  (forall x, exists y, In y Pi /\ e x = e y /\ forall b, f b x = f b y) ->
  (through_growth e f code <->
   (forall b, grew e (f b)) /\
   exists s, asks_only Pi s /\
     forall b k, cipher k -> finds s (fun _ => reading e k (f b)) (code b)).
Proof.
  intros All Rep. pose proof (Z1_criterion dE dY dC e f code Pi Bs b0 All) as Cr.
  split.
  - intros [G D]. split; [exact G|]. apply Cr. intros b b' N.
    destruct (pair_or_same dE dY e (f b) (f b') Pi) as [H|H]; [exact H|].
    exfalso. apply N, D. intros x y.
    destruct (Rep x) as [x' [I [Ox Fx]]], (Rep y) as [y' [J [Oy Fy]]].
    specialize (H x' y' I J). unfold place in *.
    now rewrite Ox, Oy, !Fx, !Fy.
  - intros [G S]. split; [exact G|]. intros b b' P.
    destruct (dC (code b) (code b')) as [|N]; [assumption|exfalso].
    destruct (proj1 Cr S b b' N) as [x [y [_ [_ H]]]].
    exact (splits_not_same e (f b) (f b') x y H (P x y)).
Qed.

Theorem Z1_switch {X E Y} (e : X -> E) (g : X -> Y) (port port' : Y) :
  same_place (with_switch e) (switched g port) (switched g port').
Proof.
  intros [s x] [s' y]. unfold place, with_switch, switched. cbn.
  split; intros [O N]; (split; [exact O|]); injection O as <- _; now destruct s.
Qed.

(* The environment chooses every input from Om, the system only watches. *)
Theorem Z1_unknown {X E Y B C} (dE : Dec E) (dY : Dec Y)
    (e : X -> E) (f : B -> X -> Y) (code : B -> C)
    (Om : list X) (Bs : list B) (x0 : X) : In x0 Om -> (forall b, In b Bs) ->
  (exists b b', code b <> code b') ->
  (~ exists s : Strategy unit (E * Y) C, forall b k env, cipher k ->
       (forall i, In (env i) Om) ->
       finds s (fun i _ => reading e k (f b) (env i)) (code b)) /\
  ((exists s : Strategy unit (E * Y) C, forall b env,
       (forall i, In (env i) Om) ->
       finds s (fun i _ => reading e plain (f b) (env i)) (code b)) <->
   (forall b b' x x', In x Om -> In x' Om ->
       e x = e x' -> f b x = f b' x' -> code b = code b')).
Proof.
  intros I0 All [b1 [b2 N]]. split.
  - intros [s S]. apply N.
    set (k := fun (_ : E) => swap dY (f b2 x0) (f b1 x0)).
    assert (K : cipher k) by (intros o y y'; apply swap_inj).
    apply (finds_det s (fun _ => True) _ _ _ _ (fun _ _ _ => I)) with
      (2 := S b1 plain (fun _ => x0) plain_cipher (fun _ => I0))
      (3 := S b2 k (fun _ => x0) K (fun _ => I0)).
    intros _ _ _. unfold reading, plain, k, swap.
    destruct (dY (f b2 x0) (f b2 x0)); congruence.
  - split.
    + intros [s S] b b' x x' I I' O F.
      apply (finds_det s (fun _ => True) _ _ _ _ (fun _ _ _ => Logic.I)) with
        (2 := S b (fun _ => x) (fun _ => I)) (3 := S b' (fun _ => x') (fun _ => I')).
      intros _ _ _. unfold reading, plain. congruence.
    + intro H.
      assert (D : Dec (E * Y)) by (intros p q; decide equality).
      set (look := fun r => match find (fun p => if D (reading e plain (f (fst p)) (snd p)) r
                                                 then true else false) (list_prod Bs Om) with
                            | Some p => code (fst p) | None => code b1 end).
      exists (fun t => match t with [] => Ask tt | (_, r) :: _ => Say (look r) end).
      intros b env J. exists 1. cbn. f_equal. unfold look.
      destruct (find _ _) as [[b' x]|] eqn:F.
      * apply find_some in F as [M F]. apply in_prod_iff in M as [_ M]. cbn [fst snd] in *.
        destruct (D _ _) as [R|]; [|discriminate]. unfold reading, plain in R.
        injection R as O R. exact (H _ _ _ _ M (J 0) O R).
      * exfalso. pose proof (find_none _ _ F (b, env 0) (in_prod _ _ _ _ (All b) (J 0))) as G.
        cbn [fst snd] in G. destruct (D _ _); congruence.
Qed.

(* ==== 3. C28 in its own terms ==== *)
(* All readings of the mounted heads hs: the root line, then both outputs. *)
Definition c28_old n on theta (hs : list C28.Head) (x : C28.Eval) :=
  (C28.signal n on theta C28.Root,
   map (fun h => (C28.out theta h x, C28.signal n on theta (C28.Cal h))) hs).
Definition c28_new n on theta (h : C28.Head) (x : C28.Eval) :=
  (C28.out theta h x, C28.signal n on theta (C28.Cal h)).

Theorem Z1_C28 n on V theta P t hs h :
  C28.reach n on V theta P t -> C28.heads t = hs ++ [h] ->
  let theta' := C28.flip theta (C28.site t) in
  theta' (C28.site t) <> theta (C28.site t) /\
  (forall x, c28_old n on theta' hs x = c28_old n on theta hs x) /\
  same_place (c28_old n on theta hs) (c28_new n on theta h) (c28_new n on theta' h).
Proof.
  intros R H theta'.
  assert (St : C28.site t = fst h ++ [snd h]).
  { unfold C28.site, C28.newest. now rewrite H, rev_unit. }
  destruct (C28.reach_depth _ _ _ _ _ _ R) as [L M].
  assert (Lh : length (fst h) < length (C28.site t)).
  { rewrite St, length_app. cbn. lia. }
  assert (Lo : forall g, In g hs -> length (fst g) < length (fst h)).
  { intros g I. rewrite H, map_app, length_app, Nat.add_1_r, seq_S in M.
    cbn [map] in M. apply app_inj_tail in M as [M1 M2].
    assert (J : In (length (fst g)) (seq 0 (length hs))).
    { rewrite <- M1. apply in_map_iff. now exists g. }
    apply in_seq in J. lia. }
  assert (Off : forall v, length v < length (C28.site t) -> theta' v = theta v).
  { intros v Lv. apply C28.flip_off. intros ->. lia. }
  assert (Out : forall g x, length (fst g) < length (C28.site t) ->
            C28.out theta' g x = C28.out theta g x).
  { intros g x Lg. unfold C28.out. now rewrite Off. }
  split; [|split].
  - unfold theta'. rewrite C28.flip_at. now destruct (theta (C28.site t)).
  - intro x. unfold c28_old. f_equal.
    + unfold C28.signal, C28.wired, C28.node. rewrite Off; [reflexivity|cbn; lia].
    + apply map_ext_in. intros g I. pose proof (Nat.lt_trans _ _ _ (Lo g I) Lh) as Lg.
      assert (Ln : length (fst g ++ [snd g]) < length (C28.site t)).
      { rewrite St, !length_app. cbn [length]. apply Nat.add_lt_mono_r. exact (Lo g I). }
      f_equal; [exact (Out g x Lg)|].
      unfold C28.signal, C28.wired, C28.node. now rewrite (Off _ Lg), (Off _ Ln).
  - intros x y. unfold place, c28_new. rewrite !(Out h) by exact Lh.
    split; intros [O N]; (split; [exact O|]); intro F; apply N; congruence.
Qed.

(* ==== 4. The chain: one output, no calibration ==== *)
Definition Node := C28.Node.
Definition Theta := C28.Theta.
Definition Eval := C28.Eval.
(* The wire of site v leads to v ++ [theta v]. Right sites follow the wires. *)
Fixpoint path (theta : Theta) (d : nat) : Node :=
  match d with 0 => [] | S m => path theta m ++ [theta (path theta m)] end.
Definition right (theta : Theta) (v : Node) : Prop := v = path theta (length v).
Definition node_dec : Dec Node := list_eq_dec bool_dec.

(* What a live head passes. A head on a wrong site is dead and shows false. *)
Definition Law := Theta -> Node -> Eval -> bool.
Definition wire : Law := fun theta v x => x (v ++ [theta v]).
Definition nothing : Law := fun _ _ _ => false.
Definition fixed : Law := fun _ v x => x (v ++ [false]).
Definition out (L : Law) (theta : Theta) (v : Node) (x : Eval) : bool :=
  if node_dec v (path theta (length v)) then L theta v x else false.
Definition outs (L : Law) theta (hs : list Node) (x : Eval) : list bool :=
  map (fun v => out L theta v x) hs.

(* Hidden from the system: wiring, unknown input, ciphers of the heads.
   A cipher sees the site and the readings of the older heads. *)
Record World := { wires : Theta; base : Eval;
                  key : Node -> list bool -> bool -> bool }.
(* Known: the law, which inputs the system can change, whether it sets
   their values (exact) or only flips them, whether readings are ciphered. *)
Record Rules := { law : Law; ctl : Node -> bool; exact : bool; masked : bool }.
Definition allowed (R : Rules) (w : World) : Prop :=
  if masked R then forall v, cipher (key w v) else forall v o y, key w v o y = y.

(* Inputs out of control keep the unknown value base during the whole run. *)
Definition input (R : Rules) (w : World) (s : Eval) : Eval := fun v =>
  if ctl R v then (if exact R then s v else xorb (base w v) (s v)) else base w v.
Fixpoint shown (R : Rules) (w : World) (old : list bool) (hs : list Node)
    (x : Eval) : list bool :=
  match hs with
  | [] => []
  | v :: r => let y := out (law R) (wires w) v x in
              key w v old y :: shown R w (old ++ [y]) r x
  end.

(* ---- Public history: own commands and readings only. ---- *)
Inductive Event := Shown (s : Eval) (ys : list bool) | Built (v : Node).
Definition History := list Event.
Definition sites (t : History) : list Node :=
  flat_map (fun a => match a with Built v => [v] | Shown _ _ => [] end) t.
Definition probes (t : History) : nat :=
  length (flat_map (fun a => match a with Shown _ _ => [tt] | Built _ => [] end) t).
Definition site (t : History) : Node := last (sites t) [].
(* First the root, then either end of the newest site. *)
Definition open (t : History) (v : Node) : bool :=
  match sites t with
  | [] => if node_dec v [] then true else false
  | _ => if in_dec node_dec v [site t ++ [false]; site t ++ [true]]
         then true else false
  end.
Inductive Cmd := Probe (s : Eval) | Mount (v : Node).
Definition Policy := History -> option Cmd.
(* A mount never tells whether the site is right. *)
Definition step (R : Rules) (w : World) (t : History) (a : Cmd) : option History :=
  match a with
  | Probe s => Some (t ++ [Shown s (shown R w [] (sites t) (input R w s))])
  | Mount v => if open t v then Some (t ++ [Built v]) else None
  end.
Inductive reach (R : Rules) (w : World) (P : Policy) : History -> Prop :=
| reach_start : reach R w P []
| reach_next t a u : reach R w P t -> P t = Some a ->
    step R w t a = Some u -> reach R w P u.

(* ---- Knowledge: one code in every world that fits the readings. ---- *)
Definition fits (R : Rules) (w : World) (t : History) : Prop :=
  forall t1 s ys t2, t = t1 ++ Shown s ys :: t2 ->
    ys = shown R w [] (sites t1) (input R w s).
Definition known (R : Rules) (t : History) (p : bool) : Prop :=
  forall w, allowed R w -> fits R w t -> wires w (site t) = p.

(* ---- Contract. The policy is chosen before the world. ---- *)
Definition done R w P n (t : History) : Prop :=
  reach R w P t /\ P t = None /\ length (sites t) = n /\
  Forall (right (wires w)) (sites t).
Definition guaranteed R n (P : Policy) : Prop :=
  forall w, allowed R w -> exists t, done R w P n t.

(* One turn: t after a mount, u after the next one. *)
Definition turn R w (P : Policy) (t u : History) : Prop :=
  (~ exists p, known R t p) /\
  exists s1 s2 t1 m p,
    P t = Some (Probe s1) /\ step R w t (Probe s1) = Some t1 /\
    P t1 = Some (Probe s2) /\ step R w t1 (Probe s2) = Some m /\
    known R m p /\
    P m = Some (Mount (site t ++ [p])) /\
    step R w m (Mount (site t ++ [p])) = Some u /\
    right (wires w) (site t ++ [p]) /\
    grew (outs (law R) (wires w) (sites t)) (out (law R) (wires w) (site t ++ [p])).

(* Weakest right that is enough: at every site where a code is needed
   the system can change one of the two inputs. *)
Definition covers (c : Node -> bool) (n : nat) : Prop :=
  forall v, length v + 2 <= n -> c (v ++ [false]) = true \/ c (v ++ [true]) = true.
Definition weakest (c : Node -> bool) : Rules :=
  {| law := wire; ctl := c; exact := false; masked := true |}.
Definition rewire (theta : Theta) (v : Node) (b : bool) : Theta :=
  fun u => if node_dec u v then b else theta u.

(* ---- Wires and sites ---- *)
Lemma length_path theta d : length (path theta d) = d.
Proof. induction d as [|d IH]; [reflexivity|]. cbn. rewrite length_app, IH. cbn. lia. Qed.
Lemma path_ext theta theta' d : (forall u, length u < d -> theta u = theta' u) ->
  path theta d = path theta' d.
Proof.
  induction d as [|d IH]; intro H; [reflexivity|]. cbn.
  rewrite <- IH by (intros u L; apply H; lia).
  now rewrite H by (rewrite length_path; lia).
Qed.
Lemma right_path theta d : right theta (path theta d).
Proof. unfold right. now rewrite length_path. Qed.
Lemma right_app theta v p : right theta (v ++ [p]) <-> right theta v /\ theta v = p.
Proof.
  unfold right. rewrite length_app, Nat.add_1_r. cbn [path]. split.
  - intro H. apply app_inj_tail in H as [H ->]. rewrite <- H. now split.
  - intros [H E]. now rewrite <- H, E.
Qed.
Lemma out_right L theta v x : right theta v -> out L theta v x = L theta v x.
Proof. unfold right, out. intro R. destruct (node_dec v _); [reflexivity|contradiction]. Qed.
Lemma out_dead L theta v x : ~ right theta v -> out L theta v x = false.
Proof. unfold right, out. intro R. destruct (node_dec v _); [contradiction|reflexivity]. Qed.
Lemma right_dec theta v : {right theta v} + {~ right theta v}.
Proof. apply node_dec. Qed.
Lemma longer (u : Node) (a b : bool) (v : Node) : length u < length v -> u ++ [a] <> v ++ [b].
Proof. intros L E. apply app_inj_tail in E as [-> _]. lia. Qed.
(* A shown reading ends with the newest head. *)
Lemma shown_app R w old hs v x : shown R w old (hs ++ [v]) x =
  shown R w old hs x ++ [key w v (old ++ outs (law R) (wires w) hs x) (out (law R) (wires w) v x)].
Proof.
  revert old. induction hs as [|u hs IH]; intro old; cbn.
  - now rewrite app_nil_r.
  - now rewrite IH, <- app_assoc.
Qed.
Lemma shown_ext R w w' old hs x x' :
  (forall v o y, key w v o y = key w' v o y) ->
  (forall u, In u hs -> out (law R) (wires w) u x = out (law R) (wires w') u x') ->
  shown R w old hs x = shown R w' old hs x'.
Proof.
  intros K. revert old. induction hs as [|u hs IH]; intros old H; cbn; [reflexivity|].
  rewrite (H u (or_introl eq_refl)), K. f_equal. apply IH. intros v I. apply H. now right.
Qed.

Theorem Z1_device theta v :
  ((forall x, out wire theta v x = x (v ++ [theta v])) <-> right theta v) /\
  (~ right theta v -> forall L x, out L theta v x = false) /\
  (forall R w hs x, exists y,
     shown R w [] (hs ++ [v]) x = shown R w [] hs x ++ [y]).
Proof.
  split; [split|split].
  - intro H. destruct (right_dec theta v) as [R|R]; [exact R|exfalso].
    specialize (H (fun _ => true)). rewrite out_dead in H by exact R. discriminate.
  - intros R x. now rewrite out_right.
  - intros R L x. now apply out_dead.
  - intros R w hs x. eexists. apply shown_app.
Qed.

(* The definition of section 1 holds at every turn of the chain. *)
Lemma rewire_at theta v b : rewire theta v b v = b.
Proof. unfold rewire. destruct (node_dec v v); congruence. Qed.
Lemma rewire_off theta v b u : u <> v -> rewire theta v b u = theta u.
Proof. unfold rewire. destruct (node_dec u v); congruence. Qed.
Lemma out_agree L theta theta' u x x' :
  (forall z, length z < length u -> theta z = theta' z) ->
  L theta u x = L theta' u x' -> out L theta u x = out L theta' u x'.
Proof.
  intros H E. unfold out. rewrite (path_ext _ _ _ H). now destruct (node_dec u _).
Qed.
Lemma out_rewire theta v b u x : length u < length v ->
  out wire (rewire theta v b) u x = out wire theta u x.
Proof.
  intro L. assert (O : forall z, length z <= length u -> rewire theta v b z = theta z).
  { intros z Lz. apply rewire_off. intros ->. lia. }
  apply out_agree; [intros z Lz; apply O; lia|]. unfold wire. now rewrite O.
Qed.
Lemma right_rewire theta v b : right theta v -> right (rewire theta v b) v.
Proof.
  unfold right. intro R. rewrite R at 1. apply path_ext.
  intros u L. symmetry. apply rewire_off. intros ->. lia.
Qed.
Definition only (v : Node) : Eval := fun u => if node_dec u v then true else false.
Lemma only_at v : only v v = true.
Proof. unfold only. destruct (node_dec v v); congruence. Qed.
Lemma only_off v u : u <> v -> only v u = false.
Proof. unfold only. destruct (node_dec u v); congruence. Qed.
(* Older heads do not notice an input next to a deeper site. *)
Lemma outs_only theta v b hs : Forall (fun u => length u < length v) hs ->
  outs wire theta hs (fun _ => false) = outs wire theta hs (only (v ++ [b])).
Proof.
  intro F. apply map_ext_in. intros u I. rewrite Forall_forall in F.
  apply out_agree; [reflexivity|]. unfold wire. symmetry. apply only_off, longer. now apply F.
Qed.
Lemma grew_wire theta v hs : right theta v ->
  Forall (fun u => length u < length v) hs -> grew (outs wire theta hs) (out wire theta v).
Proof.
  intros R F. exists (fun _ => false), (only (v ++ [theta v])). split.
  - now apply outs_only.
  - rewrite !out_right by exact R. unfold wire. now rewrite only_at.
Qed.

Theorem Z1_wire theta v hs :
  right theta v -> Forall (fun u => length u < length v) hs ->
  let f := fun b => out wire (rewire theta v b) v in
  (forall b x, outs wire (rewire theta v b) hs x = outs wire theta hs x) /\
  through_growth (outs wire theta hs) f (fun b => v ++ [b]).
Proof.
  intros R F f. rewrite Forall_forall in F.
  assert (O : forall b x, outs wire (rewire theta v b) hs x = outs wire theta hs x).
  { intros b x. apply map_ext_in. intros u I. now apply out_rewire, F. }
  split; [exact O|]. rewrite <- Forall_forall in F.
  assert (V : forall b x, f b x = x (v ++ [b])).
  { intros b x. unfold f. rewrite out_right by now apply right_rewire.
    unfold wire. now rewrite rewire_at. }
  split.
  - intro b. exists (fun _ => false), (only (v ++ [b])). split; [now apply outs_only|].
    now rewrite !V, only_at.
  - intros b b' H. destruct (H (fun _ => false) (only (v ++ [b]))) as [H1 _].
    destruct (node_dec (v ++ [b']) (v ++ [b])) as [E|E]; [now symmetry|exfalso].
    destruct H1 as [_ N].
    + split; [now apply outs_only|]. now rewrite !V, only_at.
    + apply N. now rewrite !V, only_off.
Qed.

(* ---- Histories ---- *)
Lemma sites_app t u : sites (t ++ u) = sites t ++ sites u.
Proof. apply flat_map_app. Qed.
Lemma sites_shown t s ys : sites (t ++ [Shown s ys]) = sites t.
Proof. rewrite sites_app. apply app_nil_r. Qed.
Lemma sites_built t v : sites (t ++ [Built v]) = sites t ++ [v].
Proof. apply sites_app. Qed.
Lemma site_shown t s ys : site (t ++ [Shown s ys]) = site t.
Proof. unfold site. now rewrite sites_shown. Qed.
Lemma site_built t v : site (t ++ [Built v]) = v.
Proof. unfold site. rewrite sites_built. apply last_last. Qed.
Lemma fits_nil R w : fits R w [].
Proof. intros t1 s ys t2 E. now destruct t1. Qed.
Lemma fits_prefix R w t u : fits R w (t ++ u) -> fits R w t.
Proof. intros F t1 s ys t2 ->. apply (F t1 s ys (t2 ++ u)). now rewrite <- app_assoc. Qed.
Lemma fits_built R w t v : fits R w t -> fits R w (t ++ [Built v]).
Proof.
  intros F t1 s ys t2 E. destruct t2 as [|a t2 _] using rev_ind.
  - apply app_inj_tail in E as [_ E]. discriminate.
  - rewrite app_comm_cons, app_assoc in E. apply app_inj_tail in E as [E _]. exact (F _ _ _ _ E).
Qed.
Lemma fits_shown R w t s ys : fits R w (t ++ [Shown s ys]) <->
  fits R w t /\ ys = shown R w [] (sites t) (input R w s).
Proof.
  split.
  - intro F. split; [exact (fits_prefix _ _ _ _ F)|exact (F t s ys [] eq_refl)].
  - intros [F E] t1 s' ys' t2 H. destruct t2 as [|a t2 _] using rev_ind.
    + apply app_inj_tail in H as [<- [= <- <-]]. exact E.
    + rewrite app_comm_cons, app_assoc in H. apply app_inj_tail in H as [H _]. exact (F _ _ _ _ H).
Qed.
Lemma step_shape R w t a u : step R w t a = Some u -> exists e, u = t ++ [e].
Proof.
  destruct a as [s|v]; cbn; [|destruct (open t v); [|discriminate]]; intros [= <-]; eauto.
Qed.
Lemma reach_fits R w P t : reach R w P t -> fits R w t.
Proof.
  induction 1 as [|t a u H IH A S]; [apply fits_nil|]. destruct a as [s|v]; cbn in S.
  - injection S as <-. now apply fits_shown.
  - destruct (open t v); [|discriminate]. injection S as <-. now apply fits_built.
Qed.

Theorem Z1_posterior R w w' P t : reach R w P t ->
  (reach R w' P t <-> fits R w' t).
Proof.
  intro H. split; [apply reach_fits|]. induction H as [|t a u H IH A S]; intro F.
  - apply reach_start.
  - destruct (step_shape _ _ _ _ _ S) as [e E]. subst u.
    apply (reach_next _ _ _ t a); [apply IH; exact (fits_prefix _ _ _ _ F)|exact A|].
    destruct a as [s|v]; cbn in S |- *; [|exact S].
    injection S as S. apply app_inj_tail in S as [_ <-].
    now rewrite <- (proj2 (proj1 (fits_shown _ _ _ _ _) F)).
Qed.

Lemma through R w P t e r u : reach R w P u -> u = t ++ e :: r ->
  reach R w P t /\ exists a, P t = Some a /\ step R w t a = Some (t ++ [e]).
Proof.
  intro H. revert r. induction H as [|v a u H IH A S]; intros r E; [now destruct t|].
  destruct (step_shape _ _ _ _ _ S) as [e' ->]. destruct r as [|c r _] using rev_ind.
  - apply app_inj_tail in E as [-> ->]. eauto.
  - rewrite app_comm_cons, app_assoc in E. apply app_inj_tail in E as [E _]. exact (IH _ E).
Qed.
Lemma extends R w P t u : reach R w P t -> reach R w P u -> P u = None ->
  exists r, u = t ++ r.
Proof.
  intros H U N. induction H as [|t a v H IH A S]; [now exists u|].
  destruct IH as [[|e r] E]; [rewrite app_nil_r in E; congruence|].
  destruct (through _ _ _ _ _ _ _ U E) as [_ [a' [A' S']]].
  assert (v = t ++ [e]) as -> by congruence. exists r. now rewrite <- app_assoc.
Qed.
Lemma open_next t v : sites t <> [] -> open t v = true -> exists p, v = site t ++ [p].
Proof.
  unfold open. destruct (sites t); [contradiction|]. intros _.
  destruct (in_dec _ _ _) as [[<-|[<-|[]]]|]; [eauto|eauto|discriminate].
Qed.
Lemma mount_known R n P w t v :
  guaranteed R n P -> allowed R w -> reach R w P t -> P t = Some (Mount v) ->
  open t v = true /\ right (wires w) v.
Proof.
  intros G Al H A. destruct (G w Al) as [u [U [N [_ F]]]].
  destruct (extends _ _ _ _ _ H U N) as [[|e r] E]; [rewrite app_nil_r in E; congruence|].
  destruct (through _ _ _ _ _ _ _ U E) as [_ [a [A' S]]].
  assert (a = Mount v) as -> by congruence. cbn in S.
  destruct (open t v); [|discriminate]. split; [reflexivity|].
  injection S as S. apply app_inj_tail in S as [_ <-]. rewrite Forall_forall in F. apply F.
  rewrite E, sites_app. apply in_or_app. right. now left.
Qed.

Theorem Z1_knowledge R n P w t v :
  guaranteed R n P -> allowed R w -> reach R w P t -> sites t <> [] ->
  P t = Some (Mount v) -> exists p, v = site t ++ [p] /\ known R t p.
Proof.
  intros G Al H N A. destruct (mount_known _ _ _ _ _ _ G Al H A) as [O _].
  destruct (open_next _ _ N O) as [p ->]. exists p. split; [reflexivity|].
  intros w' Al' F. apply (Z1_posterior R w w' P t H) in F.
  destruct (mount_known _ _ _ _ _ _ G Al' F A) as [_ Rt]. now apply right_app in Rt.
Qed.

(* ---- The reference policy: read, change one input, read, mount. ---- *)
Definition target (c : Node -> bool) (v : Node) : bool := negb (c (v ++ [false])).
Definition zero : Eval := fun _ => false.
Definition decode (q : bool) (a b : list bool) : bool :=
  if Bool.eqb (last a false) (last b false) then negb q else q.
Definition prober (c : Node -> bool) (n : nat) : Policy := fun t =>
  if n <=? length (sites t) then None else
  match rev t with
  | [] => Some (Mount [])
  | Built _ :: _ => Some (Probe zero)
  | Shown _ b :: Shown _ a :: _ =>
      Some (Mount (site t ++ [decode (target c (site t)) a b]))
  | Shown _ _ :: _ => Some (Probe (only (site t ++ [target c (site t)])))
  end.
Definition ask R w (t : History) (s : Eval) : History :=
  t ++ [Shown s (shown R w [] (sites t) (input R w s))].
Definition asked c w (t : History) : History :=
  ask (weakest c) w (ask (weakest c) w t zero) (only (site t ++ [target c (site t)])).
(* The history with S j right heads. *)
Fixpoint hist (c : Node -> bool) (w : World) (j : nat) : History :=
  match j with
  | 0 => [Built []]
  | S i => asked c w (hist c w i) ++ [Built (path (wires w) (S i))]
  end.
Lemma sites_ask R w t s : sites (ask R w t s) = sites t.
Proof. apply sites_shown. Qed.
Lemma site_ask R w t s : site (ask R w t s) = site t.
Proof. apply site_shown. Qed.
Lemma sites_hist c w j : sites (hist c w j) = map (path (wires w)) (seq 0 (S j)).
Proof.
  induction j as [|j IH]; [reflexivity|]. cbn [hist]. unfold asked.
  rewrite sites_built, !sites_ask, IH, (seq_S (S j)). symmetry. apply map_app.
Qed.
Lemma site_hist c w j : site (hist c w j) = path (wires w) j.
Proof. destruct j; [reflexivity|]. apply site_built. Qed.
Lemma sites_split c w j : exists hs, sites (hist c w j) = hs ++ [path (wires w) j] /\
  Forall (fun u => length u < j) hs.
Proof.
  exists (map (path (wires w)) (seq 0 j)). split.
  - rewrite sites_hist, seq_S. apply map_app.
  - apply Forall_forall. intros u I. apply in_map_iff in I as [d [<- I]].
    apply in_seq in I. rewrite length_path. lia.
Qed.
Lemma hist_last c w j : exists t, hist c w j = t ++ [Built (path (wires w) j)].
Proof. destruct j; [now exists []|]. eexists. reflexivity. Qed.

(* Two readings decide where the wire leads, in every world and cipher. *)
Lemma probe_tells c w hs v q s0 :
  allowed (weakest c) w -> right (wires w) v ->
  Forall (fun u => length u < length v) hs -> c (v ++ [q]) = true ->
  s0 = zero ->
  decode q (shown (weakest c) w [] (hs ++ [v]) (input (weakest c) w s0))
           (shown (weakest c) w [] (hs ++ [v]) (input (weakest c) w (only (v ++ [q]))))
  = wires w v.
Proof.
  intros Al R F C ->. set (x := input (weakest c) w zero).
  set (y := input (weakest c) w (only (v ++ [q]))).
  assert (Same : forall u, u <> v ++ [q] -> x u = y u).
  { intros u N. unfold x, y, input. cbn. rewrite only_off by exact N. reflexivity. }
  assert (Diff : y (v ++ [q]) = negb (x (v ++ [q]))).
  { unfold x, y, input. cbn. rewrite C, only_at. unfold zero. now destruct (base w _). }
  assert (Old : outs wire (wires w) hs x = outs wire (wires w) hs y).
  { apply map_ext_in. intros u I. rewrite Forall_forall in F.
    apply out_agree; [reflexivity|]. unfold wire. apply Same, longer. now apply F. }
  unfold decode. rewrite !shown_app, !last_last. cbn [law weakest].
  rewrite <- Old, !out_right by exact R. unfold wire. cbn [app].
  destruct (Bool.bool_dec (wires w v) q) as [E|E].
  - rewrite E, Diff. destruct (Bool.eqb _ _) eqn:B; [|reflexivity].
    apply eqb_prop in B. apply (Al v) in B. now destruct (x (v ++ [q])).
  - rewrite (Same (v ++ [wires w v])).
    + rewrite Bool.eqb_reflx. now destruct (wires w v), q.
    + intro H. apply app_inj_tail in H as [_ H]. contradiction.
Qed.
Lemma target_ok c n v : covers c n -> length v + 2 <= n -> c (v ++ [target c v]) = true.
Proof.
  intros H L. unfold target. destruct (c (v ++ [false])) eqn:C; [exact C|].
  destruct (H v L); [congruence|assumption].
Qed.
(* In every world that fits the history the mounted heads are right. *)
Lemma hist_path c n w w' j : covers c n -> S j <= n ->
  allowed (weakest c) w -> allowed (weakest c) w' ->
  fits (weakest c) w' (hist c w j) -> path (wires w') j = path (wires w) j.
Proof.
  intros Cv L Al Al'. induction j as [|j IH]; intro F; [reflexivity|].
  cbn [hist] in F. apply fits_prefix in F.
  unfold asked, ask in F. apply fits_shown in F as [F F2].
  apply fits_shown in F as [F F1]. specialize (IH ltac:(lia) F).
  cbn [path]. rewrite IH. do 2 f_equal.
  destruct (sites_split c w j) as [hs [E Sh]].
  rewrite sites_shown in F2. rewrite site_hist, E in *.
  assert (Cq : c (path (wires w) j ++ [target c (path (wires w) j)]) = true).
  { apply (target_ok c n); [exact Cv|]. rewrite length_path. lia. }
  assert (Sh' : Forall (fun u => length u < length (path (wires w) j)) hs)
    by now rewrite length_path.
  rewrite <- (probe_tells c w hs _ _ zero Al (right_path _ _) Sh' Cq eq_refl).
  assert (Rt : right (wires w') (path (wires w) j)) by (rewrite <- IH; apply right_path).
  exact (eq_trans (eq_sym (probe_tells c w' hs _ _ zero Al' Rt Sh' Cq eq_refl))
           (f_equal2 (decode _) (eq_sym F1) (eq_sym F2))).
Qed.
(* The two readings of the turn give the code in every fitting world. *)
Lemma asked_known c n w j : covers c n -> S (S j) <= n -> allowed (weakest c) w ->
  known (weakest c) (asked c w (hist c w j)) (wires w (path (wires w) j)).
Proof.
  intros Cv L Al w' Al' F.
  assert (P : path (wires w') (S j) = path (wires w) (S j)).
  { apply (hist_path c n); auto. cbn [hist]. now apply fits_built. }
  unfold asked. rewrite !site_ask, site_hist. cbn [path] in P.
  apply app_inj_tail in P as [P1 P2]. now rewrite P1 in P2.
Qed.
Lemma fits_rewire c w j b : fits (weakest c) w (hist c w j) ->
  fits (weakest c) {| wires := rewire (wires w) (path (wires w) j) b;
                      base := base w; key := key w |} (hist c w j).
Proof.
  set (w2 := {| wires := _; base := _; key := _ |}). intros F.
  assert (G : forall i, i <= j -> fits (weakest c) w2 (hist c w i)).
  { induction i as [|i IH]; intro L.
    - apply (fits_built _ _ []), fits_nil.
    - cbn [hist]. apply fits_built. unfold asked.
      assert (Sm : forall x, shown (weakest c) w [] (sites (hist c w i)) x =
                             shown (weakest c) w2 [] (sites (hist c w i)) x).
      { intro x. apply shown_ext; [reflexivity|]. intros u I. symmetry. cbn [law weakest wires w2].
        apply out_rewire. rewrite length_path, sites_hist in *.
        apply in_map_iff in I as [d [<- I]]. apply in_seq in I. rewrite length_path. lia. }
      apply fits_shown. rewrite sites_ask. split; [|apply Sm].
      apply fits_shown. split; [apply IH; lia|apply Sm]. }
  now apply G.
Qed.
Lemma hist_unknown c w j : allowed (weakest c) w -> fits (weakest c) w (hist c w j) ->
  ~ exists p, known (weakest c) (hist c w j) p.
Proof.
  intros Al F [p K]. pose proof (K w Al F) as K1.
  specialize (K {| wires := rewire (wires w) (path (wires w) j) (negb p);
                   base := base w; key := key w |} Al (fits_rewire c w j (negb p) F)).
  cbn [wires] in K. rewrite site_hist, rewire_at in K. now destruct p.
Qed.
Lemma length_sites_hist c w j : length (sites (hist c w j)) = S j.
Proof. now rewrite sites_hist, length_map, length_seq. Qed.
Lemma open_path t theta d : sites t <> [] -> site t = path theta d ->
  open t (path theta (S d)) = true.
Proof.
  intros N E. unfold open. destruct (sites t); [contradiction|]. rewrite E.
  destruct (in_dec _ _ _) as [|H]; [reflexivity|exfalso]. apply H. cbn [path].
  destruct (theta (path theta d)); [right; left|left]; reflexivity.
Qed.
Lemma prober_turn c n w j : covers c n -> S (S j) <= n -> allowed (weakest c) w ->
  fits (weakest c) w (hist c w j) ->
  turn (weakest c) w (prober c n) (hist c w j) (hist c w (S j)).
Proof.
  intros Cv L Al F. split; [now apply hist_unknown|].
  set (t := hist c w j). set (v := path (wires w) j).
  assert (Es : site t = v) by apply site_hist.
  assert (Ln : (n <=? length (sites t)) = false).
  { apply Nat.leb_gt. unfold t. rewrite length_sites_hist. lia. }
  assert (Ne : sites t <> []).
  { intro N. pose proof (length_sites_hist c w j) as H. fold t in H. now rewrite N in H. }
  exists zero, (only (v ++ [target c v])), (ask (weakest c) w t zero),
    (asked c w t), (wires w v).
  assert (Dec : decode (target c v)
      (shown (weakest c) w [] (sites t) (input (weakest c) w zero))
      (shown (weakest c) w [] (sites t) (input (weakest c) w (only (v ++ [target c v]))))
      = wires w v).
  { destruct (sites_split c w j) as [hs [E Sh]]. fold t v in E. rewrite E.
    apply probe_tells; auto; [apply right_path| |].
    - unfold v. now rewrite length_path.
    - apply (target_ok c n); [exact Cv|]. unfold v. rewrite length_path. lia. }
  rewrite Es. split; [|split; [|split; [|split; [|split; [|split; [|split; [|split]]]]]]].
  - unfold prober. rewrite Ln. destruct (hist_last c w j) as [r E]. fold t in E.
    now rewrite E, rev_unit.
  - reflexivity.
  - unfold prober. rewrite sites_ask, Ln, site_ask, Es. unfold ask. rewrite rev_unit.
    destruct (hist_last c w j) as [r E]. fold t in E. now rewrite E, rev_unit.
  - unfold asked. now rewrite Es.
  - now apply (asked_known c n).
  - unfold prober, asked. rewrite !sites_ask, Ln, !site_ask, Es. unfold ask at 1.
    rewrite rev_unit. unfold ask at 1. rewrite rev_unit, sites_ask. now rewrite Dec.
  - cbn [step]. rewrite (open_path _ (wires w) j); [reflexivity| |].
    + unfold asked. now rewrite !sites_ask.
    + unfold asked. now rewrite !site_ask.
  - apply (right_path (wires w) (S j)).
  - apply grew_wire; [apply (right_path (wires w) (S j))|].
    unfold t. rewrite sites_hist. apply Forall_forall. intros u I.
    apply in_map_iff in I as [d [<- I]]. apply in_seq in I.
    change (v ++ [wires w v]) with (path (wires w) (S j)). rewrite !length_path. lia.
Qed.
Lemma turn_reach R w P t u : reach R w P t -> turn R w P t u -> reach R w P u.
Proof.
  intros H [_ [s1 [s2 [t1 [m [p [A [S1 [B [S2 [_ [C [S3 _]]]]]]]]]]]]].
  apply (reach_next _ _ _ m (Mount (site t ++ [p]))); [|exact C|exact S3].
  apply (reach_next _ _ _ t1 (Probe s2)); [|exact B|exact S2].
  exact (reach_next _ _ _ t (Probe s1) _ H A S1).
Qed.
Lemma prober_reach c n w j : covers c n -> S j <= n -> allowed (weakest c) w ->
  reach (weakest c) w (prober c n) (hist c w j).
Proof.
  intros Cv L Al. induction j as [|j IH].
  - apply (reach_next _ _ _ [] (Mount [])); [apply reach_start| |reflexivity].
    unfold prober. cbn. destruct n; [lia|reflexivity].
  - assert (H := IH ltac:(lia)). apply (turn_reach _ _ _ _ _ H).
    apply prober_turn; auto. exact (reach_fits _ _ _ _ H).
Qed.
Lemma probes_app t u : probes (t ++ u) = probes t + probes u.
Proof. unfold probes. now rewrite flat_map_app, length_app. Qed.
Lemma probes_hist c w j : probes (hist c w j) = 2 * j.
Proof.
  induction j as [|j IH]; [reflexivity|]. cbn [hist]. unfold asked, ask.
  rewrite !probes_app, IH. cbn. lia.
Qed.
Lemma prober_done c n w : 1 <= n -> covers c n -> allowed (weakest c) w ->
  done (weakest c) w (prober c n) n (hist c w (n - 1)).
Proof.
  intros L Cv Al. assert (Len : length (sites (hist c w (n - 1))) = n)
    by (rewrite length_sites_hist; lia).
  split; [apply prober_reach; auto; lia|]. split; [|split; [exact Len|]].
  - unfold prober. now rewrite Len, Nat.leb_refl.
  - rewrite sites_hist. apply Forall_forall. intros u I.
    apply in_map_iff in I as [d [<- _]]. apply right_path.
Qed.

Theorem Z1_cycle c n : 1 <= n -> covers c n ->
  exists P : Policy, forall w, allowed (weakest c) w -> exists h : nat -> History,
    P [] = Some (Mount []) /\ h 1 = [Built []] /\
    grew (outs wire (wires w) []) (out wire (wires w) []) /\
    (forall i, 1 <= i < n -> turn (weakest c) w P (h i) (h (S i))) /\
    done (weakest c) w P n (h n) /\ probes (h n) = 2 * (n - 1).
Proof.
  intros L Cv. exists (prober c n). intros w Al. exists (fun i => hist c w (i - 1)).
  split; [unfold prober; cbn; destruct n; [lia|reflexivity]|]. split; [reflexivity|].
  split; [apply (grew_wire (wires w) [] []); [reflexivity|constructor]|].
  split; [|split; [now apply prober_done|apply probes_hist]].
  intros i [I1 I2]. replace (S i - 1) with (S (i - 1)) by lia.
  apply prober_turn; auto; [lia|].
  apply (reach_fits _ _ (prober c n)), prober_reach; auto; lia.
Qed.

(* ---- Sites are mounted one level deeper each time. ---- *)
Definition level (v : Node) : nat := length v.
Lemma levels_last (l : list Node) a :
  map level (l ++ [a]) = seq 0 (length (l ++ [a])) ->
  level a = length l /\ map level l = seq 0 (length l).
Proof.
  rewrite map_app, length_app, Nat.add_1_r, seq_S. intro H.
  apply app_inj_tail in H as [H1 H2]. split; [exact H2|exact H1].
Qed.
Lemma site_last t l a : sites t = l ++ [a] -> site t = a.
Proof. intro E. unfold site. rewrite E. apply last_last. Qed.
Lemma reach_levels R w P t : reach R w P t ->
  map level (sites t) = seq 0 (length (sites t)).
Proof.
  induction 1 as [|t a u H IH A S]; [reflexivity|]. destruct a as [s|v]; cbn in S.
  - injection S as <-. now rewrite sites_shown.
  - destruct (open t v) eqn:O; [|discriminate]. injection S as <-.
    assert (Lv : level v = length (sites t)).
    { destruct (sites t) as [|z l] eqn:E.
      - unfold open in O. rewrite E in O.
        destruct (node_dec v []) as [->|]; [reflexivity|discriminate].
      - assert (N : sites t <> []) by congruence. rewrite <- E in IH |- *.
        destruct (open_next _ _ N O) as [p ->]. destruct (exists_last N) as [l' [a X]].
        rewrite (site_last _ _ _ X). rewrite X in IH |- *.
        apply levels_last in IH as [IH _]. unfold level in *. rewrite !length_app, IH.
        reflexivity. }
    rewrite sites_built, map_app, length_app, IH, Nat.add_1_r, seq_S. cbn [map].
    now rewrite Lv.
Qed.
Lemma site_level R w P t : reach R w P t -> sites t <> [] ->
  length (sites t) = S (level (site t)) /\
  forall u, In u (sites t) -> level u <= level (site t).
Proof.
  intros H N. pose proof (reach_levels _ _ _ _ H) as M.
  destruct (exists_last N) as [l [a E]]. rewrite (site_last _ _ _ E). rewrite E in *.
  apply levels_last in M as [M2 M1].
  split; [rewrite length_app, M2; cbn; lia|]. intros u I.
  apply in_app_or in I as [I|[->|[]]]; [|lia].
  apply (in_map level) in I. rewrite M1 in I. apply in_seq in I. lia.
Qed.
Lemma in_sites t v : In v (sites t) -> exists t0 r, t = t0 ++ Built v :: r.
Proof.
  induction t as [|a t IH]; [intros []|]. destruct a as [s ys|u]; cbn.
  - intro I. destruct (IH I) as [t0 [r ->]]. now exists (Shown s ys :: t0), r.
  - intros [->|I]; [now exists [], t|]. destruct (IH I) as [t0 [r ->]].
    now exists (Built u :: t0), r.
Qed.
(* Two worlds that differ only in the code at v and look the same until the
   next mount: nobody guarantees that mount. *)
Lemma blocked R n P w w' v : guaranteed R n P -> allowed R w -> allowed R w' ->
  length v + 2 <= n -> right (wires w) v -> wires w v <> wires w' v ->
  (forall u o y, key w u o y = key w' u o y) ->
  (forall u s, length u <= length v ->
     out (law R) (wires w) u (input R w s) = out (law R) (wires w') u (input R w' s)) ->
  False.
Proof.
  intros G Al Al' L Rv N K Sm. destruct (G w Al) as [t [H [_ [Len F]]]].
  assert (I : In (S (length v)) (map level (sites t))).
  { rewrite (reach_levels _ _ _ _ H), Len. apply in_seq. lia. }
  apply in_map_iff in I as [z [Lz I]]. apply in_sites in I as [t0 [r E]].
  destruct (through _ _ _ _ _ _ _ H E) as [H0 [a [A S]]].
  assert (Am : a = Mount z).
  { destruct a as [s|z']; cbn in S; [injection S as S; now apply app_inv_head in S|].
    destruct (open t0 z'); [|discriminate]. injection S as S.
    apply app_inv_head in S. congruence. }
  subst a.
  assert (Ne : sites t0 <> []).
  { intro N0. cbn in S. unfold open in S. rewrite N0 in S.
    destruct (node_dec z []) as [->|]; [discriminate Lz|discriminate S]. }
  destruct (Z1_knowledge R n P w t0 z G Al H0 Ne A) as [p [-> Kn]].
  assert (Rz : right (wires w) (site t0 ++ [p])).
  { rewrite Forall_forall in F. apply F. rewrite E, sites_app. apply in_or_app.
    right. now left. }
  assert (Sv : site t0 = v).
  { apply right_app in Rz as [Rz _]. unfold level in Lz. rewrite length_app in Lz. cbn in Lz.
    unfold right in Rz, Rv. rewrite Rz, Rv. f_equal. lia. }
  destruct (site_level _ _ _ _ H0 Ne) as [_ Lv]. rewrite Sv in Lv.
  pose proof (Kn w Al (reach_fits _ _ _ _ H0)) as K1.
  apply N. rewrite <- Sv, K1. symmetry. apply Kn; [exact Al'|].
  intros t1 s ys t2 E0. rewrite (reach_fits _ _ _ _ H0 _ _ _ _ E0).
  apply shown_ext; [exact K|]. intros u I. apply Sm, Lv.
  rewrite E0, sites_app. apply in_or_app. now left.
Qed.
Definition toward (v : Node) (b : bool) : Theta := fun u =>
  if node_dec u v then b else nth (length u) v false.
Lemma toward_path v b d : d <= length v -> path (toward v b) d = firstn d v.
Proof.
  induction d as [|d IH]; intro L; [reflexivity|]. cbn [path]. rewrite IH by lia.
  unfold toward. destruct (node_dec (firstn d v) v) as [E|_].
  - apply (f_equal (@length bool)) in E. rewrite length_firstn in E. lia.
  - rewrite length_firstn, Nat.min_l by lia. clear IH. revert d L.
    induction v as [|a v IHv]; intros d L; [cbn in L; lia|].
    destruct d as [|d]; [reflexivity|]. cbn. f_equal. apply IHv. cbn in L. lia.
Qed.
Definition still (theta : Theta) : World :=
  {| wires := theta; base := zero; key := fun _ _ y => y |}.
Lemma still_allowed R theta : allowed R (still theta).
Proof. unfold allowed. destruct (masked R); [intros v o y y' H; exact H|reflexivity]. Qed.
Lemma guaranteed_covers c n e m P :
  guaranteed {| law := wire; ctl := c; exact := e; masked := m |} n P -> covers c n.
Proof.
  intros G v L. destruct (c (v ++ [false])) eqn:C0; [now left|].
  destruct (c (v ++ [true])) eqn:C1; [now right|exfalso].
  assert (At : forall b, toward v b v = b).
  { intro b. unfold toward. destruct (node_dec v v); congruence. }
  apply (blocked _ _ _ (still (toward v false)) (still (toward v true)) v G);
    [apply still_allowed|apply still_allowed|exact L| | |reflexivity|].
  - unfold right. cbn [wires still]. now rewrite toward_path, firstn_all by lia.
  - cbn [wires still]. now rewrite !At.
  - intros u s Lu. cbn [law wires still]. apply out_agree.
    + intros z Lz. unfold toward. destruct (node_dec z v) as [->|]; [lia|reflexivity].
    + unfold wire. destruct (node_dec u v) as [->|Nu].
      * rewrite !At. unfold input. cbn. now rewrite C0, C1.
      * unfold toward. now destruct (node_dec u v).
Qed.

Theorem Z1_access c n :
  ((exists P, guaranteed (weakest c) n P) <-> covers c n) /\
  (forall e m P,
     guaranteed {| law := wire; ctl := c; exact := e; masked := m |} n P ->
     covers c n).
Proof.
  split; [split|].
  - intros [P G]. exact (guaranteed_covers c n false true P G).
  - intro Cv. destruct n as [|n].
    + exists (fun _ => None). intros w _. exists []. now repeat split; try constructor.
    + exists (prober c (S n)). intros w Al. eexists. apply prober_done; auto. lia.
  - intros e m P. apply guaranteed_covers.
Qed.

(* ==== 5. Control interventions ==== *)
(* A policy that knows the wiring in advance and never probes. *)
Definition lucky (theta : Theta) (n : nat) : Policy := fun t =>
  if n <=? length (sites t) then None else Some (Mount (path theta (length (sites t)))).
Definition mounted (theta : Theta) (d : nat) : History := map Built (map (path theta) (seq 0 d)).
Lemma sites_mounted theta d : sites (mounted theta d) = map (path theta) (seq 0 d).
Proof.
  unfold mounted, sites. induction (map (path theta) (seq 0 d)) as [|v l IH]; [reflexivity|].
  cbn. now rewrite IH.
Qed.
Lemma mounted_S theta d : mounted theta (S d) = mounted theta d ++ [Built (path theta d)].
Proof. unfold mounted. now rewrite seq_S, !map_app. Qed.
Lemma lucky_reach R w theta n d : d <= n -> reach R w (lucky theta n) (mounted theta d).
Proof.
  induction d as [|d IH]; intro L; [apply reach_start|].
  assert (Len : length (sites (mounted theta d)) = d)
    by now rewrite sites_mounted, length_map, length_seq.
  apply (reach_next _ _ _ (mounted theta d) (Mount (path theta d))); [apply IH; lia| |].
  - unfold lucky. rewrite Len. now rewrite (proj2 (Nat.leb_gt n d)) by lia.
  - cbn [step]. rewrite mounted_S. destruct d as [|d]; [reflexivity|].
    rewrite open_path; [reflexivity| |].
    + intro N. now rewrite N in Len.
    + rewrite mounted_S. apply site_built.
Qed.

Theorem Z1_controls n : 2 <= n ->
  (* nothing changed *)
  (exists P, guaranteed (weakest (fun _ => true)) n P) /\
  (* growth removed *)
  ((forall theta hs v, ~ grew (outs nothing theta hs) (out nothing theta v)) /\
   forall c e m P,
     ~ guaranteed {| law := nothing; ctl := c; exact := e; masked := m |} n P) /\
  (* growth kept, its place fixed *)
  ((forall theta hs v, right theta v -> Forall (fun u => length u < length v) hs ->
      grew (outs fixed theta hs) (out fixed theta v)) /\
   forall c e m P,
     ~ guaranteed {| law := fixed; ctl := c; exact := e; masked := m |} n P) /\
  (* growth kept, input unknown *)
  (forall e m P,
     ~ guaranteed {| law := wire; ctl := fun _ => false; exact := e; masked := m |} n P) /\
  (* with the order of quantifiers reversed there is always a lucky policy *)
  (forall R theta, exists P, forall w, (forall v, wires w v = theta v) ->
     exists t, done R w P n t /\ probes t = 0).
Proof.
  intro L. split; [|split; [|split; [|split]]].
  - apply (proj2 (proj1 (Z1_access (fun _ => true) n))). intros v _. now left.
  - split.
    + intros theta hs v [x [y [_ N]]]. apply N. unfold out, nothing. now destruct (node_dec v _).
    + intros c e m P G.
      apply (blocked _ _ _ (still (fun _ => false)) (still (fun _ => true)) [] G);
        [apply still_allowed|apply still_allowed|exact L|reflexivity|discriminate|reflexivity|].
      intros u s _. cbn [law]. unfold out, nothing. now destruct (node_dec u _), (node_dec u _).
  - split.
    + intros theta hs v R F. exists (fun _ => false), (only (v ++ [false])). split.
      * apply map_ext_in. intros u I. rewrite Forall_forall in F.
        apply out_agree; [reflexivity|]. unfold fixed. symmetry. apply only_off, longer. now apply F.
      * rewrite !out_right by exact R. unfold fixed. now rewrite only_at.
    + intros c e m P G.
      apply (blocked _ _ _ (still (fun _ => false)) (still (fun _ => true)) [] G);
        [apply still_allowed|apply still_allowed|exact L|reflexivity|discriminate|reflexivity|].
      intros u s Lu. cbn [law]. apply out_agree; [intros z Lz; cbn in Lu; lia|reflexivity].
  - intros e m P G. apply guaranteed_covers in G. destruct (G [] L); discriminate.
  - intros R theta. exists (lucky theta n). intros w E. exists (mounted theta n).
    assert (Len : length (sites (mounted theta n)) = n)
      by now rewrite sites_mounted, length_map, length_seq.
    split; [split; [now apply lucky_reach|split; [|split; [exact Len|]]]|].
    + unfold lucky. now rewrite Len, Nat.leb_refl.
    + rewrite sites_mounted. apply Forall_forall. intros u I.
      apply in_map_iff in I as [d [<- _]]. unfold right. rewrite length_path.
      apply path_ext. intros z _. symmetry. apply E.
    + unfold mounted, probes. now induction (map (path theta) (seq 0 n)).
Qed.
