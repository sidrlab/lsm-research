From Stdlib Require Import List Bool Ring Lia Logic.Eqdep_dec.
From SURKVI Require Import Joint.
Import ListNotations.
Set Universe Polymorphism.

Section JointProfile.
Context {W A S T : Type} (a : W -> A) (s : W -> S) (t : W -> T)
        (B : W -> Prop).
Let obs := pair_obs a s.
Definition observed (z : A*S) := exists x, B x /\ obs x = z.

(* VI-T01. The value graph on the image is total and single-valued. *)
Theorem joint_unique_on_image :
  determines t obs B <->
  forall z, observed z -> exists! v, graph a s t B z v.
Proof.
  split.
  - intros det z [x [Hx Ex]]. exists (t x). split.
    + exists x; auto.
    + intros y Hy. apply (proj1 (joint_graph a s t B) det z).
      * exists x; auto.
      * exact Hy.
  - intros values x y Hx Hy E.
    destruct (values (obs x)) as [v [_ unique]].
    + exists x; auto.
    + transitivity v.
      * symmetry. apply unique. exists x; auto.
      * apply unique. exists y. split; [exact Hy|]. split; [symmetry; exact E|reflexivity].
Qed.

(* A representative is supplied only on the observed image. *)
Definition image_pair := {z : A*S | observed z}.
Definition representative := forall z : image_pair,
  {w : W | B w /\ obs w = proj1_sig z}.
Definition representative_decoder (rep : representative) (z : image_pair) : T :=
  t (proj1_sig (rep z)).

Theorem representative_decoder_exact (rep : representative) :
  determines t obs B ->
  forall (z : image_pair) x, B x -> obs x = proj1_sig z ->
    representative_decoder rep z = t x.
Proof.
  intros det z x Hx Ex. unfold representative_decoder.
  destruct (rep z) as [w [Hw Ew]]. simpl. apply det; auto. now rewrite Ew, Ex.
Qed.

Definition strict_joint :=
  determines t obs B /\ ~ determines t a B /\ ~ determines t s B.

Theorem strict_joint_from_witnesses :
  determines t obs B -> witness t a B -> witness t s B -> strict_joint.
Proof.
  intros det left right. split; [exact det|]. split;
    eapply witness_not_determines; eassumption.
Qed.

(* VI-T02. Only extraction of witnesses from negative statements uses EM. *)
Theorem classical_witness {O} (o : W -> O) :
  (forall P : Prop, P \/ ~P) -> ~ determines t o B -> witness t o B.
Proof.
  intros em fails. destruct (em (witness t o B)) as [yes|none]; [exact yes|].
  exfalso. apply fails. intros x y Hx Hy E.
  destruct (em (t x = t y)) as [eqt|neqt]; [exact eqt|].
  exfalso. apply none. exists x,y; auto.
Qed.

Theorem classical_strict_joint_iff :
  (forall P : Prop, P \/ ~P) ->
  (strict_joint <-> determines t obs B /\ witness t a B /\ witness t s B).
Proof.
  intro em. split.
  - intros [det [left right]]. split; [exact det|]. split; apply classical_witness; assumption.
  - intros [det [left right]]. now apply strict_joint_from_witnesses.
Qed.
End JointProfile.

Definition xor_value (x : bool*bool) := xorb (fst x) (snd x).

Theorem xor_strict_joint : strict_joint fst snd xor_value (fun _ => True).
Proof.
  apply strict_joint_from_witnesses.
  - intros [a s] [b t] _ _ [= -> ->]; reflexivity.
  - exists (false,false), (false,true). repeat split; discriminate.
  - exists (false,false), (true,false). repeat split; discriminate.
Qed.

Theorem restriction_can_lose_strictness :
  ~ strict_joint fst snd xor_value (fun x => snd x = false).
Proof.
  intros [_ [fails _]]. apply fails.
  intros [a s] [b t] Hs Ht Ha. cbn in Hs,Ht,Ha. now subst.
Qed.

(* Finite edge data allow construction of single-coordinate decoders without
   any global choice principle. The fallback covers absent observations. *)
Section FiniteDecoder.
Context {W O T : Type} (o : W -> O) (t : W -> T)
        (same : forall x y : O, {x=y}+{x<>y}) (fallback : T).
Fixpoint lookup_observation (xs : list W) (v : O) : T :=
  match xs with
  | [] => fallback
  | x :: tail => if same (o x) v then t x else lookup_observation tail v
  end.

Lemma lookup_observation_correct xs (x : W) :
  In x xs ->
  (forall y, In y xs -> o y = o x -> t y = t x) ->
  lookup_observation xs (o x) = t x.
Proof.
  induction xs as [|y xs IH]; simpl; [tauto|].
  intros mem det. destruct (same (o y) (o x)) as [E|N].
  - apply det; auto.
  - apply IH.
    + destruct mem as [->|mem]; [contradiction|exact mem].
    + intros z Hz. apply det. now right.
Qed.

Theorem finite_observation_decoder (B : W -> Prop) (xs : list W) :
  (forall x, In x xs <-> B x) -> determines t o B ->
  forall x, B x -> lookup_observation xs (o x) = t x.
Proof.
  intros enum det x Hx. apply lookup_observation_correct; [now apply enum|].
  intros y Hy E. apply det; [now apply enum|exact Hx|exact E].
Qed.
End FiniteDecoder.

(* The boolean predicate makes proofs in a coordinate index unique by
   decidable equality of booleans. No proof irrelevance axiom is needed. *)
Section NonbaseIndices.
Context {X : Type} (dec : forall x y : X, {x=y}+{x<>y}) (base : X).
Definition off_base (x : X) := if dec x base then false else true.
Definition nonbase_index := {x : X | off_base x = true}.

Lemma off_base_iff x : off_base x = true <-> x <> base.
Proof. unfold off_base. destruct (dec x base); split; congruence. Qed.

Definition index_at (x : X) : option nonbase_index :=
  match Bool.bool_dec (off_base x) true with
  | left p => Some (exist _ x p)
  | right _ => None
  end.

Lemma index_at_base : index_at base = None.
Proof.
  unfold index_at. destruct (Bool.bool_dec _ _) as [E|]; [exfalso; exact (proj1 (off_base_iff base) E eq_refl)|easy].
Qed.

Lemma index_at_own (i : nonbase_index) : index_at (proj1_sig i) = Some i.
Proof.
  destruct i as [x p]. unfold index_at; simpl.
  destruct (Bool.bool_dec _ _) as [q|]; [|contradiction].
  replace q with p by (apply UIP_dec, Bool.bool_dec). reflexivity.
Qed.

Lemma filter_off_base_absent xs :
  ~ In base xs -> filter off_base xs = xs.
Proof.
  induction xs as [|x xs IH]; [reflexivity|].
  intro absent. assert (diff : x <> base) by (intro E; apply absent; now left).
  cbn. rewrite (proj2 (off_base_iff x) diff), IH; [reflexivity|].
  intro present; apply absent; now right.
Qed.

Lemma filter_off_base_length xs :
  NoDup xs -> In base xs -> S (length (filter off_base xs)) = length xs.
Proof.
  intros unique. induction unique as [|x xs fresh rest IH]; [easy|].
  intros [same|later].
  - subst x. simpl. assert (off_base base = false) as E.
    { unfold off_base; destruct (dec base base); congruence. }
    now rewrite E, (filter_off_base_absent xs fresh).
  - assert (diff : x <> base) by (intro E; subst; contradiction).
    simpl. rewrite (proj2 (off_base_iff x) diff). simpl. now apply f_equal, IH.
Qed.
End NonbaseIndices.

Lemma nodup_product {A S : Type} (rows : list A) (cols : list S) :
  NoDup rows -> NoDup cols -> NoDup (list_prod rows cols).
Proof.
  intros distinct_rows distinct_cols. induction distinct_rows as [|a rows fresh _ IH]; simpl.
  - constructor.
  - apply NoDup_app; [|exact IH|].
    + apply NoDup_map_NoDup_ForallPairs; [|exact distinct_cols].
      intros x y _ _ E. now injection E.
    + intros [b s] H. apply in_map_iff in H as [t [E _]]. injection E as -> ->.
      intros [present _]%in_prod_iff. contradiction.
Qed.

(* The enumerated pairs are precisely the scalar positions of the free
   coordinate space used below. This also handles a singleton row or column. *)
Theorem full_product_coordinate_count {A S : Type}
    (decA : forall x y : A, {x=y}+{x<>y}) (decS : forall x y : S, {x=y}+{x<>y})
    (a0 : A) (s0 : S) (rows : list A) (cols : list S)
    (all_rows : forall a, In a rows) (all_cols : forall s, In s cols) :
  NoDup rows -> NoDup cols ->
  let cells := list_prod (filter (off_base decA a0) rows)
                         (filter (off_base decS s0) cols) in
  NoDup cells /\ (forall a s, In (a,s) cells <-> a <> a0 /\ s <> s0) /\
  length cells = (length rows - 1) * (length cols - 1).
Proof.
  intros ur uc. cbv zeta. split; [apply nodup_product; now apply NoDup_filter|]. split.
  - intros a s. rewrite in_prod_iff, !filter_In, !off_base_iff. specialize (all_rows a).
    specialize (all_cols s). tauto.
  - rewrite length_prod. f_equal.
    + pose proof (filter_off_base_length decA a0 rows ur (all_rows a0)). lia.
    + pose proof (filter_off_base_length decS s0 cols uc (all_cols s0)). lia.
Qed.

Unset Universe Polymorphism.
Section ScalarProfile.
Context {K : Type} (zero one : K) (plus mult minus : K -> K -> K) (opp : K -> K).
Context (laws : ring_theory zero one plus mult minus opp eq).
Add Ring profile_scalar : laws.
Local Infix "+" := plus.
Local Infix "*" := mult.
Local Infix "-" := minus.

Definition separable {A S} (E : A -> S -> Prop) (F : A -> S -> K) :=
  exists u v, forall a s, E a s -> F a s = u a + v s.
Definition full_support {A S : Type} (_ : A) (_ : S) := True.

Section Rectangles.
Context {A S : Type}.
Definition mixed (F : A -> S -> K) a b s t := F a s - F a t - F b s + F b t.
Definition anchored (F : A -> S -> K) a0 s0 a s := mixed F a a0 s s0.

Theorem mixed_necessary E F :
  separable E F -> forall a b s t, E a s -> E a t -> E b s -> E b t ->
  mixed F a b s t = zero.
Proof.
  intros [u [v exact]] a b s t As At Bs Bt. unfold mixed.
  rewrite (exact _ _ As), (exact _ _ At), (exact _ _ Bs), (exact _ _ Bt). ring.
Qed.

Theorem anchored_base (F : A -> S -> K) a0 s0 :
  (forall a, anchored F a0 s0 a s0 = zero) /\
  (forall s, anchored F a0 s0 a0 s = zero).
Proof. unfold anchored, mixed; split; intros; ring. Qed.

Theorem anchored_decomposition (F : A -> S -> K) a0 s0 a s :
  F a s = anchored F a0 s0 a s + (F a s0 + (F a0 s - F a0 s0)).
Proof. unfold anchored, mixed; ring. Qed.

Theorem anchored_zero_iff (F : A -> S -> K) a0 s0 :
  separable full_support F <-> forall a s, anchored F a0 s0 a s = zero.
Proof.
  split.
  - intros sep a s. apply (mixed_necessary _ _ sep); exact I.
  - intros H. exists (fun a => F a s0), (fun s => F a0 s - F a0 s0).
    intros a s _. rewrite (anchored_decomposition F a0 s0 a s), H. ring.
Qed.

Theorem all_rectangles_iff (F : A -> S -> K) (a0 : A) (s0 : S) :
  separable full_support F <-> forall a b s t, mixed F a b s t = zero.
Proof.
  split; [intros sep a b s t; apply (mixed_necessary _ _ sep); exact I|].
  intro H. apply (proj2 (anchored_zero_iff F a0 s0)). intros a s. apply H.
Qed.

Theorem anchored_linear (F G : A -> S -> K) c d a0 s0 a s :
  anchored (fun x y => c * F x y + d * G x y) a0 s0 a s =
  c * anchored F a0 s0 a s + d * anchored G a0 s0 a s.
Proof. unfold anchored, mixed; ring. Qed.

Theorem anchored_difference (F G : A -> S -> K) a0 s0 a s :
  anchored (fun x y => F x y - G x y) a0 s0 a s =
  anchored F a0 s0 a s - anchored G a0 s0 a s.
Proof. unfold anchored, mixed; ring. Qed.

(* VI-T07. Equality of all anchored values is exactly equivalence modulo
   individual terms. Functions are compared pointwise throughout. *)
Theorem anchored_class_iff (F G : A -> S -> K) a0 s0 :
  (forall a s, anchored F a0 s0 a s = anchored G a0 s0 a s) <->
  separable full_support (fun a s => F a s - G a s).
Proof.
  rewrite (anchored_zero_iff _ a0 s0). split; intros H a s.
  - rewrite anchored_difference, H. ring.
  - specialize (H a s). rewrite anchored_difference in H.
    transitivity ((anchored F a0 s0 a s - anchored G a0 s0 a s) + anchored G a0 s0 a s);
      [ring|rewrite H; ring].
Qed.
End Rectangles.

(* Dropping the base row and column gives free coordinates for the quotient
   by separable functions. The linear map has exactly that equivalence as
   its kernel pair and a zero-extension right inverse. *)
Section IndependentCoordinates.
Context {A S : Type}
        (decA : forall x y : A, {x=y}+{x<>y}) (decS : forall x y : S, {x=y}+{x<>y})
        (a0 : A) (s0 : S).
Let Row := nonbase_index decA a0.
Let Col := nonbase_index decS s0.
Definition interior_coordinates (F : A -> S -> K) (i : Row) (j : Col) :=
  anchored F a0 s0 (proj1_sig i) (proj1_sig j).
Definition fill_coordinates (h : Row -> Col -> K) a s :=
  match index_at decA a0 a, index_at decS s0 s with
  | Some i, Some j => h i j
  | _, _ => zero
  end.

Theorem interior_coordinates_linear (F G : A -> S -> K) c d i j :
  interior_coordinates (fun a s => c * F a s + d * G a s) i j =
  c * interior_coordinates F i j + d * interior_coordinates G i j.
Proof. apply anchored_linear. Qed.

Theorem interior_coordinates_onto h i j :
  interior_coordinates (fill_coordinates h) i j = h i j.
Proof.
  unfold interior_coordinates, anchored, mixed, fill_coordinates.
  rewrite !index_at_own, !index_at_base. ring.
Qed.

Theorem interior_coordinates_class (F G : A -> S -> K) :
  (forall i j, interior_coordinates F i j = interior_coordinates G i j) <->
  separable full_support (fun a s => F a s - G a s).
Proof.
  rewrite <- (anchored_class_iff F G a0 s0). split.
  - intros equal a s.
    destruct (decA a a0) as [->|a_ne]; [now rewrite !(proj2 (anchored_base _ a0 s0))|].
    destruct (decS s s0) as [->|s_ne]; [now rewrite !(proj1 (anchored_base _ a0 s0))|].
    exact (equal (exist _ _ (proj2 (off_base_iff decA a0 a) a_ne))
                 (exist _ _ (proj2 (off_base_iff decS s0 s) s_ne))).
  - intros equal i j. apply equal.
Qed.
End IndependentCoordinates.

(* VI-T10. The converse direction uses factorization of the contributions
   themselves. Its conclusion concerns exactly the image support. *)
Section Compression.
Context {A S B T : Type} (f : A -> B) (g : S -> T) (E : A -> S -> Prop).
Definition image_support b t := exists a s, E a s /\ f a = b /\ g s = t.

Theorem separable_pullback (F : A -> S -> K) (G : B -> T -> K) :
  (forall a s, E a s -> F a s = G (f a) (g s)) ->
  separable image_support G -> separable E F.
Proof.
  intros factors [u [v sep]]. exists (fun a => u (f a)), (fun s => v (g s)).
  intros a s edge. rewrite (factors _ _ edge). apply sep. exists a,s; auto.
Qed.

Theorem separable_descends (F : A -> S -> K) (G : B -> T -> K)
    (u : A -> K) (v : S -> K) (U : B -> K) (V : T -> K) :
  (forall a s, E a s -> F a s = G (f a) (g s)) ->
  (forall a s, E a s -> F a s = u a + v s) ->
  (forall a s, E a s -> u a = U (f a)) ->
  (forall a s, E a s -> v s = V (g s)) ->
  separable image_support G.
Proof.
  intros factors sep fu gv. exists U,V. intros b t [a [s [edge [<- <-]]]].
  rewrite <- (factors _ _ edge), (sep _ _ edge), (fu _ _ edge), (gv _ _ edge). reflexivity.
Qed.
End Compression.

Section QuantitativeJointness.
Context {A S : Type} (E : A -> S -> Prop) (F : A -> S -> K).
Let B (w : A*S) := E (fst w) (snd w).
Let value (w : A*S) := F (fst w) (snd w).

Theorem individual_values_separable :
  ((exists u, forall a s, E a s -> F a s = u a) \/
   (exists v, forall a s, E a s -> F a s = v s)) -> separable E F.
Proof.
  intros [[u H]|[v H]].
  - exists u, (fun _ => zero). intros a s edge; rewrite (H _ _ edge); ring.
  - exists (fun _ => zero), v. intros a s edge; rewrite (H _ _ edge); ring.
Qed.

(* VI-T11 on an arbitrary enumerated finite support, including the empty one.
   Graph data supply decidable equality of vertex identifiers; K needs none. *)
Theorem nonseparable_strict_on_finite
    (decA : forall x y : A, {x=y}+{x<>y}) (decS : forall x y : S, {x=y}+{x<>y})
    (edges : list (A*S)) (enum : forall w, In w edges <-> B w) :
  ~ separable E F -> strict_joint fst snd value B.
Proof.
  intro fails. split; [intros [a s] [b t] _ _ [= -> ->]; reflexivity|]. split.
  - intro det. apply fails, individual_values_separable. left.
    exists (lookup_observation fst value decA zero edges).
    intros a s edge; symmetry.
    exact (finite_observation_decoder fst value decA zero B edges enum det (a,s) edge).
  - intro det. apply fails, individual_values_separable. right.
    exists (lookup_observation snd value decS zero edges).
    intros a s edge; symmetry.
    exact (finite_observation_decoder snd value decS zero B edges enum det (a,s) edge).
Qed.

Theorem nonseparable_classical_witnesses
    (decA : forall x y : A, {x=y}+{x<>y}) (decS : forall x y : S, {x=y}+{x<>y})
    (edges : list (A*S)) (enum : forall w, In w edges <-> B w) :
  (forall P : Prop, P \/ ~P) -> ~ separable E F ->
  determines value (pair_obs fst snd) B /\ witness value fst B /\ witness value snd B.
Proof.
  intros em fails. apply (proj1 (classical_strict_joint_iff fst snd value B em)).
  exact (nonseparable_strict_on_finite decA decS edges enum fails).
Qed.
End QuantitativeJointness.
End ScalarProfile.
