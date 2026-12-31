(* IX, 3.10 and 3.13. All information from the past is in mem. *)
From Stdlib Require Import Lists.List.
From SURKV Require Import Epistemic.
From SURKVI Require Import Joint Profiles.
Import ListNotations.

Section Future.
Context {H W T F : Type} (after : H -> W -> Prop)
        (target : W -> T) (probe : W -> F).

Definition answers h (test : F -> Prop) :=
  image target (upd (after h) (fun w => test (probe w))).

Theorem future_profile h k :
  same (image (joint target probe) (after h)) (image (joint target probe) (after k)) <->
  forall test, same (answers h test) (answers k test).
Proof. exact (future_equivalence target probe (after h) (after k)). Qed.

(* Equality of memberships suffices only with a common enumeration convention. *)
Theorem ordered_filter (table : list T) (f g : T -> bool) :
  (forall t, In t (filter f table) <-> In t (filter g table)) ->
  filter f table = filter g table.
Proof.
  intros Hfg. apply filter_ext_in. intros t I. specialize (Hfg t).
  rewrite !filter_In in Hfg. destruct (f t), (g t); intuition discriminate.
Qed.

Theorem order_matters :
  (forall b, In b [true;false] <-> In b [false;true]) /\
  [true;false] <> [false;true].
Proof. split; [intro b; simpl; tauto|discriminate]. Qed.
End Future.

Section Memory.
Context {H C A M : Type} (legal : H * C -> Prop) (goal : H * C -> A)
        (mem : H -> M).
Definition past (x : H * C) := mem (fst x).
Definition key := pair_obs past (@snd H C).
Definition correct (d : M * C -> A) := forall x, legal x -> d (key x) = goal x.
Definition sufficient := Joint.determines goal key legal.

Theorem agreement_iff :
  sufficient <-> forall h k c, legal (h,c) -> legal (k,c) ->
    mem h = mem k -> goal (h,c) = goal (k,c).
Proof.
  split.
  - intros D h k c U V E. apply D; [exact U|exact V|].
    change ((mem h,c) = (mem k,c)). now rewrite E.
  - intros F [h c] [k b] U V E. change ((mem h,c) = (mem k,b)) in E.
    injection E as Em Ec. subst b. exact (F h k c U V Em).
Qed.

Theorem correct_sufficient d : correct d -> sufficient.
Proof. apply (joint_decoder past snd goal legal d). Qed.

Theorem unique_answers :
  sufficient <-> forall z, Profiles.observed past snd legal z ->
    exists! a, Joint.graph past snd goal legal z a.
Proof. apply joint_unique_on_image. Qed.

Definition separates h k := exists c, legal (h,c) /\ legal (k,c) /\ goal (h,c) <> goal (k,c).

Theorem must_distinguish d h k :
  correct d -> separates h k -> mem h <> mem k.
Proof.
  intros D [c [U [V diff]]] E. apply diff.
  exact (proj1 agreement_iff (correct_sufficient d D) h k c U V E).
Qed.

Theorem state_bound d hs :
  correct d -> NoDup hs ->
  (forall h k, In h hs -> In k hs -> h = k \/ separates h k) ->
  NoDup (map mem hs) /\
  forall states, incl (map mem hs) states -> length hs <= length states.
Proof.
  intros D N diff.
  assert (I : NoDup (map mem hs)).
  { apply NoDup_map_NoDup_ForallPairs; [|exact N].
    intros h k U V E. destruct (diff _ _ U V) as [eq|S]; [exact eq|].
    exfalso. exact (must_distinguish d h k D S E). }
  split; [exact I|]. intros states inc. rewrite <- (length_map mem hs).
  exact (NoDup_incl_length I inc).
Qed.

Section Search.
Context (eqkey : forall x y : M * C, {x = y} + {x <> y})
        (fallback : A) (xs : list (H * C)).
Definition search := lookup_observation key goal eqkey fallback xs.

Theorem search_exact :
  (forall x, In x xs <-> legal x) -> sufficient -> correct search.
Proof. exact (finite_observation_decoder key goal eqkey fallback legal xs). Qed.

Theorem finite_decoder_iff :
  (forall x, In x xs <-> legal x) ->
  (sufficient <-> exists d, correct d).
Proof.
  intro enum. split.
  - intro D. exists search. exact (search_exact enum D).
  - intros [d D]. exact (correct_sufficient d D).
Qed.
End Search.
End Memory.

Section Transformation.
Context {H C A M N : Type} (legal : H * C -> Prop) (goal : H * C -> A)
        (mem : H -> M) (encode : M -> N).
Definition transformed h := encode (mem h).

(* A left inverse only on reachable states is sufficient, but not necessary. *)
Theorem transport_decoder (recover : N -> M) d :
  (forall h c, legal (h,c) -> recover (transformed h) = mem h) ->
  correct legal goal mem d ->
  correct legal goal transformed (fun z => d (recover (fst z),snd z)).
Proof.
  intros inverse D [h c] valid.
  change (d (recover (transformed h),c) = goal (h,c)).
  rewrite (inverse h c valid). exact (D (h,c) valid).
Qed.

(* Even irreversible merging can preserve the specified future answers. *)
Theorem merge_criterion d :
  correct legal goal mem d ->
  (sufficient legal goal transformed <->
   forall h k c, legal (h,c) -> legal (k,c) -> transformed h = transformed k ->
     d (mem h,c) = d (mem k,c)).
Proof.
  intro D. rewrite agreement_iff.
  assert (E : forall h c, legal (h,c) -> d (mem h,c) = goal (h,c))
    by (intros h c; exact (D (h,c))).
  split; intros K h k c U V eq.
  - rewrite (E _ _ U), (E _ _ V). auto.
  - rewrite <- (E _ _ U), <- (E _ _ V). auto.
Qed.
End Transformation.

(* Only completed correct answers are counted. No termination assumption. *)
Theorem reset_bound {H C A : Type} (goal : H * C -> A)
  (output : C -> A -> Prop) (successes : list (H * C)) (continuations : list C) :
  NoDup successes -> incl (map snd successes) continuations ->
  (forall c a b, output c a -> output c b -> a = b) ->
  (forall x, In x successes -> output (snd x) (goal x)) ->
  (forall x y, In x successes -> In y successes -> snd x = snd y ->
     goal x = goal y -> x = y) ->
  length successes <= length continuations.
Proof.
  intros N inc det ok separated.
  rewrite <- (length_map (@snd H C) successes).
  apply NoDup_incl_length; [|exact inc].
  apply NoDup_map_NoDup_ForallPairs; [|exact N].
  intros x y U V E. apply separated; try assumption.
  apply (det (snd x)); [apply ok,U|rewrite E; apply ok,V].
Qed.

(* Same transformed memory, different answers only if a side channel is read. *)
Theorem lost_bit :
  let D := fun _ : bool * unit => True in
  let g := @fst bool unit in
  (~ exists d, correct D g (fun _ => tt) d) /\
  correct D g (fun h => h) fst.
Proof.
  cbn zeta. split.
  - intros [d K]. apply (must_distinguish _ _ _ d true false K);
    [exists tt; repeat split; discriminate|reflexivity].
  - intros [b u] _. reflexivity.
Qed.

Theorem irreversible_safe :
  correct (fun _ => True) (@snd bool bool) (fun _ => tt) snd /\
  ~ exists recover : unit -> bool, forall b : bool, recover tt = b.
Proof.
  split; [intros [h c] _; reflexivity|].
  intros [r E]. specialize (E true) as T. specialize (E false). congruence.
Qed.
