(* SURK-V: epistemic supplementation over a fixed universe of worlds. *)
Set Universe Polymorphism.
Definition subset {W : Type} (B D : W -> Prop) :=
  forall w, B w -> D w.
Definition same {W : Type} (B D : W -> Prop) :=
  forall w, B w <-> D w.
Definition upd {W : Type} (B C : W -> Prop) :=
  fun w => B w /\ C w.
Definition image {W T : Type} (t : W -> T) (B : W -> Prop) :=
  fun x => exists w, B w /\ t w = x.
Definition knows {W T : Type} (t : W -> T) (B : W -> Prop)
  (P : T -> Prop) := forall w, B w -> P (t w).
Definition theory_le {W T : Type} (t : W -> T) (B D : W -> Prop) :=
  forall P, knows t B P -> knows t D P.

Section Main.
Context {W T : Type} (t : W -> T).
Theorem knowledge_sound B P w :
  B w -> knows t B P -> P (t w).
Proof. intros Hw H; apply H, Hw. Qed.
Theorem update_monotone B C :
  theory_le t B (upd B C).
Proof. intros P H w [HB HC]; apply H, HB. Qed.
Theorem update_truth (B : W -> Prop) C w :
  B w -> C w -> upd B C w.
Proof. intros HB HC; split; assumption. Qed.
Theorem update_identity (B : W -> Prop) C :
  subset B C -> same (upd B C) B.
Proof. intros H w; split; [intros [HB HC]; exact HB|intro HB; split; auto]. Qed.
Theorem update_comm (B : W -> Prop) C D :
  same (upd (upd B C) D) (upd (upd B D) C).
Proof. intro w; unfold upd; tauto. Qed.
Theorem update_assoc (B : W -> Prop) C D :
  same (upd (upd B C) D) (upd B (upd C D)).
Proof. intro w; unfold upd; tauto. Qed.
Theorem update_idempotent (B : W -> Prop) C :
  same (upd (upd B C) C) (upd B C).
Proof. intro w; unfold upd; tauto. Qed.
Theorem image_mono B D :
  subset B D -> subset (image t B) (image t D).
Proof. intros H x [w [HB E]]; exists w; split; auto. Qed.
Theorem theory_image B D :
  theory_le t B D <-> subset (image t D) (image t B).
Proof.
 split.
 - intros H x [w [HD E]]. subst x.
   apply (H (image t B)).
   + intros v HB. exists v; split; [exact HB|reflexivity].
   + exact HD.
 - intros H P HP w HD.
   assert (I : image t D (t w)).
   { exists w; split; [exact HD|reflexivity]. }
   destruct (H _ I) as [v [HB E]].
   rewrite <- E; apply HP, HB.
Qed.
Theorem removed_value_gain B D x :
  image t B x -> ~ image t D x ->
  exists P, knows t D P /\ ~ knows t B P.
Proof.
 intros [w [HB E]] Hnone. exists (image t D). split.
 - intros v HD; exists v; split; [exact HD|reflexivity].
 - intro H. apply Hnone. rewrite <- E. apply H, HB.
Qed.
Theorem gain_with_counterexample B D P w :
  knows t D P -> B w -> ~ P (t w) ->
  image t B (t w) /\ ~ image t D (t w).
Proof.
 intros HP HB Hnot. split.
 - exists w; split; [exact HB|reflexivity].
 - intros [v [HD E]]. apply Hnot. rewrite <- E. apply HP, HD.
Qed.
Theorem image_target_update B (P : T -> Prop) :
  same (image t (upd B (fun w => P (t w))))
       (upd (image t B) P).
Proof.
 intro x; split.
 - intros [w [[HB HP] E]]. split.
   + exists w; split; assumption.
   + rewrite <- E; exact HP.
 - intros [[w [HB E]] HP]. exists w; split.
   + split; [exact HB|rewrite E; exact HP].
   + exact E.
Qed.
Theorem image_intersection_inclusion B C :
  subset (image t (upd B C)) (upd (image t B) (image t C)).
Proof.
 intros x [w [[HB HC] E]]. split; exists w; split; assumption.
Qed.
Theorem nonrecovering_update (B : W -> Prop) C w :
  ~ B w -> ~ upd B C w.
Proof. intros H [HB HC]; apply H, HB. Qed.
End Main.

Section Future.
Context {W T R : Type} (t : W -> T) (r : W -> R).
Definition joint (w : W) := (t w,r w).
Theorem future_from_joint B D :
 same (image joint B) (image joint D) ->
 forall H : R -> Prop,
 same (image t (upd B (fun w => H (r w))))
      (image t (upd D (fun w => H (r w)))).
Proof.
 intros E H x; split.
 - intros [w [[HB HR] Et]].
   assert (I : image joint B (joint w)).
   { exists w; split; [exact HB|reflexivity]. }
   destruct (proj1 (E _) I) as [v [HD Ev]].
   unfold joint in Ev.
   pose proof (f_equal fst Ev) as A.
   pose proof (f_equal snd Ev) as C. simpl in A,C.
   exists v; split; [split; [exact HD|rewrite C; exact HR]|rewrite A; exact Et].
 - intros [w [[HD HR] Et]].
   assert (I : image joint D (joint w)).
   { exists w; split; [exact HD|reflexivity]. }
   destruct (proj2 (E _) I) as [v [HB Ev]].
   unfold joint in Ev.
   pose proof (f_equal fst Ev) as A.
   pose proof (f_equal snd Ev) as C. simpl in A,C.
   exists v; split; [split; [exact HB|rewrite C; exact HR]|rewrite A; exact Et].
Qed.
Theorem joint_from_singletons B D :
 (forall y : R,
 same (image t (upd B (fun w => r w = y)))
      (image t (upd D (fun w => r w = y)))) ->
 same (image joint B) (image joint D).
Proof.
 intros H z; split.
 - intros [w [HB E]].
   assert (I : image t (upd B (fun v => r v = r w)) (t w)).
   { exists w; split; [split; [exact HB|reflexivity]|reflexivity]. }
   destruct (proj1 (H (r w) (t w)) I) as [v [[HD Er] Et]].
   exists v; split; [exact HD|]. unfold joint in *. rewrite Et, Er; exact E.
 - intros [w [HD E]].
   assert (I : image t (upd D (fun v => r v = r w)) (t w)).
   { exists w; split; [split; [exact HD|reflexivity]|reflexivity]. }
   destruct (proj2 (H (r w) (t w)) I) as [v [[HB Er] Et]].
   exists v; split; [exact HB|]. unfold joint in *. rewrite Et, Er; exact E.
Qed.
Theorem future_equivalence B D :
 same (image joint B) (image joint D) <->
 forall H : R -> Prop,
 same (image t (upd B (fun w => H (r w))))
      (image t (upd D (fun w => H (r w)))).
Proof.
 split; [apply future_from_joint|].
 intro H. apply joint_from_singletons. intro y.
 exact (H (fun w => w = y)).
Qed.
End Future.

Section Observation.
Context {W O T Z : Type} (o : W -> O) (t : W -> T).
Theorem computed_observation_redundant (B : W -> Prop) (f : O -> Z) k :
 (forall w, B w -> o w = k) ->
 same (upd B (fun w => f (o w) = f k)) B.
Proof.
 intro H. apply update_identity. intros w HB. rewrite (H w HB); reflexivity.
Qed.
Definition determines (B : W -> Prop) :=
 forall w v, B w -> B v -> o w = o v -> t w = t v.
Theorem determines_refine B D :
 subset D B -> determines B -> determines D.
Proof. intros S H w v Hw Hv E; apply H; auto. Qed.
Theorem decoder_determines B (d : O -> T) :
 (forall w, B w -> d (o w) = t w) -> determines B.
Proof.
 intros H w v Hw Hv E. rewrite <- (H w Hw), <- (H v Hv), E; reflexivity.
Qed.
Theorem determined_graph_unique B k x y :
 determines B ->
 (exists w, B w /\ o w = k /\ t w = x) ->
 (exists v, B v /\ o v = k /\ t v = y) -> x = y.
Proof.
 intros H [w [Hw [Ew Tw]]] [v [Hv [Ev Tv]]].
 rewrite <- Tw, <- Tv. apply H; [exact Hw|exact Hv|].
 rewrite Ew, Ev; reflexivity.
Qed.
End Observation.

Section Rectangle.
Context {A Z : Type} (a0 : A -> Prop) (z0 C : Z -> Prop).
Definition box (p : A * Z) := a0 (fst p) /\ z0 (snd p).
Theorem rectangular_no_gain :
 (exists z, z0 z /\ C z) ->
 same (image (@fst A Z) (upd box (fun p => C (snd p)))) a0.
Proof.
 intros [z [Hz HC]] x; split.
 - intros [[a q] [[[Ha Hq] Hcq] E]]. simpl in *. subst a; exact Ha.
 - intro Ha. exists (x,z). split; [split; [split; assumption|exact HC]|reflexivity].
Qed.
End Rectangle.
