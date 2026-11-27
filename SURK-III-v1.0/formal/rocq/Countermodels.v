From GSF Require Import System Reach Abstraction Product.
Inductive Three := a | b | c.
Definition observe (x : Three) : bool := match x with c => true | _ => false end.
Inductive edge : Three -> unit -> Three -> Prop := only_edge : edge a tt c.
Definition example_system : TS Three unit :=
  {| initial := fun x => x = a; step := edge |}.
Example C01_equal_observation : observe a = observe b.
Proof. reflexivity. Qed.
Example C01_not_stable : ~ stable_fibers example_system observe.
Proof.
  intros H.
  assert (Ha : next example_system observe a tt true).
  { exists c. split; [exact only_edge | reflexivity]. }
  pose proof (proj1 (H a b tt true eq_refl) Ha) as Hb.
  destruct Hb as [y [Hy _]]. inversion Hy.
Qed.
Example C01_no_exact_abstraction : ~ exists r, exact_step example_system observe r.
Proof.
  intros H. apply C01_not_stable. exact (proj2 (T04_exact example_system observe) H).
Qed.
Definition loop_system : TS bool unit :=
  {| initial := fun x => x = false; step := fun x _ y => x = false /\ y = false |}.
Example C06_goal_unreachable : ~ reachable loop_system true.
Proof.
  intros H.
  assert (Hi : forall x, reachable loop_system x -> x = false).
  { apply T01_invariant.
    - intros x E. exact E.
    - intros x l y _ [_ E]. exact E. }
  discriminate (Hi true H).
Qed.
