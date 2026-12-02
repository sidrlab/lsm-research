(* SURK-IV: constructive relational profile, without quotient axioms. *)
Set Universe Polymorphism.
Section Core.
Context {X : Type}.
Definition rel := X -> X -> Prop.
Definition sub (R S : rel) := forall x y, R x y -> S x y.
Definition eqv (R : rel) :=
 (forall x, R x x) /\ (forall x y, R x y -> R y x) /\
 (forall x y z, R x y -> R y z -> R x z).
Inductive cl (D : rel) : rel :=
| cr : forall x, cl D x x
| ce : forall x y, D x y -> cl D x y
| cs : forall x y, cl D x y -> cl D y x
| ct : forall x y z, cl D x y -> cl D y z -> cl D x z.
Definition cup (A B : rel) : rel := fun x y => A x y \/ B x y.
Definition cap (A B : rel) : rel := fun x y => A x y /\ B x y.
Definition stable (D : rel) (P : X -> Prop) :=
 forall x y, D x y -> (P x <-> P y).
Definition sat (D R : rel) :=
 forall x x' y y', D x x' -> D y y' -> (R x y <-> R x' y').
Definition twin (R : rel) : rel :=
 fun x y => forall z, (R x z <-> R y z) /\ (R z x <-> R z y).
Theorem cl_eqv D : eqv (cl D).
Proof. repeat split; eauto using cr, cs, ct. Qed.
Theorem cl_least D T : eqv T -> sub D T -> sub (cl D) T.
Proof.
 intros [Hr [Hs Ht]] H x y E. induction E; eauto.
Qed.
Theorem inv_cl D P : stable D P <-> stable (cl D) P.
Proof.
 split.
 - intros H x y E. induction E.
   + split; trivial.
   + apply H; assumption.
   + tauto.
   + tauto.
 - intros H x y E. apply H, ce, E.
Qed.
Theorem common_invariant A B P :
 stable (cl (cup A B)) P <-> stable A P /\ stable B P.
Proof.
 split.
 - intro H; split; intros x y E; apply H; apply ce;
   unfold cup; auto.
 - intros [HA HB]. apply (proj1 (inv_cl (cup A B) P)).
   intros x y [E|E]; auto.
Qed.
Theorem twin_eqv R : eqv (twin R).
Proof.
 split.
 - intros x z; tauto.
 - split.
   + intros x y H z. specialize (H z); tauto.
   + intros x y z H K w. specialize (H w); specialize (K w); tauto.
Qed.
Theorem sat_twin D R : eqv D -> (sat D R <-> sub D (twin R)).
Proof.
 intros [Hr [Hs Ht]]. split.
 - intros H x y E z. split.
   + apply H; [exact E|apply Hr].
   + apply H; [apply Hr|exact E].
 - intros H x x' y y' E F.
   pose proof (proj1 (H x x' E y)) as H1.
   pose proof (proj2 (H y y' F x')) as H2. tauto.
Qed.
Theorem common_sat A B R : eqv A -> eqv B ->
 (sat (cl (cup A B)) R <-> sat A R /\ sat B R).
Proof.
 intros HA HB; split.
 - intro H; split; intros x x' y y' E F; apply H; apply ce;
   unfold cup; auto.
 - intros [H1 H2].
   apply (proj2 (sat_twin (cl (cup A B)) R (cl_eqv (cup A B)))).
   apply cl_least; [apply twin_eqv|].
   intros x y [E|E].
   + exact (proj1 (sat_twin A R HA) H1 x y E).
   + exact (proj1 (sat_twin B R HB) H2 x y E).
Qed.
Theorem cap_eqv A B : eqv A -> eqv B -> eqv (cap A B).
Proof.
 intros [Ar [As At]] [Br [Bs Bt]].
 split.
 - intro x; split; auto.
 - split.
   + intros x y [E F]; split; auto.
   + intros x y z [E F] [G H]; split; eauto.
Qed.
Theorem repair_max E R : eqv E ->
 eqv (cap E (twin R)) /\ sat (cap E (twin R)) R /\
 (forall F, eqv F -> sub F E -> sat F R -> sub F (cap E (twin R))).
Proof.
 intro HE.
 assert (HQ : eqv (cap E (twin R))) by (apply cap_eqv; [exact HE|apply twin_eqv]).
 split; [exact HQ|]. split.
 - apply (proj2 (sat_twin _ _ HQ)). intros x y [_ H]; exact H.
 - intros F HF Hsub Hsat x y E0. split.
   + apply Hsub; exact E0.
   + exact (proj1 (sat_twin F R HF) Hsat x y E0).
Qed.
Theorem repair_order A B R :
 sub (cl (cup (cap A (twin R)) (cap B (twin R))))
     (cap (cl (cup A B)) (twin R)).
Proof.
 apply cl_least.
 - apply cap_eqv; [apply cl_eqv|apply twin_eqv].
 - intros x y [[E T]|[E T]]; split; try exact T;
   apply ce; unfold cup; auto.
Qed.
Theorem operation_cl D (f : X -> X) :
 (forall x y, D x y -> cl D (f x) (f y)) ->
 forall x y, cl D x y -> cl D (f x) (f y).
Proof.
 intros H x y E. induction E; eauto using cr, cs, ct.
Qed.
End Core.
Section Transport.
Context {X Y : Type} (D : X -> X -> Prop) (F : Y -> Y -> Prop) (m : X -> Y).
Theorem transport_cl :
 (forall x y, D x y -> cl F (m x) (m y)) ->
 forall x y, cl D x y -> cl F (m x) (m y).
Proof. intros H x y E; induction E; eauto using cr, cs, ct. Qed.
End Transport.
