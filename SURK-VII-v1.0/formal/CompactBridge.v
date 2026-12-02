From SURKVII Require Export JointApprox DescriptiveSpec Extension.
From Stdlib Require Import Arith.Cantor.
Import ListNotations.
From Stdlib Require Import Lia.
Set Universe Polymorphism.
(* VII-K01-01 *)
Lemma compact_closed_piece K H : DecProp -> extset K -> Compact full K ->
  extset H -> inclP H K -> RClosed full K H ->
  Compact full H /\ ClosedQ full H.
(* Restrict open covers and add the complement of the closed piece; use
   Hausdorff separation of a point from a compact set in the full cube.
   Cover complement by cylinders, work pointwise on realized streams. *)
Proof.
intros D EK CK EH HK Closed.
assert (CH : Compact full H).
{ intros U Cov.
  pose (V := fun u => U u \/ forall x, K x -> cylinder u x -> ~ H x).
  assert (A : forall x, K x -> exists u, V u /\ cylinder u x).
  { intros x X. destruct (D (H x)) as [Y|Y].
    - destruct (Cov x Y) as [u [B C]]; exists u; split; [left|]; auto.
    - destruct (Closed x X Y) as [n N]. exists (prefix_word n x); split; [right|apply cylinder_word].
      intros y Y' E. apply (N y Y'), prefix_eq.
      apply cylinder_prefix in E; now rewrite prefix_length in E. }
  destruct (CK V A) as [us [F G]]. exists (filter (fun u => truth_bit D (U u)) us).
  split.
  - apply Forall_forall; intros u I'. apply filter_In in I' as [_ E]; now apply truth_bit_spec in E.
  - intros x X. destruct (G x (HK x X)) as [u [B I']].
    rewrite Forall_forall in F; specialize (F u B).
    exists u; split; [|exact I']. apply filter_In; split; auto.
    apply truth_bit_spec. destruct F as [F|F]; auto. exfalso; exact (F x (HK x X) I' X). }
split; [exact CH|apply compact_is_closed; auto].
Qed.
(* VII-K01-02 *)
Lemma restrict_delta K L P : inclP L K -> RDelta full K P -> RDelta full L P.
Proof.
intros Incl [A B].
assert (R : forall P, RSigma full K P -> RSigma full L P).
{ intros Q [H [C E]]. exists H; split.
  - intros j x X P'. destruct (C j x (Incl x X) P') as [n N].
    exists n; intros y Y; apply N, Incl, Y.
  - intros x X; apply E, Incl, X. }
split; now apply R.
Qed.
Definition unionK (K L : Pred stream) : Pred stream := fun x => K x \/ L x.
(* VII-K01-03 *)
Lemma glue_compact_pair K L (g : stream -> stream) :
  DecProp -> extset K -> extset L -> Compact full K -> Compact full L ->
  cont_on K g -> cont_on L g ->
  Compact full (unionK K L) /\ cont_on (unionK K L) g.
(* Both pieces are closed in Cantor space. At an overlap maximize the
   two horizons; outside the other closed piece take a disjoint cylinder. *)
Proof.
intros D EK EL CK CL GK GL; split.
- intros U C. destruct (CK U ltac:(intros; apply C; now left)) as [us [A B]].
  destruct (CL U ltac:(intros; apply C; now right)) as [vs [F G]].
  exists (us ++ vs); split; [now apply Forall_app|].
  intros x [X|X].
  + destruct (B x X) as [u [I' J]]; exists u; split; auto using in_or_app.
  + destruct (G x X) as [u [I' J]]; exists u; split; auto using in_or_app.
- intros x X k.
  assert (E : forall H, extset H -> Compact full H -> cont_on H g ->
    exists n, forall y, H y -> pref n x y -> g x k = g y k).
  { intros H Ext C G. destruct (D (H x)) as [H_x|H_x]; [now apply G|].
    destruct (compact_is_closed H D Ext C x I H_x) as [n N].
    exists n; intros y Y P; exfalso; exact (N y I P Y). }
  destruct (E K EK CK GK) as [n A]; destruct (E L EL CL GL) as [m B].
  exists (Nat.max n m); intros y [Y|Y] P.
  + apply (A y Y); eapply pref_weaken; [|exact P]; lia.
  + apply (B y Y); eapply pref_weaken; [|exact P]; lia.
Qed.
(* VII-K01-04 *)
Lemma flatten_pieces {W} (a q : Obs W) g :
  DecProp -> CountChoice -> Lift a (tagged a q) g ->
  (exists H : nat -> Pred stream,
    (forall j, extset (H j) /\ Compact full (H j) /\ cont_on (H j) g) /\
    (forall w, exists j, H j (a w))) -> FiniteCover a q.
(* Enumerate pieces, take finite increasing unions. Each closed piece lies
   in the ambient Hausdorff cube. Glue continuous restrictions on the finite
   closed cover. Project newidx k, then use compact_local_table on the union.
   Pull the increasing cover back to worlds; empty pieces are allowed. *)
Proof.
intros D C Lift' [H [A B]].
pose (K := fix K n := match n with 0 => H 0 | S m => unionK (K m) (H (S m)) end).
assert (PropK : forall m, extset (K m) /\ Compact full (K m) /\ cont_on (K m) g).
{ induction m as [|m [Ext [Com Cont]]]; [apply A|].
  destruct (A (S m)) as [E [F G]]. split.
  - intros x y J; unfold K at 1 2; fold K. unfold unionK. now rewrite (Ext x y J), (E x y J).
  - change (Compact full (unionK (K m) (H (S m))) /\ cont_on (unionK (K m) (H (S m))) g).
    exact (glue_compact_pair _ _ _ D Ext E Com F Cont G). }
exists (fun m w => K m (a w)). split.
- intro m. destruct (PropK m) as [E [F _]].
  intros w _ N. destruct (compact_is_closed (K m) D E F (a w) I N) as [n P].
  exists n; intros v _; apply P; exact I.
- split; [intros m w W'; now left|]. split.
  + intro w. destruct (B w) as [m M]. exists m. destruct m; [exact M|now right].
  + intros m k. destruct (PropK m) as [_ [F G]].
    destruct (compact_local_table full (K m) (fun x => g x (newidx k)) D F) as [p P].
    { intros x X; apply G, X. }
    exists p; intros w W'. change (ev p (full (a w)) = q w k). rewrite (P (a w) W').
    now rewrite (Lift' w (newidx k)), read_new.
Qed.
(* VII-K01-05 *)
Lemma jr_to_finite_cover {W} (a q : Obs W) : DecProp -> CountChoice ->
  JRcompact -> SigmaCompact a -> GraphCriterion a q -> FiniteCover a q.
(* For a relatively open test on the expanded profile use in particular
   restrictions of ambient opens. Apply JR on each old compact L_j,
   combine the countably chosen decompositions indexed by (j,i). *)
Proof.
intros D C JR [L [Props Exhaust]] [_ [g [Ext [Lift' Del]]]].
apply (flatten_pieces a q g D C Lift').
assert (E : forall i, Pieces (L i) g).
{ intro i; destruct (Props i) as [Comp Ex]. apply JR; auto.
  intros O Op. apply (restrict_delta (Realizes a)).
  - intros x X. apply Exhaust; now exists i.
  - apply Del. intros x _ X. destruct (Op x I X) as [n N].
    exists n; intros y _; apply N; exact I. }
destruct (C (nat -> Pred stream) _ E) as [H J].
exists (fun n => match Cantor.of_nat n with (i,j) => H i j end). split.
- intro n; destruct (Cantor.of_nat n) as [i j].
  destruct (Props i) as [CL EL]. destruct (proj1 (J i) j) as [In' [Closed [E' Cont]]].
  split; [exact E'|]. split; [|exact Cont].
  exact (proj1 (compact_closed_piece _ _ D EL CL E' In' Closed)).
- intro w. assert (X : Realizes a (a w)) by (exists w; intro i; reflexivity).
  apply Exhaust in X as [i I']. destruct (proj2 (J i) _ I') as [j J'].
  exists (Cantor.to_nat (i,j)); now rewrite Cantor.cancel_of_to.
Qed.
(* VII-K01-06 *)
Theorem t09_conditional {W} (a q : Obs W) : DecProp -> CountChoice ->
  JRcompact -> SigmaCompact a ->
  (agrees_level StableQ a (tagged a q) <-> joint a q).
(* Necessity: T05 -> previous lemma -> T08. Sufficiency: T07, with no JR. *)
Proof.
intros D C JR Sig; split.
- intro S'. eapply (cover_joint a q (fun T R H => C T R H)).
  apply (jr_to_finite_cover a q D (fun T R H => C T R H) JR Sig), (t05_graph a q D C), S'.
- apply t07_joint_preserves.
Qed.
