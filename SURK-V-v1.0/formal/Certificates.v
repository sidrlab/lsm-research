From Stdlib Require Import Lists.List Arith.PeanoNat.
From SURKV Require Import Epistemic Evidence Knowledge.
Import ListNotations.
Set Universe Polymorphism.

Section Minimality.
Context {W T I : Type} (t : W -> T) (B : W -> Prop)
  (C : I -> W -> Prop) (P : T -> Prop).
Local Abbreviation cover := (covers t B C P).
Definition minimal_cover s :=
  cover s /\ forall u, incl u s -> cover u -> incl s u.
Definition private_witnesses (s : list I) :=
  forall i, In i s -> exists w, B w /\ ~ P (t w) /\ ~ C i w /\
    forall j, In j s -> j <> i -> C j w.
Definition uncovered s w := B w /\ ~ P (t w) /\ accepts C s w.

Theorem minimal_private_criterion s :
  (forall i j : I, i = j \/ i <> j) ->
  (forall i, exists rest, forall j, In j rest <-> In j s /\ j <> i) ->
  (forall u, ~ cover u -> exists w, uncovered u w) ->
  (minimal_cover s <-> cover s /\ private_witnesses s).
Proof.
  intros eqI deletion extract. split.
  - intros [covered minimal]. split; [exact covered |].
    intros i Hi. destruct (deletion i) as [rest spec].
    assert (smaller : incl rest s) by (intros j Hj; exact (proj1 (proj1 (spec j) Hj))).
    assert (fails : ~ cover rest).
    { intro H. pose proof (proj1 (spec i) (minimal rest smaller H i Hi)) as [_ diff]. apply diff; reflexivity. }
    destruct (extract rest fails) as [w [HB [bad retained]]].
    assert (others : forall j, In j s -> j <> i -> C j w).
    { intros j Hj different. apply retained, spec; auto. }
    destruct (covered w HB bad) as [j [Hj rejects]].
    destruct (eqI j i) as [->|different]; [exists w; auto |].
    contradiction (rejects (others j Hj different)).
  - intros [covered private]. split; [exact covered |].
    intros u inclU coveredU i Hi.
    destruct (private i Hi) as [w [HB [bad [_ others]]]].
    destruct (coveredU w HB bad) as [j [Hj rejects]].
    destruct (eqI j i) as [<-|different]; [exact Hj |].
    contradiction (rejects (others j (inclU j Hj) different)).
Qed.

Lemma accepts_dec s w :
  (forall i, C i w \/ ~ C i w) -> accepts C s w \/ ~ accepts C s w.
Proof.
  intro dec. induction s as [|i rest IH].
  - left. intros j mem. inversion mem.
  - destruct (dec i) as [yes|no], IH as [ok|bad].
    + left. intros j [<-|mem]; auto.
    + right. intro H. apply bad. intros j mem. apply H; right; exact mem.
    + right. intro H. apply no, H. left; reflexivity.
    + right. intro H. apply no, H. left; reflexivity.
Qed.

Lemma no_uncovered_covers u :
  (forall i w, C i w \/ ~ C i w) ->
  (forall w, ~ uncovered u w) -> cover u.
Proof.
  intros dec none w HB bad. apply finite_failure; [intro i; apply dec |].
  intro retained. apply (none w). repeat split; assumption.
Qed.

Theorem finite_minimal_cover (eqI : forall i j : I, {i = j} + {i <> j})
  (worlds : list W) s :
  (forall w, B w -> In w worlds) -> (forall w, B w \/ ~ B w) ->
  (forall w, P (t w) \/ ~ P (t w)) -> (forall i w, C i w \/ ~ C i w) ->
  (minimal_cover s <-> cover s /\ private_witnesses s).
Proof.
  intros enum decB decP decC. apply minimal_private_criterion.
  { intros i j; destruct (eqI i j); auto. }
  { intro i. exists (remove eqI i s). intro j. split; [apply in_remove |].
    intros [mem diff]. apply in_in_remove; assumption. }
  intros u fails. destruct (finite_search (uncovered u) worlds) as [[w [_ H]]|none].
  - intro w. unfold uncovered. destruct (decB w), (decP w),
      (accepts_dec u w (fun i => decC i w)); tauto.
  - exists w; exact H.
  - exfalso. apply fails, no_uncovered_covers; [exact decC |].
    intros w H. apply (none w (enum w (proj1 H))), H.
Qed.

Theorem classical_minimal_cover s :
  (forall A : Prop, A \/ ~ A) ->
  (minimal_cover s <-> cover s /\ private_witnesses s).
Proof.
  intro em. apply minimal_private_criterion; [intros; apply em | |].
  { intro i. destruct (finite_subcollection (fun j => j <> i) s em) as [rest [_ spec]].
    exists rest; exact spec. }
  intros u fails.
  destruct (em (exists w, uncovered u w)) as [yes|no]; [exact yes |].
  exfalso. apply fails, no_uncovered_covers; [intros; apply em |].
  intros w H. apply no. exists w; exact H.
Qed.

Theorem classical_certificate s :
  (forall A : Prop, A \/ ~ A) -> (certifies t B C P s <-> cover s).
Proof.
  intro em. apply certificate_equivalence; [intros; apply em |].
  intros w nn. destruct (em (P (t w))); tauto.
Qed.
End Minimality.

(* Enumerate the sublists of a finite stock in its original order.  A
   stock without duplicates represents each choice of evidence once. *)
Section Cost.
Context {I : Type}.
Fixpoint selections (stock : list I) : list (list I) :=
  match stock with
  | [] => [[]]
  | i :: rest => let choices := selections rest in choices ++ map (cons i) choices
  end.

Theorem selections_complete stock (selected : I -> Prop) :
  (forall i, selected i \/ ~ selected i) ->
  exists s, In s (selections stock) /\ forall i, In i s <-> In i stock /\ selected i.
Proof.
  intro dec. induction stock as [|i rest [s [candidate spec]]].
  - exists []; simpl; tauto.
  - destruct (dec i) as [yes|no].
    + exists (i :: s). split.
      * simpl. apply in_app_iff. right. apply in_map, candidate.
      * intro j. simpl. rewrite spec. split; [intros [<-|H]; tauto |].
        intros [[<-|mem] ok]; tauto.
    + exists s. split; [simpl; apply in_app_iff; auto |].
      intro j. rewrite spec. simpl. split; [tauto |].
      intros [[<-|mem] ok]; tauto.
Qed.

Variable cost : I -> nat.
Definition total_cost (s : list I) := fold_right (fun i n => cost i + n) 0 s.

Theorem minimum_cost_selection (valid : list I -> Prop) stock :
  (forall s, valid s \/ ~ valid s) ->
  (exists s, In s (selections stock) /\ valid s) ->
  exists s, In s (selections stock) /\ valid s /\
    forall u, In u (selections stock) -> valid u -> total_cost s <= total_cost u.
Proof.
  intros dec. generalize (selections stock). intro choices. induction choices as [|v choices IH].
  - intros [s [mem _]]; inversion mem.
  - intro feasible. destruct (finite_search valid choices dec) as [tail|none].
    + destruct (IH tail) as [s [mem [Vs best]]]. destruct (dec v) as [Vv|Nv].
      * destruct (Nat.le_ge_cases (total_cost v) (total_cost s)) as [cheap|dear].
        -- exists v. split; [left; reflexivity |]. split; [exact Vv |].
           intros u [<-|Hu] Vu; [reflexivity |]. eapply Nat.le_trans; [exact cheap | apply best; assumption].
        -- exists s. split; [right; exact mem |]. split; [exact Vs |].
           intros u [<-|Hu] Vu; auto.
      * exists s. split; [right; exact mem |]. split; [exact Vs |].
        intros u [<-|Hu] Vu; [contradiction | auto].
    + destruct feasible as [s [[<-|mem] Vs]]; [|contradiction (none s mem Vs)].
      exists v. split; [left; reflexivity |]. split; [exact Vs |].
      intros u [<-|Hu] Vu; [reflexivity | contradiction (none u Hu Vu)].
Qed.
End Cost.
