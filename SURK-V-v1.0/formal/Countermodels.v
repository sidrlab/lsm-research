From Stdlib Require Import Lists.List Bool.Bool.
From SURKV Require Import Epistemic Knowledge Evidence Revision Certificates.
Import ListNotations.

Definition World := (bool * bool)%type.
Definition universe {X : Type} (_ : X) := True.
Definition object := @fst bool bool.
Definition future := @snd bool bool.
Definition zero (x : bool) := x = false.
Definition first_zero (w : World) := zero (object w).
Definition second_zero (w : World) := zero (future w).

Theorem c01_strict_world_no_gain :
  upd universe second_zero (false,false) /\
  ~ upd universe second_zero (true,true) /\
  same (image object (upd universe second_zero)) (image object universe).
Proof.
  split; [split; [exact I | reflexivity] |]. split; [intros [_ H]; discriminate H |].
  intro x; split; intros _.
  - exists (x,false); split; [exact I | reflexivity].
  - exists (x,false); split; [split; [exact I | reflexivity] | reflexivity].
Qed.

Definition false_report (_ : unit) (w : bool) := w = true.

Theorem c02_false_consistent_retractable :
  let prior := @universe bool in
  let old := replay prior false_report [tt] in
  let revised := replay prior false_report [] in
  (exists w, old w) /\ ~ old false /\
  knows (fun w => w) old (fun x => x = true) /\
  revised false /\ ~ knows (fun w => w) revised (fun x => x = true).
Proof.
  simpl. assert (ok : replay universe false_report [tt] true).
  { split; [exact I | intros i _; reflexivity]. }
  assert (excluded : forall w, replay universe false_report [tt] w -> w = true).
  { intros w [_ H]. apply (H tt). left; reflexivity. }
  assert (restored : replay universe false_report [] false).
  { apply (proj2 (replay_empty _ _ false)); exact I. }
  split; [exists true; exact ok |]. split; [intro H; discriminate (excluded false H) |].
  split; [exact excluded |]. split; [exact restored |].
  intro H. discriminate (H false restored).
Qed.

Theorem c03_projection_intersection :
  let t := fun _ : bool => false in
  let B := fun w => w = false in let C := fun w => w = true in
  image t B false /\ image t C false /\ ~ image t (upd B C) false.
Proof.
  simpl. split; [exists false; auto |].
  split; [exists true; auto |]. intros [w [[H K] _]]. congruence.
Qed.

Definition diagonal (w : World) := object w = future w.
Definition off_diagonal (w : World) := object w <> future w.
Definition common_actual (w : World) := diagonal w \/ w = (true,false).

Lemma diagonal_images :
  same (image object diagonal) (image object off_diagonal) /\
  same (image future diagonal) (image future off_diagonal).
Proof.
  split; intro x; split; intros _.
  - exists (x,negb x). destruct x; split; [discriminate | reflexivity | discriminate | reflexivity].
  - exists (x,x); split; reflexivity.
  - exists (negb x,x). destruct x; split; [discriminate | reflexivity | discriminate | reflexivity].
  - exists (x,x); split; reflexivity.
Qed.

Theorem c04_future_loss :
  same (image object diagonal) (image object off_diagonal) /\
  same (image future diagonal) (image future off_diagonal) /\
  same (image object (upd diagonal second_zero)) zero /\
  same (image object (upd off_diagonal second_zero)) (fun x => x = true).
Proof.
  destruct diagonal_images as [Ht Hr]. split; [exact Ht |]. split; [exact Hr |].
  split; intro x; split.
  - intros [[a b] [[E R] <-]]. unfold diagonal, second_zero, zero, object, future in *; simpl in *; congruence.
  - intros ->. exists (false,false). repeat split.
  - intros [[a b] [[E R] <-]]. destruct a,b; try reflexivity; exfalso; auto; try discriminate R.
  - intros ->. exists (true,false). split; [split; [discriminate | reflexivity] | reflexivity].
Qed.

Theorem c04_common_actual :
  common_actual (false,false) /\ diagonal (false,false) /\
  same (image object common_actual) (image object diagonal) /\
  same (image future common_actual) (image future diagonal) /\
  image object (upd common_actual second_zero) true /\
  ~ image object (upd diagonal second_zero) true.
Proof.
  split; [left; reflexivity |]. split; [reflexivity |].
  assert (all : forall x, diagonal (x,x) /\ common_actual (x,x)) by (intro; split; [|left]; reflexivity).
  split; [intro x; split; intros _; exists (x,x); split; [apply all|reflexivity|apply all|reflexivity] |].
  split; [intro x; split; intros _; exists (x,x); split; [apply all|reflexivity|apply all|reflexivity] |].
  split.
  - exists (true,false). split; [split; [right |] |]; reflexivity.
  - intro H. destruct c04_future_loss as [_ [_ [E _]]]. discriminate (proj1 (E true) H).
Qed.

Theorem c05_inexpressible_gain :
  let t := fun w : bool => w in
  let L := fun P : bool -> Prop => forall x, P x in
  removed t universe zero /\ gain t universe zero /\
  restricted_le t L zero universe.
Proof.
  simpl. assert (old : image (fun w => w) universe true) by (exists true; auto; split; [exact I | reflexivity]).
  assert (gone : ~ image (fun w => w) zero true) by (intros [w [E eqw]]; unfold zero in E; simpl in eqw; congruence).
  split; [exists true; auto |]. split; [eapply removed_value_gain; eassumption |].
  intros P valid _ w _. apply valid.
Qed.

Definition either_bit (w : World) := orb (object w) (future w).

Theorem c06_joint_evidence :
  upd first_zero second_zero (false,false) /\
  (forall x, image either_bit first_zero x /\ image either_bit second_zero x) /\
  same (image either_bit (upd first_zero second_zero)) zero.
Proof.
  split; [split; reflexivity |]. split.
  - intro x. split.
    + exists (false,x). split; reflexivity.
    + exists (x,false). split; [reflexivity | destruct x; reflexivity].
  - intro x; split.
    + intros [[a b] [[Ea Eb] <-]]. change (a = false) in Ea.
      change (b = false) in Eb. subst. reflexivity.
    + intros ->. exists (false,false). repeat split.
Qed.

(* Both reports discard exactly the bad world. Each singleton is minimal
   by inclusion, although their acquisition costs differ. *)
Theorem minimal_can_cost_more :
  let t := fun w : bool => w in let C := fun _ : bool => zero in
  let price := fun i : bool => if i then 2 else 1 in
  minimal_cover t universe C zero [true] /\
  minimal_cover t universe C zero [false] /\
  total_cost price [false] < total_cost price [true].
Proof.
  simpl. assert (single : forall i : bool,
    minimal_cover (fun w : bool => w) universe (fun _ : bool => zero) zero [i]).
  { intro i. split.
    - intros w _ bad. exists i; split; [left; reflexivity | exact bad].
    - intros u included good j [<-|never]; [|contradiction].
      destruct (good true I ltac:(discriminate)) as [k [mem _]].
      destruct (included k mem) as [<-|never]; [exact mem | contradiction]. }
  split; [apply single |]. split; [apply single | repeat constructor].
Qed.
