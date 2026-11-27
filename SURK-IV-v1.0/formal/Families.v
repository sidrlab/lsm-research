From SURKIV Require Import Invariant Factor.
Set Universe Polymorphism.

Definition family_union {X I} (E : I -> @rel X) : rel :=
  fun x y => exists i, E i x y.
Definition common {X I} (E : I -> @rel X) := cl (family_union E).
Definition intersection {X I} (E : I -> @rel X) : rel :=
  fun x y => forall i, E i x y.

Theorem intersection_eqv {X I} (E : I -> @rel X) :
  (forall i, eqv (E i)) -> eqv (intersection E).
Proof.
  intro H. split; [intros x i; apply (proj1 (H i)) |]. split.
  - intros x y xy i. apply (proj1 (proj2 (H i))), xy.
  - intros x y z xy yz i. eapply (proj2 (proj2 (H i))); [apply xy | apply yz].
Qed.

Theorem common_least_family {X I} (E : I -> @rel X) T :
  eqv T -> (sub (common E) T <-> forall i, sub (E i) T).
Proof.
  intro HT. split.
  - intros H i x y edge. apply H, ce. exists i; exact edge.
  - intro H. apply cl_least; [exact HT |]. intros x y [i edge]. apply (H i), edge.
Qed.

Theorem common_function_family {X I Z} (E : I -> @rel X) (h : X -> Z) :
  sub (common E) (kernel h) <-> forall i, sub (E i) (kernel h).
Proof. apply common_least_family, kernel_eqv. Qed.

(* The joint observation is the dependent tuple of all outputs, compared
   pointwise. This avoids assuming equality of dependent functions. *)
Definition joint_equal {I} {Y : I -> Type} (u v : forall i, Y i) :=
  forall i, u i = v i.

Theorem joint_observations {X I} {Y : I -> Type} (obs : forall i, X -> Y i) :
  forall (F : @rel X),
  (forall x y, F x y -> joint_equal (fun i => obs i x) (fun i => obs i y)) <->
  forall i, sub F (kernel (obs i)).
Proof.
  intro F. split.
  - intros H i x y edge. exact (H x y edge i).
  - intros H x y edge i. exact (H i x y edge).
Qed.

Theorem common_saturation_family {X I} (E : I -> @rel X) R :
  (forall i, eqv (E i)) -> (sat (common E) R <-> forall i, sat (E i) R).
Proof.
  intro HE. split.
  - intros H i x x' y y' A B. apply H; apply ce; exists i; assumption.
  - intro H. apply (proj2 (sat_twin _ R (cl_eqv _))).
    apply (proj2 (common_least_family E _ (twin_eqv R))).
    intro i. exact (proj1 (sat_twin _ R (HE i)) (H i)).
Qed.

Definition structural_kernel {X K} (R : K -> @rel X) :=
  intersection (fun k => twin (R k)).

Theorem structural_kernel_eqv {X K} (R : K -> @rel X) : eqv (structural_kernel R).
Proof. apply intersection_eqv. intro k; apply twin_eqv. Qed.

Theorem signature_saturation {X K} (R : K -> @rel X) F :
  eqv F -> ((forall k, sat F (R k)) <-> sub F (structural_kernel R)).
Proof.
  intro HF. split.
  - intros H x y edge k. exact (proj1 (sat_twin F _ HF) (H k) x y edge).
  - intros H k. apply (proj2 (sat_twin F _ HF)). intros x y edge. apply H, edge.
Qed.

Theorem signature_repair {X K} (E : @rel X) (R : K -> rel) :
  eqv E -> let repaired := cap E (structural_kernel R) in
  eqv repaired /\ (forall k, sat repaired (R k)) /\
  forall F, eqv F -> sub F E -> (forall k, sat F (R k)) -> sub F repaired.
Proof.
  intro HE. simpl.
  pose proof (cap_eqv E _ HE (structural_kernel_eqv R)) as HR.
  split; [exact HR |]. split.
  - apply (proj2 (signature_saturation R _ HR)). intros x y [_ H]; exact H.
  - intros F HF FE FS x y H. split; [apply FE, H |].
    exact (proj1 (signature_saturation R F HF) FS x y H).
Qed.

Theorem family_repair_order {X I K} (E : I -> @rel X) (R : K -> rel) :
  sub (common (fun i => cap (E i) (structural_kernel R)))
      (cap (common E) (structural_kernel R)).
Proof.
  apply cl_least; [apply cap_eqv; [apply cl_eqv | apply structural_kernel_eqv] |].
  intros x y [i [edge H]]. split; [apply ce; exists i; exact edge | exact H].
Qed.

Theorem transported_invariant {X Y Z} D F (m : X -> Y) (h : Y -> Z) :
  (forall x y, D x y -> cl F (m x) (m y)) -> sub (cl F) (kernel h) ->
  sub (cl D) (kernel (fun x => h (m x))).
Proof.
  intros edges H x y path. apply H. exact (transport_cl D F m edges x y path).
Qed.

Theorem context_restriction {X I} (U : X -> Prop) (E : I -> @rel X) :
  forall (x y : {z : X | U z}),
  common (fun i a b => E i (proj1_sig a) (proj1_sig b)) x y ->
  common E (proj1_sig x) (proj1_sig y).
Proof.
  apply transport_cl. intros x y [i edge]. apply ce. exists i; exact edge.
Qed.

(* For the actual image of an observation the surjection is automatic.
   A unique graph uses Prop-valued existence, even without a section. *)
Definition factors_on_image {X Q Z} (q : X -> Q) (h : X -> Z) :=
  forall u, (exists x, q x = u) -> exists! z, factor_graph q h u z.

Lemma image_factor_criterion {X Q Z} (q : X -> Q) (h : X -> Z) :
  factors_on_image q h <-> sub (kernel q) (kernel h).
Proof.
  split.
  - intros H x y same. destruct (H (q x) (ex_intro _ x eq_refl)) as [z [_ uniq]].
    transitivity z.
    + symmetry. apply uniq. exists x; auto.
    + apply uniq. exists y. split; [symmetry; exact same | reflexivity].
  - intros H u [x <-]. exists (h x). split; [exists x; auto |].
    intros z [y [E <-]]. apply H. symmetry. exact E.
Qed.

Theorem common_factor_family {X I Z Q} {Y : I -> Type}
  (obs : forall i, X -> Y i) (q : X -> Q) (h : X -> Z) :
  (forall x y, q x = q y <-> common (fun i => kernel (obs i)) x y) ->
  (factors_on_image q h <-> forall i, factors_on_image (obs i) h).
Proof.
  intro exactQ. split.
  - intros H i. apply image_factor_criterion. intros x y E.
    apply (proj1 (image_factor_criterion q h) H), exactQ, ce. exists i; exact E.
  - intro H. apply image_factor_criterion. intros x y E.
    apply (proj2 (common_function_family (fun i => kernel (obs i)) h));
      [intro i; apply image_factor_criterion, H | apply exactQ; exact E].
Qed.

Theorem paired_observation {X Y Z} (obs : X -> Y) (profile : X -> Z) x y :
  kernel (fun t => (obs t, profile t)) x y <-> cap (kernel obs) (kernel profile) x y.
Proof. unfold kernel, cap. split; [intro E; inversion E; auto | intros [-> ->]; reflexivity]. Qed.

Theorem incompatible_common_factor {X I K Q} (E : I -> @rel X) (R : K -> rel)
  (q : X -> Q) :
  (forall i, sub (E i) (kernel q)) -> (forall k, sat (kernel q) (R k)) ->
  sub (common E) (structural_kernel R).
Proof.
  intros refines exactR x y path.
  apply (proj1 (signature_saturation R _ (kernel_eqv q)) exactR).
  exact (proj2 (common_function_family E q) refines x y path).
Qed.

Theorem descended_operation {X Q} (q : X -> Q) (s : Q -> X) D (f : X -> X) :
  (forall u, q (s u) = u) -> (forall x y, q x = q y <-> cl D x y) ->
  (forall x y, D x y -> cl D (f x) (f y)) ->
  exists g : Q -> Q, (forall x, g (q x) = q (f x)) /\
    forall g', (forall x, g' (q x) = q (f x)) -> forall u, g' u = g u.
Proof.
  intros section exactQ edges. apply (factor_with_representative q _ s section).
  intros x y same. apply exactQ, (operation_cl D f edges), exactQ, same.
Qed.
