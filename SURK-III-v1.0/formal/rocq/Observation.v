(* GSF-T03: constructive graph of the factor on the image; optional
   unique-description assumption for an actual Type-valued function. *)
Section Factorization.
Context {X Y Z : Type} (I : X -> Y) (P : X -> Z).
Definition respects_kernel : Prop := forall x y, I x = I y -> P x = P y.
Definition image : Type := { y : Y | exists x, I x = y }.
Definition obs (x : X) : image := exist _ (I x) (ex_intro _ x eq_refl).
Definition graph (y : image) (z : Z) : Prop :=
  exists x, I x = proj1_sig y /\ P x = z.

Theorem T03_graph : respects_kernel <-> forall y, exists! z, graph y z.
Proof.
  split.
  - intros H [y [x Hx]]. exists (P x). split.
    + exists x. split; [exact Hx | reflexivity].
    + intros z [u [Hu Hz]]. simpl in Hu.
      transitivity (P u).
      * apply H. exact (eq_trans Hx (eq_sym Hu)).
      * exact Hz.
  - intros H x u He.
    destruct (H (obs x)) as [z [Hz Hunique]].
    assert (Hx : graph (obs x) (P x)).
    { exists x. split; reflexivity. }
    assert (Hu : graph (obs x) (P u)).
    { exists u. split; [exact (eq_sym He) | reflexivity]. }
    pose proof (Hunique _ Hx) as Ex.
    pose proof (Hunique _ Hu) as Eu.
    exact (eq_trans (eq_sym Ex) Eu).
Qed.

Definition factors (h : image -> Z) : Prop :=
  forall y x, I x = proj1_sig y -> h y = P x.

Theorem factor_necessary : (exists h, factors h) -> respects_kernel.
Proof.
  intros [h H] x u E.
  pose proof (H (obs x) x eq_refl) as Ex.
  pose proof (H (obs x) u (eq_sym E)) as Eu.
  exact (eq_trans (eq_sym Ex) Eu).
Qed.

Theorem T03_function
  (describe : forall R : Z -> Prop, (exists! z, R z) -> {z : Z | R z}) :
  respects_kernel <-> exists h : image -> Z,
    factors h /\ forall g, factors g -> forall y, h y = g y.
Proof.
  split.
  - intros H.
    pose proof (proj1 T03_graph H) as Hgraph.
    exists (fun y => proj1_sig (describe (graph y) (Hgraph y))).
    assert (Hf : factors (fun y => proj1_sig (describe (graph y) (Hgraph y)))).
    { intros y x E.
      destruct (describe (graph y) (Hgraph y)) as [z [u [Eu Ez]]].
      simpl. transitivity (P u).
      - exact (eq_sym Ez).
      - apply H. exact (eq_trans Eu (eq_sym E)). }
    split; [exact Hf |].
    intros g Hg y. destruct y as [y [x E]].
    transitivity (P x).
    + apply Hf. exact E.
    + symmetry. apply Hg. exact E.
  - intros [h [H _]]. apply factor_necessary. exists h. exact H.
Qed.
End Factorization.
