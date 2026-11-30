From SURKVII Require Export Semantics.
Import ListNotations.
From Stdlib Require Import Lia.
Set Universe Polymorphism.
Definition good {W} (a q : Obs W) (f : matrix) :=
  forall w, exists N, forall n k, N <= n -> k <= n -> ev (f n k) (a w) = q w k.
Definition joint {W} (a q : Obs W) := exists f, good a q f.
Definition simulate (f : matrix) (h : nat -> form) m :=
  replace_new (f (schedule m (h m))) (h m).
(* VII-J01-01 *)
Lemma t07_stage {W} (a q : Obs W) f h : good a q f ->
  forall w, exists N, forall m, N <= m ->
  ev (simulate f h m) (a w) = ev (h m) (tagged a q w).
(* Choose N from good. schedule_bounds gives BOTH r>=m and k<=r.
   Apply replace_correct at r. There is no monotone schedule hypothesis. *)
Proof.
intros G w. destruct (G w) as [N H]. exists N. intros m M.
unfold simulate. apply replace_correct. intros k K.
destruct (schedule_bounds m (h m)) as [R B]. apply H; [lia|auto].
Qed.
Lemma read_old {W} (a q : Obs W) w k : tagged a q w (oldidx k) = a w k.
Proof. unfold tagged; now rewrite (proj1 (slots k)). Qed.
Lemma read_new {W} (a q : Obs W) w k : tagged a q w (newidx k) = q w k.
Proof. unfold tagged; now rewrite (proj2 (slots k)). Qed.
Lemma eval_old {W} (a q : Obs W) w p :
  ev (subst (fun i => Var (oldidx i)) p) (tagged a q w) = ev p (a w).
Proof. rewrite ev_subst; apply ev_local; intros i _; apply read_old. Qed.
Lemma embed_stable {W} (a q : Obs W) P : StableQ a P -> StableQ (tagged a q) P.
Proof.
  intros [h H]. exists (fun n => subst (fun i => Var (oldidx i)) (h n)).
  intro w. destruct (H w) as [N E]. exists N. intros n L. rewrite eval_old. auto.
Qed.

(* VII-J01-02 *)
Theorem t07_joint_preserves {W} (a q : Obs W) :
  joint a q -> agrees_level StableQ a (tagged a q).
Proof.
intros [f G] P; split; [apply embed_stable|].
intros [h H]. exists (simulate f h). intro w.
destruct (H w) as [N E]. destruct (t07_stage a q f h G w) as [M F].
exists (Nat.max N M). intros n L. rewrite F by lia. apply E; lia.
Qed.
(* VII-J01-03 *)
Lemma joint_implies_saturated {W} (a q : Obs W) :
  joint a q -> bitcols DetQ a q.
Proof.
intros [f G] k w v E. unfold atomP.
destruct (G w) as [N H]; destruct (G v) as [M J].
pose (n := Nat.max k (Nat.max N M)).
rewrite <- (H n k), <- (J n k) by (unfold n; lia).
rewrite (ev_local (f n k) (a w) (a v)) by (intros i _; apply E).
tauto.
Qed.
