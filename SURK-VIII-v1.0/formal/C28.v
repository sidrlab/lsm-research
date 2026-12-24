(* SURK-VIII, C28 and the part of T37 it uses.
   Source: REFLEXIVE_TRANSITION.md, section 7, edition 0.6
   (6bc7b5f9608e261176fc828e5ae227ed8293df3a). Definitions and the eleven
   theorems C28_* are the statements approved by the author on 24.12.2026,
   see C28_TYPES.md for their meaning and limits.
   Not covered: general T37, H1, dependent bits, the countable tree,
   the catalogue of fixed assemblies, prices. *)
From Stdlib Require Import Lists.List Bool.Bool Arith.PeanoNat Lia.
From SURKVII Require Import Semantics Levels.
Import ListNotations.

(* ---- Substrate. theta is the hidden wiring, x the independent input. ---- *)
Definition Node := list bool.
Definition Theta := Node -> bool.
Definition Eval := Node -> bool.
Definition Head := (Node * bool)%type.          (* site, chosen socket *)

(* Evaluation output of a mounted head. A wrong socket gives constant 0. *)
Definition out (theta : Theta) (h : Head) (x : Eval) : bool :=
  if Bool.eqb (snd h) (theta (fst h)) then x (fst h) else false.
Definition correct (theta : Theta) (h : Head) : Prop :=
  forall x, out theta h x = x (fst h).

(* Calibration contacts: the root line and the second output of each head. *)
Inductive Contact := Root | Cal (h : Head).
Definition node (c : Contact) : Node :=
  match c with Root => [] | Cal h => fst h ++ [snd h] end.
Definition wired (theta : Theta) (c : Contact) : bool :=
  match c with Root => true | Cal h => Bool.eqb (snd h) (theta (fst h)) end.
(* n: tree depth, sites are the words shorter than n.
   on d: calibration of the sites of depth d works. When it is switched
   off the contact stays readable and shows a constant. *)
Definition signal (n : nat) (on : nat -> bool) (theta : Theta) (c : Contact) : bool :=
  if wired theta c && on (length (node c)) && (length (node c) <? n)
  then theta (node c) else false.

(* ---- Public history. It contains neither theta nor x. ---- *)
Inductive Event := Answer (c : Contact) (b : bool) | Built (h : Head).
Definition History := list Event.
Definition heads (t : History) : list Head :=
  flat_map (fun e => match e with Built h => [h] | Answer _ _ => [] end) t.
Definition log (t : History) : list (Contact * bool) :=
  flat_map (fun e => match e with Answer c b => [(c, b)] | Built _ => [] end) t.
Definition newest (t : History) : Contact :=
  match rev (heads t) with [] => Root | h :: _ => Cal h end.
Definition site (t : History) : Node := node (newest t).

Definition head_dec : forall a b : Head, {a = b} + {a <> b}.
Proof. repeat decide equality. Defined.
Definition contact_dec : forall a b : Contact, {a = b} + {a <> b}.
Proof. decide equality; apply head_dec. Defined.
Definition accessible (t : History) (c : Contact) : bool :=
  match c with Root => true
  | Cal h => if in_dec head_dec h (heads t) then true else false end.

Inductive Cmd := Read (c : Contact) | Mount (p : bool).
Definition Policy := History -> option Cmd.
Definition Gate := History -> bool -> bool.     (* check before mounting *)

(* theta enters a step only through the answer to Read. *)
Definition step (n : nat) (on : nat -> bool) (V : Gate) (theta : Theta)
    (t : History) (a : Cmd) : option History :=
  match a with
  | Read c => if accessible t c
              then Some (t ++ [Answer c (signal n on theta c)]) else None
  | Mount p => if V t p && (length (site t) <? n)
               then Some (t ++ [Built (site t, p)]) else None
  end.
Inductive reach (n : nat) (on : nat -> bool) (V : Gate) (theta : Theta)
    (P : Policy) : History -> Prop :=
| reach_start : reach n on V theta P []
| reach_next t a u : reach n on V theta P t -> P t = Some a ->
    step n on V theta t a = Some u -> reach n on V theta P u.

(* ---- Knowledge: one code for every wiring that fits the answers. ---- *)
Definition consistent n on (theta : Theta) (t : History) : Prop :=
  forall c b, In (c, b) (log t) -> signal n on theta c = b.
Definition known n on (t : History) (p : bool) : Prop :=
  forall theta, consistent n on theta t -> theta (site t) = p.
(* Concrete checker: an authentic recorded answer of the current contact. *)
Definition checker (on : nat -> bool) : Gate := fun t p =>
  on (length (site t)) &&
  existsb (fun e => if contact_dec (fst e) (newest t)
                    then Bool.eqb (snd e) p else false) (log t).
Definition no_gate : Gate := fun _ _ => true.

(* ---- Contract. The policy is chosen before theta. ---- *)
Definition done n on V theta P k (t : History) : Prop :=
  reach n on V theta P t /\ P t = None /\
  length (heads t) = k /\ Forall (correct theta) (heads t).
Definition guaranteed n on V k (P : Policy) : Prop :=
  forall theta, exists t, done n on V theta P k t.
Definition live : nat -> bool := fun _ => true.
(* Only the calibration output of the first mounted head is replaced. *)
Definition cut_first : nat -> bool := fun d => negb (d =? 1).

(* Reference policy: read the current contact, mount, stop after k. *)
Definition builder (k : nat) : Policy := fun t =>
  if k <=? length (heads t) then None else
  match find (fun e => if contact_dec (fst e) (newest t) then true else false)
             (log t) with
  | Some e => Some (Mount (snd e))
  | None => Some (Read (newest t))
  end.

(* ---- Distinguishability at fixed theta, in the terms of SURK-VII. ---- *)
Definition obs (theta : Theta) (hs : list Head) : Obs Eval :=
  fun x i => nth i (map (fun h => out theta h x) hs) false.
Definition finer (theta : Theta) (old new : list Head) : Prop :=
  (forall x y, eqs (obs theta new x) (obs theta new y) ->
               eqs (obs theta old x) (obs theta old y)) /\
  exists x y, eqs (obs theta old x) (obs theta old y) /\
              ~ eqs (obs theta new x) (obs theta new y).
Definition grows (H : Obs Eval -> Pred Eval -> Prop) (a b : Obs Eval)
    (q : Pred Eval) : Prop :=
  (forall Q, H a Q -> H b Q) /\ H b q /\ ~ H a q.

(* One turn: t before reading, u after mounting. *)
Definition turn n on V theta (P : Policy) (t u : History) : Prop :=
  (~ exists p, known n on t p) /\
  exists p m,
    P t = Some (Read (newest t)) /\
    step n on V theta t (Read (newest t)) = Some m /\
    known n on m p /\
    P m = Some (Mount p) /\ step n on V theta m (Mount p) = Some u /\
    correct theta (site t, p) /\
    finer theta (heads t) (heads u) /\
    accessible m (newest u) = false.

(* ==== Histories ==== *)
Lemma heads_app t u : heads (t ++ u) = heads t ++ heads u.
Proof. apply flat_map_app. Qed.
Lemma log_app t u : log (t ++ u) = log t ++ log u.
Proof. apply flat_map_app. Qed.
Lemma heads_answer t c b : heads (t ++ [Answer c b]) = heads t.
Proof. rewrite heads_app; cbn; apply app_nil_r. Qed.
Lemma log_built t h : log (t ++ [Built h]) = log t.
Proof. rewrite log_app; cbn; apply app_nil_r. Qed.
Lemma newest_answer t c b : newest (t ++ [Answer c b]) = newest t.
Proof. unfold newest; now rewrite heads_answer. Qed.
Lemma site_answer t c b : site (t ++ [Answer c b]) = site t.
Proof. unfold site; now rewrite newest_answer. Qed.
Lemma newest_built t h : newest (t ++ [Built h]) = Cal h.
Proof. unfold newest; rewrite heads_app; cbn; now rewrite rev_unit. Qed.
Lemma site_built t h : site (t ++ [Built h]) = fst h ++ [snd h].
Proof. unfold site; now rewrite newest_built. Qed.
Lemma accessible_cal t h : accessible t (Cal h) = true <-> In h (heads t).
Proof. cbn. destruct (in_dec head_dec h (heads t)); split; auto; discriminate. Qed.
Lemma newest_accessible t : accessible t (newest t) = true.
Proof.
unfold newest. destruct (rev (heads t)) as [|h r] eqn:E; [reflexivity|].
apply accessible_cal, in_rev. rewrite E. now left.
Qed.
Lemma accessible_app t u c : accessible t c = true -> accessible (t ++ u) c = true.
Proof.
destruct c as [|h]; [reflexivity|]. rewrite !accessible_cal, heads_app.
intro I; apply in_or_app; now left.
Qed.

Section Runs.
Context (n : nat) (on : nat -> bool) (V : Gate).

Lemma step_shape theta t a u : step n on V theta t a = Some u ->
  exists e, u = t ++ [e].
Proof.
destruct a as [c|p]; cbn [step]; intro S.
- destruct (accessible t c); [|discriminate]. injection S as <-. eauto.
- destruct (V t p && (length (site t) <? n)); [|discriminate]. injection S as <-. eauto.
Qed.

(* Heads stand on sites of depth 0, 1, 2, ... *)
Lemma reach_depth theta P t : reach n on V theta P t ->
  length (site t) = length (heads t) /\
  map (fun h : Head => length (fst h)) (heads t) = seq 0 (length (heads t)).
Proof.
induction 1 as [|t a u R [L M] A S]; [split; reflexivity|].
destruct a as [c|p]; cbn [step] in S.
- destruct (accessible t c); [|discriminate]. injection S as <-.
  now rewrite site_answer, heads_answer.
- destruct (V t p && (length (site t) <? n)); [|discriminate]. injection S as <-.
  rewrite site_built, heads_app, !length_app. cbn [fst snd].
  change (length (heads [Built (site t, p)])) with 1. split; [now rewrite L|].
  rewrite Nat.add_1_r, seq_S. etransitivity; [apply map_app|].
  f_equal; [exact M|]. cbn. now rewrite L.
Qed.
Lemma head_depth theta P t h : reach n on V theta P t -> In h (heads t) ->
  length (fst h) < length (site t).
Proof.
intros R I. destruct (reach_depth _ _ _ R) as [L M]. rewrite L.
apply (in_map (fun h : Head => length (fst h))) in I. rewrite M in I.
apply in_seq in I. cbv beta in I. lia.
Qed.
Lemma newest_unique theta P t c : reach n on V theta P t ->
  accessible t c = true -> length (node c) = length (site t) -> c = newest t.
Proof.
intros R A E. destruct (reach_depth _ _ _ R) as [L M]. unfold newest.
destruct (rev (heads t)) as [|h0 r] eqn:H;
  apply (f_equal (@rev Head)) in H; rewrite rev_involutive in H; cbn [rev] in H.
- destruct c as [|h]; [reflexivity|]. apply accessible_cal in A. rewrite H in A. destruct A.
- rewrite L, H, length_app in E. cbn [length] in E.
  destruct c as [|h]; [cbn in E; lia|].
  apply accessible_cal in A. rewrite H in A, M. apply in_app_or in A as [A|[->|[]]]; [|reflexivity].
  exfalso. cbn [node] in E. rewrite length_app in E. cbn [length] in E.
  rewrite map_app, length_app, Nat.add_1_r, seq_S in M.
  apply app_inj_tail in M as [M _].
  apply (in_map (fun h : Head => length (fst h))) in A. rewrite M in A. apply in_seq in A. cbv beta in A. lia.
Qed.
Lemma log_accessible theta P t c b : reach n on V theta P t ->
  In (c, b) (log t) -> accessible t c = true.
Proof.
induction 1 as [|t a u R IH A S]; [intros []|]. intro I. destruct a as [d|p]; cbn [step] in S.
- destruct (accessible t d) eqn:D; [|discriminate]. injection S as <-.
  rewrite log_app in I. apply in_app_or in I as [I|[[= -> _]|[]]]; now apply accessible_app; auto.
- destruct (V t p && (length (site t) <? n)); [|discriminate]. injection S as <-.
  rewrite log_built in I. now apply accessible_app; auto.
Qed.
Lemma reach_consistent theta P t : reach n on V theta P t -> consistent n on theta t.
Proof.
induction 1 as [|t a u R IH A S]; [intros c b []|]. intros c b I. destruct a as [d|p]; cbn [step] in S.
- destruct (accessible t d); [|discriminate]. injection S as <-.
  rewrite log_app in I. apply in_app_or in I as [I|[[= <- <-]|[]]]; auto.
- destruct (V t p && (length (site t) <? n)); [|discriminate]. injection S as <-.
  rewrite log_built in I. auto.
Qed.
Lemma transfer theta theta' P t : reach n on V theta P t ->
  consistent n on theta' t -> reach n on V theta' P t.
Proof.
induction 1 as [|t a u R IH A S]; intro C; [apply reach_start|].
assert (R' : reach n on V theta' P t).
{ apply IH. intros c b I. apply C. destruct (step_shape _ _ _ _ S) as [e ->].
  rewrite log_app. apply in_or_app; now left. }
apply (reach_next _ _ _ _ _ _ _ _ R' A). destruct a as [c|p]; [|exact S].
cbn [step] in *. destruct (accessible t c); [|discriminate]. injection S as <-.
do 4 f_equal. apply C. rewrite log_app. apply in_or_app; right; now left.
Qed.

(* A policy is a function of the history, so runs are nested. *)
Lemma nested theta P t u : reach n on V theta P t -> reach n on V theta P u ->
  length t <= length u -> exists w, u = t ++ w.
Proof.
intros T U. revert t T. induction U as [|u a v U IH A S]; intros t T L.
- exists []. destruct t; [reflexivity|cbn in L; lia].
- destruct (step_shape _ _ _ _ S) as [e E]. destruct (Nat.le_gt_cases (length t) (length u)) as [G|G].
  + destruct (IH t T G) as [w ->]. exists (w ++ [e]). now rewrite E, app_assoc.
  + destruct T as [|t0 a0 t T A0 S0]; [cbn in G; lia|].
    destruct (step_shape _ _ _ _ S0) as [e0 E0].
    assert (Q : length t0 = length u).
    { subst. rewrite !length_app in *; cbn in *; lia. }
    destruct (IH t0 T) as [w W]; [lia|].
    assert (w = []) as -> by (subst u; rewrite length_app in Q; destruct w; cbn in Q; [reflexivity|lia]).
    rewrite app_nil_r in W. subst t0. rewrite A in A0. injection A0 as <-.
    rewrite S in S0. injection S0 as <-. exists []. now rewrite app_nil_r.
Qed.
Lemma stop_last theta P t u : reach n on V theta P t -> reach n on V theta P u ->
  P u = None -> length t <= length u.
Proof.
intros T U N. induction T as [|t a v T IH A S]; [cbn; lia|].
destruct (step_shape _ _ _ _ S) as [e ->]. rewrite length_app; cbn.
destruct (Nat.eq_dec (length t) (length u)) as [E|E]; [|lia].
destruct (nested _ _ _ _ T U IH) as [w ->]. rewrite length_app in E.
destruct w; [|cbn in E; lia]. rewrite app_nil_r in N. congruence.
Qed.
Lemma advance theta P t a u : reach n on V theta P t -> P t = Some a ->
  reach n on V theta P u -> length t < length u ->
  exists v w, step n on V theta t a = Some v /\ u = v ++ w.
Proof.
intros T A U. induction U as [|u b v U IH B S]; intro L; [cbn in L; lia|].
destruct (step_shape _ _ _ _ S) as [e E].
destruct (Nat.lt_ge_cases (length t) (length u)) as [G|G].
- destruct (IH G) as [x [w [X ->]]]. exists x, (w ++ [e]). split; [exact X|]. now rewrite E, app_assoc.
- subst v. rewrite length_app in L; cbn in L.
  destruct (nested _ _ _ _ T U) as [w W]; [lia|].
  assert (w = []) as -> by (subst u; rewrite length_app in G, L; destruct w; cbn in *; [reflexivity|lia]).
  rewrite app_nil_r in W. subst u. rewrite A in B. injection B as <-.
  exists (t ++ [e]), []. split; [exact S|]. now rewrite app_nil_r.
Qed.

(* ==== Two wirings that differ only at the current site ==== *)
Definition flip (theta : Theta) (v : Node) : Theta := fun w =>
  if list_eq_dec bool_dec w v then negb (theta w) else theta w.
Lemma flip_at theta v : flip theta v v = negb (theta v).
Proof. unfold flip. destruct (list_eq_dec bool_dec v v); congruence. Qed.
Lemma flip_off theta v w : w <> v -> flip theta v w = theta w.
Proof. unfold flip. destruct (list_eq_dec bool_dec w v); congruence. Qed.
Lemma signal_flip theta theta0 P t c : reach n on V theta0 P t ->
  accessible t c = true ->
  (c = newest t -> on (length (site t)) && (length (site t) <? n) = false) ->
  signal n on (flip theta (site t)) c = signal n on theta c.
Proof.
intros R A G. unfold signal.
assert (W : wired (flip theta (site t)) c = wired theta c).
{ destruct c as [|h]; [reflexivity|]. cbn. rewrite flip_off; [reflexivity|].
  intro E. apply accessible_cal in A. pose proof (head_depth _ _ _ _ R A). rewrite E in *. lia. }
rewrite W. destruct (list_eq_dec bool_dec (node c) (site t)) as [E|E].
- assert (C : c = newest t) by (eapply newest_unique; [exact R|exact A|now rewrite E]).
  rewrite E, <- !andb_assoc, (G C), !andb_false_r. reflexivity.
- rewrite flip_off by exact E. reflexivity.
Qed.
Lemma known_logged theta P t p : reach n on V theta P t -> known n on t p ->
  on (length (site t)) = true /\ length (site t) < n /\ In (newest t) (map fst (log t)).
Proof.
intros R K.
destruct (on (length (site t)) && (length (site t) <? n)) eqn:G.
- apply andb_true_iff in G as [G D]. apply Nat.ltb_lt in D. split; [exact G|]. split; [exact D|].
  destruct (in_dec contact_dec (newest t) (map fst (log t))) as [I|I]; [exact I|exfalso].
  pose proof (K theta (reach_consistent _ _ _ R)) as K0.
  assert (K1 : flip theta (site t) (site t) = p).
  { apply K. intros c b J. rewrite (signal_flip _ _ _ _ _ R (log_accessible _ _ _ _ _ R J)).
    - now apply (reach_consistent _ _ _ R).
    - intros ->. exfalso. apply I. apply (in_map fst) in J. exact J. }
  rewrite flip_at, K0 in K1. destruct p; discriminate.
- exfalso. pose proof (K theta (reach_consistent _ _ _ R)) as K0.
  assert (K1 : flip theta (site t) (site t) = p).
  { apply K. intros c b J. rewrite (signal_flip _ _ _ _ _ R (log_accessible _ _ _ _ _ R J)).
    - now apply (reach_consistent _ _ _ R).
    - intros _. exact G. }
  rewrite flip_at, K0 in K1. destruct p; discriminate.
Qed.
End Runs.

(* ==== A. The device ==== *)
Theorem C28_contract theta v p : correct theta (v, p) <-> p = theta v.
Proof.
unfold correct, out; cbn. split.
- intro H. specialize (H (fun _ => true)). cbn in H.
  destruct (Bool.eqb p (theta v)) eqn:E; [now apply eqb_prop|discriminate].
- intros -> x. now rewrite eqb_reflx.
Qed.

Theorem C28_fresh n on V theta P t : reach n on V theta P t ->
  NoDup (map fst (heads t)) /\ ~ In (site t) (map fst (heads t)).
Proof.
intro R. destruct (reach_depth _ _ _ _ _ _ R) as [L M]. split.
- apply (NoDup_map_inv (@length bool)).
  assert (E : map (@length bool) (map fst (heads t)) = seq 0 (length (heads t)))
    by (rewrite map_map; exact M).
  rewrite E. apply seq_NoDup.
- intro I. apply in_map_iff in I as [h [E I]].
  pose proof (head_depth _ _ _ _ _ _ _ R I). rewrite E in *. lia.
Qed.

Section Growth.
Context (theta : Theta) (hs : list Head) (v : Node) (p : bool)
  (fresh : ~ In v (map fst hs)) (good : correct theta (v, p)).
Let a := obs theta hs.
Let b := obs theta (hs ++ [(v, p)]).
Let q := fun x : Eval => x v = true.
Lemma old_bit x i : i < length hs -> b x i = a x i.
Proof. intro L. unfold a, b, obs. rewrite map_app, app_nth1; auto. now rewrite length_map. Qed.
Lemma no_bit x i : length hs <= i -> a x i = false.
Proof. intro L. unfold a, obs. apply nth_overflow. now rewrite length_map. Qed.
Lemma new_bit x : b x (length hs) = x v.
Proof.
unfold b, obs. rewrite map_app, app_nth2; rewrite length_map; auto.
rewrite Nat.sub_diag. cbn. apply good.
Qed.
Lemma new_to_old n x y : pref n (b x) (b y) -> pref n (a x) (a y).
Proof.
intros E i I. destruct (Nat.lt_ge_cases i (length hs)).
- rewrite <- !old_bit by assumption. auto.
- now rewrite !no_bit.
Qed.
Lemma new_to_old_all x y : eqs (b x) (b y) -> eqs (a x) (a y).
Proof. intros E i. apply (new_to_old (S i) x y); [intros j _; apply E|lia]. Qed.
Definition keep (i : nat) : form := if i <? length hs then Var i else Lit false.
Lemma keep_eval f x : ev (subst keep f) (b x) = ev f (a x).
Proof.
rewrite ev_subst. apply ev_local. intros i _. unfold keep.
destruct (Nat.ltb_spec i (length hs)); cbn; [now apply old_bit|now rewrite no_bit].
Qed.
Definition spot : Eval := fun w => if list_eq_dec bool_dec w v then true else false.
Lemma spot_at : spot v = true.
Proof. unfold spot. destruct (list_eq_dec bool_dec v v); congruence. Qed.
Lemma spot_old : eqs (a (fun _ => false)) (a spot).
Proof.
intro i. unfold a, obs. f_equal. apply map_ext_in. intros h I. unfold out, spot.
destruct (Bool.eqb _ _); [|reflexivity].
destruct (list_eq_dec bool_dec (fst h) v) as [E|E]; [|reflexivity].
exfalso. apply fresh. rewrite <- E. now apply in_map.
Qed.
Lemma q_not_old : ~ DetQ a q.
Proof.
intro D. destruct (D _ _ spot_old) as [_ B]. unfold q in B.
rewrite spot_at in B. discriminate (B eq_refl).
Qed.
Lemma q_new : FiniteQ b q.
Proof. exists (Var (length hs)). intro x. unfold true_on; cbn. now rewrite new_bit. Qed.
Lemma finite_stable {W} (o : Obs W) Q : FiniteQ o Q -> StableQ o Q.
Proof. intros [f F]. exists (fun _ => f). intro w. exists 0. intros m _. apply F. Qed.
Lemma local_det {W} (o : Obs W) Q : LocalQ o Q -> DetQ o Q.
Proof. intros L w u E. destruct (L w) as [m N]. apply N. intros i _. apply E. Qed.
Lemma growth_all : (forall x i, i < length hs -> b x i = a x i) /\
  finer theta hs (hs ++ [(v, p)]) /\
  grows (@FiniteQ Eval) a b q /\ grows (@LocalQ Eval) a b q /\
  grows (@StableQ Eval) a b q /\ grows (@DetQ Eval) a b q.
Proof.
split; [exact old_bit|]. split; [split; [exact new_to_old_all|]|].
{ exists (fun _ => false), spot. split; [exact spot_old|]. intro E. specialize (E (length hs)).
  fold b in E. rewrite !new_bit, spot_at in E. discriminate. }
split; [|split; [|split]]; (split; [|split]).
- intros Q [f F]. exists (subst keep f). intro x. unfold true_on. rewrite keep_eval. apply F.
- exact q_new.
- intro H. apply q_not_old, stable_det, finite_stable, H.
- intros Q L w. destruct (L w) as [m N]. exists m. intros u E. apply N, new_to_old, E.
- apply finite_local, q_new.
- intro H. apply q_not_old, local_det, H.
- intros Q [f F]. exists (fun i => subst keep (f i)). intro w. destruct (F w) as [m N].
  exists m. intros i I. rewrite keep_eval. auto.
- apply finite_stable, q_new.
- intro H. apply q_not_old, stable_det, H.
- intros Q D w u E. apply D, new_to_old_all, E.
- apply stable_det, finite_stable, q_new.
- exact q_not_old.
Qed.
End Growth.

Theorem C28_growth theta hs v p :
  ~ In v (map fst hs) -> correct theta (v, p) ->
  let a := obs theta hs in
  let b := obs theta (hs ++ [(v, p)]) in
  let q := fun x : Eval => x v = true in
  (forall x i, i < length hs -> b x i = a x i) /\
  finer theta hs (hs ++ [(v, p)]) /\
  grows (@FiniteQ Eval) a b q /\ grows (@LocalQ Eval) a b q /\
  grows (@StableQ Eval) a b q /\ grows (@DetQ Eval) a b q.
Proof. exact (growth_all theta hs v p). Qed.

Theorem C28_profiles theta hs :
  NoDup (map fst hs) -> Forall (correct theta) hs ->
  forall w, length w = length hs ->
  exists x, map (fun h => out theta h x) hs = w.
Proof.
induction hs as [|h hs IH]; intros N F w L.
- exists (fun _ => false). destruct w; [reflexivity|discriminate].
- destruct w as [|b w]; [discriminate|]. injection L as L.
  inversion N as [|? ? Nh Nt]; inversion F as [|? ? Fh Ft]; subst.
  destruct (IH Nt Ft w L) as [x X].
  exists (fun u => if list_eq_dec bool_dec u (fst h) then b else x u). cbn [map]. f_equal.
  + rewrite Fh. destruct (list_eq_dec bool_dec (fst h) (fst h)); congruence.
  + rewrite <- X. apply map_ext_in. intros g I. rewrite Forall_forall in Ft. rewrite !(Ft g I).
    destruct (list_eq_dec bool_dec (fst g) (fst h)) as [E|E]; [|reflexivity].
    exfalso. apply Nh. rewrite <- E. now apply in_map.
Qed.

(* ==== B. The part of T37 used by C28, in its coordinates ==== *)
Theorem C28_posterior n on V theta theta' P t :
  reach n on V theta P t ->
  (reach n on V theta' P t <-> consistent n on theta' t).
Proof. intro R. split; [apply reach_consistent|now apply (transfer _ _ _ theta)]. Qed.

Lemma checker_spec on t p : checker on t p = true <->
  on (length (site t)) = true /\ In (newest t, p) (log t).
Proof.
unfold checker. rewrite andb_true_iff, existsb_exists. split; intros [O H]; (split; [exact O|]).
- destruct H as [[c b] [I E]]; cbn in E. destruct (contact_dec c (newest t)) as [->|]; [|discriminate].
  apply eqb_prop in E as ->. exact I.
- exists (newest t, p). split; [exact H|]. cbn.
  destruct (contact_dec (newest t) (newest t)); [apply eqb_reflx|congruence].
Qed.
Lemma signal_true n on theta c : wired theta c = true -> on (length (node c)) = true ->
  length (node c) < n -> signal n on theta c = theta (node c).
Proof. intros W O L. apply Nat.ltb_lt in L. unfold signal. now rewrite W, O, L. Qed.
Lemma checked_wired n on theta P t : reach n on (checker on) theta P t ->
  forall c, accessible t c = true -> wired theta c = true.
Proof.
induction 1 as [|t a u R IH A S]; intros c C.
- destruct c; [reflexivity|]. apply accessible_cal in C. destruct C.
- destruct a as [d|p]; cbn [step] in S.
  + destruct (accessible t d); [|discriminate]. injection S as <-. apply IH.
    destruct c; [reflexivity|]. rewrite accessible_cal in *. now rewrite heads_answer in C.
  + destruct (checker on t p && (length (site t) <? n)) eqn:G; [|discriminate]. injection S as <-.
    destruct c as [|h]; [reflexivity|]. rewrite accessible_cal, heads_app in C.
    apply in_app_or in C as [C|[<-|[]]]; [now apply IH, accessible_cal|].
    apply andb_true_iff in G as [G D]. apply Nat.ltb_lt in D. apply checker_spec in G as [O I].
    apply (reach_consistent _ _ _ _ _ _ R) in I.
    rewrite signal_true in I by (auto using newest_accessible). cbn. unfold site.
    rewrite I. apply eqb_reflx.
Qed.
Lemma checker_sound n on theta P t p : reach n on (checker on) theta P t ->
  length (site t) < n -> checker on t p = true -> theta (site t) = p.
Proof.
intros R L G. apply checker_spec in G as [O I]. apply (reach_consistent _ _ _ _ _ _ R) in I.
rewrite signal_true in I; auto. apply (checked_wired _ _ _ _ _ R), newest_accessible.
Qed.

Theorem C28_signature n on theta P t p :
  reach n on (checker on) theta P t -> length (site t) < n ->
  (known n on t p <-> checker on t p = true).
Proof.
intros R L. split.
- intro K. destruct (known_logged _ _ _ _ _ _ _ R K) as [O [_ I]].
  apply in_map_iff in I as [[c b] [E I]]; cbn in E; subst c.
  assert (G : checker on t b = true) by (apply checker_spec; auto).
  pose proof (checker_sound _ _ _ _ _ _ R L G) as B.
  rewrite <- (K theta (reach_consistent _ _ _ _ _ _ R)), B. exact G.
- intros G theta' C. apply (checker_sound n on theta' P); auto. now apply (transfer _ _ _ theta).
Qed.

Theorem C28_knowledge n on V k P theta t p :
  guaranteed n on V k P -> reach n on V theta P t ->
  P t = Some (Mount p) -> known n on t p.
Proof.
intros G R A theta' C. pose proof (transfer _ _ _ _ _ _ _ R C) as R'.
destruct (G theta') as [u [U [N [_ F]]]].
pose proof (stop_last _ _ _ _ _ _ _ R' U N) as L.
assert (L' : length t < length u).
{ destruct (Nat.eq_dec (length t) (length u)) as [E|E]; [exfalso|lia].
  destruct (nested _ _ _ _ _ _ _ R' U L) as [w ->]. rewrite length_app in E.
  destruct w; [|cbn in E; lia]. rewrite app_nil_r in N. congruence. }
destruct (advance _ _ _ _ _ _ _ _ R' A U L') as [x [w [S ->]]]. cbn [step] in S.
destruct (V t p && (length (site t) <? n)); [|discriminate]. injection S as <-.
rewrite !heads_app in F. apply Forall_app in F as [F _]. apply Forall_app in F as [_ F].
inversion F as [|? ? H _]; subst. symmetry. now apply C28_contract.
Qed.

Lemma guaranteed_access n on V k P theta t : guaranteed n on V k P ->
  reach n on V theta P t ->
  length (heads t) <= n /\ forall d, d < length (heads t) -> on d = true.
Proof.
intros G. induction 1 as [|t a u R [L O] A S]; [split; [cbn; lia|cbn; lia]|].
destruct a as [c|p]; cbn [step] in S.
- destruct (accessible t c); [|discriminate]. injection S as <-. now rewrite heads_answer.
- destruct (V t p && (length (site t) <? n)); [|discriminate]. injection S as <-.
  destruct (known_logged _ _ _ _ _ _ _ R (C28_knowledge _ _ _ _ _ _ _ _ G R A)) as [B [D _]].
  destruct (reach_depth _ _ _ _ _ _ R) as [E _]. rewrite E in *.
  rewrite heads_app, length_app; cbn [heads flat_map app length]. split; [lia|]. intros d I.
  destruct (Nat.eq_dec d (length (heads t))) as [->|]; [exact B|apply O; lia].
Qed.

(* The run of the reference policy: read, mount, read, mount, ... *)
Fixpoint trail (theta : Theta) (i : nat) : History :=
  match i with 0 => [] | S j => let t := trail theta j in
    (t ++ [Answer (newest t) (theta (site t))]) ++ [Built (site t, theta (site t))] end.
Lemma trail_facts theta i : let t := trail theta i in
  length (heads t) = i /\ length (log t) = i /\ length (site t) = i /\
  Forall (correct theta) (heads t) /\ wired theta (newest t) = true /\
  forall c, In c (map fst (log t)) -> length (node c) < i.
Proof.
induction i as [|i (H & L & D & F & W & N)]; [cbn; repeat split; auto; intros c []|].
cbn [trail]. set (t := trail theta i) in *. cbv zeta.
rewrite heads_app, heads_answer, log_built, log_app, site_built, newest_built, map_app, !length_app.
cbn [heads log flat_map app length fst snd map].
rewrite H, L, D. repeat split; try lia.
- apply Forall_app. split; [exact F|]. constructor; [|constructor]. now apply C28_contract.
- cbn. apply eqb_reflx.
- intros c I. apply in_app_or in I as [I|[<-|[]]]; [specialize (N c I); lia|].
  change (length (site t) < S i). lia.
Qed.
Lemma find_none t : ~ In (newest t) (map fst (log t)) ->
  find (fun e => if contact_dec (fst e) (newest t) then true else false) (log t) = None.
Proof.
intro N. destruct (find _ _) as [[c b]|] eqn:E; [exfalso|reflexivity].
apply find_some in E as [I E]; cbn in E. destruct (contact_dec c (newest t)) as [->|]; [|discriminate].
apply N. apply (in_map fst) in I. exact I.
Qed.
Lemma find_last (f : Contact * bool -> bool) l e : find f l = None -> f e = true ->
  find f (l ++ [e]) = Some e.
Proof.
intros N E. induction l as [|x l IH]; cbn in *; [now rewrite E|].
destruct (f x); [discriminate|auto].
Qed.
Lemma trail_turn n on k theta i : i < k -> k <= n -> (forall d, d < k -> on d = true) ->
  let t := trail theta i in let b := theta (site t) in
  let m := t ++ [Answer (newest t) b] in
  builder k t = Some (Read (newest t)) /\
  step n on (checker on) theta t (Read (newest t)) = Some m /\
  builder k m = Some (Mount b) /\ checker on m b = true /\
  step n on (checker on) theta m (Mount b) = Some (trail theta (S i)).
Proof.
intros I K O. cbv zeta. destruct (trail_facts theta i) as (H & L & D & F & W & N).
cbn [trail]. set (t := trail theta i) in *. set (b := theta (site t)). set (m := t ++ [Answer (newest t) b]).
assert (U : ~ In (newest t) (map fst (log t))).
{ intro J. apply N in J. change (length (site t) < i) in J. lia. }
assert (C : checker on m b = true).
{ apply checker_spec. unfold m. rewrite site_answer, newest_answer, log_app, D. split; [now apply O|].
  apply in_or_app; right; now left. }
split; [|split; [|split; [|split; [exact C|]]]].
- unfold builder. rewrite H, find_none by exact U. destruct (Nat.leb_spec k i); [lia|reflexivity].
- cbn [step]. rewrite newest_accessible. unfold m, b, site. rewrite signal_true; [reflexivity|exact W| |];
  change (node (newest t)) with (site t); rewrite D; [now apply O|lia].
- unfold builder, m. rewrite heads_answer, newest_answer, H, log_app.
  destruct (Nat.leb_spec k i); [lia|]. cbn [log flat_map app].
  rewrite find_last with (e := (newest t, b)); [reflexivity|now apply find_none|].
  cbn. destruct (contact_dec (newest t) (newest t)); congruence.
- cbn [step]. rewrite C. unfold m at 1. rewrite site_answer, D.
  destruct (Nat.ltb_spec i n); [|lia]. unfold m. now rewrite site_answer.
Qed.
Lemma trail_reach n on k theta i : i <= k -> k <= n -> (forall d, d < k -> on d = true) ->
  reach n on (checker on) theta (builder k) (trail theta i).
Proof.
induction i as [|i IH]; intros I K O; [apply reach_start|].
destruct (trail_turn n on k theta i I K O) as (A & S & B & _ & T).
eapply reach_next; [eapply reach_next; [apply IH; [lia|exact K|exact O]|exact A|exact S]|exact B|exact T].
Qed.
Lemma trail_stop theta k : builder k (trail theta k) = None.
Proof.
unfold builder. destruct (trail_facts theta k) as [H _]. rewrite H. now rewrite Nat.leb_refl.
Qed.
Lemma trail_done n on k theta : k <= n -> (forall d, d < k -> on d = true) ->
  done n on (checker on) theta (builder k) k (trail theta k).
Proof.
intros K O. destruct (trail_facts theta k) as (H & _ & _ & F & _).
split; [now apply trail_reach|]. split; [apply trail_stop|]. now split.
Qed.

Theorem C28_access n on k :
  ((exists P, guaranteed n on (checker on) k P) <->
   k <= n /\ forall d, d < k -> on d = true) /\
  (forall V P, guaranteed n on V k P ->
   k <= n /\ forall d, d < k -> on d = true).
Proof.
assert (N : forall V P, guaranteed n on V k P -> k <= n /\ forall d, d < k -> on d = true).
{ intros V P G. destruct (G (fun _ => false)) as [t [R [_ [<- _]]]].
  exact (guaranteed_access _ _ _ _ _ _ _ G R). }
split; [split|exact N].
- intros [P G]. exact (N _ _ G).
- intros [K O]. exists (builder k). intro theta. exists (trail theta k). now apply trail_done.
Qed.

Theorem C28_reads n on V k P theta t :
  guaranteed n on V k P -> reach n on V theta P t ->
  length (heads t) <= length (log t).
Proof.
intros G R.
assert (Q : exists L, NoDup L /\ length L = length (heads t) /\ incl L (map fst (log t)) /\
  forall c, In c L -> length (node c) < length (site t)).
{ induction R as [|t a u R (L & U & E & I & D) A S].
  - exists []. split; [constructor|]. split; [reflexivity|]. split; intros c [].
  - destruct a as [c|p]; cbn [step] in S.
    + destruct (accessible t c); [|discriminate]. injection S as <-. exists L.
      rewrite heads_answer, site_answer, log_app, map_app. repeat split; auto.
      now apply incl_appl.
    + destruct (V t p && (length (site t) <? n)); [|discriminate]. injection S as <-.
      destruct (known_logged _ _ _ _ _ _ _ R (C28_knowledge _ _ _ _ _ _ _ _ G R A)) as [_ [_ J]].
      exists (newest t :: L). rewrite heads_app, log_built, site_built, !length_app.
      cbn [heads flat_map app length fst snd]. repeat split.
      * constructor; [|exact U]. intro X. apply D in X. change (length (site t) < length (site t)) in X. lia.
      * lia.
      * intros c [<-|X]; auto.
      * intros c [<-|X]; [change (length (site t) < length (site t) + 1); lia|apply D in X; lia]. }
destruct Q as (L & U & <- & I & _). rewrite <- (length_map fst (log t)).
now apply NoDup_incl_length.
Qed.

(* ==== C. The cycle and its cause ==== *)
Theorem C28_cycle n :
  exists P : Policy, forall theta : Theta, exists s : nat -> History,
    s 0 = [] /\
    (forall i, i < n -> turn n live (checker live) theta P (s i) (s (S i))) /\
    P (s n) = None /\ length (log (s n)) = n.
Proof.
exists (builder n). intro theta. exists (trail theta).
split; [reflexivity|]. split; [|split; [apply trail_stop|apply trail_facts]].
intros i I. assert (O : forall d, d < n -> live d = true) by reflexivity.
destruct (trail_turn n live n theta i I (le_n n) O) as (A & S & B & C & T).
assert (R : reach n live (checker live) theta (builder n) (trail theta i))
  by (apply trail_reach; auto; lia).
pose proof (reach_next _ _ _ _ _ _ _ _ R A S) as M.
destruct (trail_facts theta i) as (H & _ & D & _ & _ & N).
destruct (C28_fresh _ _ _ _ _ _ R) as [_ U].
split.
- intros [p K]. destruct (known_logged _ _ _ _ _ _ _ R K) as [_ [_ J]].
  apply N in J. change (length (site (trail theta i)) < i) in J. lia.
- exists (theta (site (trail theta i))), (trail theta i ++ [Answer (newest (trail theta i)) (theta (site (trail theta i)))]).
  assert (G : correct theta (site (trail theta i), theta (site (trail theta i)))) by now apply C28_contract.
  split; [exact A|]. split; [exact S|]. split.
  { apply (C28_signature _ _ _ _ _ _ M); [rewrite site_answer; lia|exact C]. }
  split; [exact B|]. split; [exact T|]. split; [exact G|]. split.
  + cbn [trail]. rewrite heads_app, heads_answer. cbn [heads flat_map app].
    apply (C28_growth theta (heads (trail theta i)) _ _ U G).
  + cbn [trail]. rewrite newest_built.
    match goal with |- ?x = false => destruct x eqn:E end; [exfalso|reflexivity].
    apply accessible_cal in E. rewrite heads_answer in E. apply U. now apply (in_map fst) in E.
Qed.

Theorem C28_cut n : 2 <= n ->
  (* the first mount and its growth are the same with and without the cut *)
  (exists P : Policy, forall theta, exists t,
     done n live (checker live) theta P 1 t /\
     done n cut_first (checker cut_first) theta P 1 t /\
     finer theta [] (heads t)) /\
  (* with the calibration output two mounts are guaranteed *)
  (exists P, guaranteed n live (checker live) 2 P) /\
  (* without it no policy guarantees them, whatever the gate accepts *)
  (forall V, ~ exists P, guaranteed n cut_first V 2 P) /\
  (* sockets and permissions remain: for each theta a lucky policy exists *)
  (forall theta, exists P t, done n cut_first no_gate theta P 2 t).
Proof.
intro N. split; [|split; [|split]].
- exists (builder 1). intro theta. exists (trail theta 1).
  split; [apply trail_done; [lia|reflexivity]|].
  split; [apply trail_done; [lia|intros d D; now replace d with 0 by lia]|].
  apply (C28_growth theta [] [] (theta [])); [intros []|now apply C28_contract].
- apply C28_access. split; [exact N|reflexivity].
- intros V [P G]. apply (proj2 (C28_access n cut_first 2)) in G as [_ O].
  discriminate (O 1 (le_n 2)).
- intro theta. set (b := theta []).
  exists (fun t => match length (heads t) with
    | 0 => Some (Mount b) | 1 => Some (Mount (theta [b])) | _ => None end).
  exists [Built ([], b); Built ([b], theta [b])].
  assert (N0 : (0 <? n) = true) by (apply Nat.ltb_lt; lia).
  assert (N1 : (1 <? n) = true) by (apply Nat.ltb_lt; lia).
  split; [|split; [reflexivity|split; [reflexivity|]]].
  + eapply reach_next with (t := [Built ([], b)]) (a := Mount (theta [b])).
    * eapply reach_next with (t := []) (a := Mount b); [apply reach_start|reflexivity|].
      cbn [step]. change (length (site [])) with 0. now rewrite N0.
    * reflexivity.
    * cbn [step]. change (length (site [Built ([], b)])) with 1. now rewrite N1.
  + constructor; [now apply C28_contract|]. constructor; [now apply C28_contract|constructor].
Qed.
