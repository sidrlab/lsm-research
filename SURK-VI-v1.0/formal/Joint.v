Set Universe Polymorphism.
Section JointKnowledge.
Context {W A S T : Type} (a : W -> A) (s : W -> S) (t : W -> T).
Definition determines {O : Type} (o : W -> O) (B : W -> Prop) :=
 forall x y, B x -> B y -> o x = o y -> t x = t y.
Definition pair_obs (x : W) := (a x,s x).
Definition graph (B : W -> Prop) (z : A*S) (v : T) :=
 exists x, B x /\ pair_obs x = z /\ t x = v.
Definition witness {O : Type} (o : W -> O) (B : W -> Prop) :=
 exists x y, B x /\ B y /\ o x = o y /\ t x <> t y.
Theorem left_joint B : determines a B -> determines pair_obs B.
Proof.
 intros H x y Hx Hy E. apply H; try assumption.
 exact (f_equal fst E).
Qed.
Theorem right_joint B : determines s B -> determines pair_obs B.
Proof.
 intros H x y Hx Hy E. apply H; try assumption.
 exact (f_equal snd E).
Qed.
Theorem joint_graph B :
 determines pair_obs B <-> forall z v u, graph B z v -> graph B z u -> v=u.
Proof.
 split.
 - intros H z v u [x [Hx [Ex Tx]]] [y [Hy [Ey Ty]]].
   rewrite <- Tx, <- Ty. apply H; try assumption. rewrite Ex,Ey; reflexivity.
 - intros H x y Hx Hy E. apply (H (pair_obs x)).
   + exists x; repeat split; assumption || reflexivity.
   + exists y; repeat split; try assumption; symmetry; exact E.
Qed.
Theorem witness_not_determines O (o : W -> O) B :
 witness o B -> ~ determines o B.
Proof.
 intros [x [y [Hx [Hy [E N]]]]] H. apply N. apply H; assumption.
Qed.
Theorem joint_restrict (B D : W -> Prop) :
 (forall x, D x -> B x) -> determines pair_obs B -> determines pair_obs D.
Proof. intros H K x y Hx Hy E; apply K; auto. Qed.
Theorem joint_decoder B (d : A*S -> T) :
 (forall x, B x -> d (pair_obs x) = t x) -> determines pair_obs B.
Proof.
 intros H x y Hx Hy E. rewrite <- (H x Hx), <- (H y Hy), E; reflexivity.
Qed.
End JointKnowledge.
