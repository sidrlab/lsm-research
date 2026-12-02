From SURKVII Require Export Levels.
Import ListNotations.
From Stdlib Require Import QArith.QArith.
From Stdlib Require Import Lia.
Set Universe Polymorphism.
Definition onto {W V} (pi : W -> V) := forall v, exists w, pi w = v.
Definition pulls {W V} (pi : W -> V) (a : Obs W) (b : Obs V) :=
  forall w, eqs (a w) (b (pi w)).
(* VII-B01-01 *)
Theorem t12_pullback {W V} (pi : W -> V) (a : Obs W) (b : Obs V) (P : Pred V) :
  onto pi -> pulls pi a b ->
  (FiniteQ b P <-> FiniteQ a (fun w => P (pi w))) /\
  (LocalQ b P <-> LocalQ a (fun w => P (pi w))) /\
  (StableQ b P <-> StableQ a (fun w => P (pi w))) /\
  (DetQ b P <-> DetQ a (fun w => P (pi w))).
(* Use the SAME formula/sequence both ways. For reverse Local/Det obtain
   preimages inside Prop; never construct a section pi in Type. *)
Proof.
intros O E.
assert (Eval : forall f w, ev f (a w) = ev f (b (pi w))) by
  (intros; apply ev_local; intros; apply E).
assert (Pre : forall n w v, pref n (a w) (a v) <-> pref n (b (pi w)) (b (pi v))).
{ intros n w v; split; intros B i L; [rewrite <- !E|rewrite !E]; auto. }
assert (All : forall w v, eqs (a w) (a v) <-> eqs (b (pi w)) (b (pi v))).
{ intros w v; split; intros B i; [rewrite <- !E|rewrite !E]; auto. }
split.
- split; intros [f F]; exists f; intro x; unfold true_on in *.
  + rewrite Eval; apply F.
  + destruct (O x) as [w <-]; rewrite <- Eval; apply F.
- split.
  + split; intros H x.
    * destruct (H (pi x)) as [n N]. exists n; intros y P'; apply N, Pre, P'.
    * destruct (O x) as [w <-]. destruct (H w) as [n N]. exists n; intros y P'.
      destruct (O y) as [v <-]. apply (N v), Pre, P'.
  + split.
    * split; intros [h H]; exists h; intro x.
      -- destruct (H (pi x)) as [n N]; exists n; intros m M; rewrite Eval; apply N, M.
      -- destruct (O x) as [w <-]. destruct (H w) as [n N]; exists n; intros m M.
         rewrite <- Eval; apply N, M.
    * split; intros H x y J.
      -- apply H, All, J.
      -- destruct (O x) as [w <-]; destruct (O y) as [v <-]. apply (H w v), All, J.
Qed.
Definition pairWorld := (bool * bool)%type.
Definition leftObs : Obs pairWorld := fun w _ => fst w.
(* VII-B01-02 *)
Theorem c11_structure :
  pulls (@fst bool bool) leftObs (fun b : bool => fun _ => b) /\
  onto (@fst bool bool) /\
  ~ (exists R : bool -> bool -> Prop, forall w v : pairWorld,
       (snd w = true <-> R (fst w) (fst v))).
(* Worlds (false,false), (false,true) project alike; R on their images
   cannot give both truth values, even for fixed second argument. *)
Proof.
split; [intros [u v] i; reflexivity|]. split; [intro u; now exists (u,false)|].
intros [R H].
pose proof (H (false,false) (false,false)) as A.
pose proof (H (false,true) (false,false)) as B.
cbn in A,B. intuition discriminate.
Qed.
Definition diagonal (w : pairWorld) := fst w = snd w.
Definition anti (w : pairWorld) := fst w <> snd w.
Definition Image {X Y} (f : X -> Y) (P : Pred X) : Pred Y :=
  fun y => exists x, P x /\ f x = y.
Definition when_zero (P : Pred pairWorld) : Pred pairWorld := fun w => P w /\ snd w = false.
(* VII-B01-03 *)
Theorem c12_future :
  sameP (Image (@fst bool bool) diagonal) (Image (@fst bool bool) anti) /\
  sameP (Image (@snd bool bool) diagonal) (Image (@snd bool bool) anti) /\
  ~ sameP (Image (@fst bool bool) (when_zero diagonal))
          (Image (@fst bool bool) (when_zero anti)).
Proof.
split.
- intro b. split; intros [_ _].
  + exists (b, negb b); destruct b; simpl; unfold anti; intuition discriminate.
  + exists (b,b); simpl; unfold diagonal; auto.
- split.
  + intro b. split; intros [_ _].
    * exists (negb b,b); destruct b; simpl; unfold anti; intuition discriminate.
    * exists (b,b); simpl; unfold diagonal; auto.
  + intro E. assert (A : Image (@fst bool bool) (when_zero diagonal) false).
    { exists (false,false); unfold when_zero, diagonal; simpl; auto. }
    apply (E false) in A. destruct A as [[u v] [[N V] U]].
    unfold anti in N; simpl in *; subst; contradiction.
Qed.
Definition qprod (u v : bool) : Q := if andb u v then 1%Q else 0%Q.
Definition qzero (_ _ : bool) : Q := 0%Q.
Definition mixed (f : bool -> bool -> Q) : Q :=
  (f false false - f false true - f true false + f true true)%Q.
Definition square : Obs pairWorld := fun w i => if Nat.even i then fst w else snd w.
Definition square_add (E : Pred pairWorld) (f : bool -> bool -> Q) :=
  exists l r : bool -> Q, forall u v, E (u,v) -> Qeq (f u v) (l u + r v)%Q.
Definition without11 (w : pairWorld) := andb (fst w) (snd w) = false.
(* VII-B01-04 *)
Theorem c13_cycle : DecProp ->
  (forall P : Pred pairWorld, FiniteQ square P /\ LocalQ square P /\
    StableQ square P /\ DetQ square P) /\
  Qeq (mixed qprod) 1%Q /\ Qeq (mixed qzero) 0%Q /\
  ~ square_add whole qprod /\ square_add whole qzero /\ square_add without11 qprod.
(* The interface square is shared definitionally by both weight assignments,
   hence all four classes coincide. Alternating sum cancels row/column
   terms, and removing (true,true) leaves zero weight on every edge. *)
Proof.
intro D.
assert (S' : forall w v, eqs (square w) (square v) -> w = v).
{ intros [u v] [a b] H. pose proof (H 0%nat) as A; pose proof (H 1%nat) as B.
  change (u = a) in A; change (v = b) in B; now subst. }
split.
- intro P.
  assert (Det : DetQ square P) by (intros w v E; rewrite (S' w v E); tauto).
  assert (Fin : FiniteQ square P).
  { apply (t02_finite_image square D); [|exact Det].
    exists (map square [(false,false);(false,true);(true,false);(true,true)]).
    intros [u v]; exists (square (u,v)); split.
    - apply in_map. destruct u,v; simpl; auto.
    - intro i; reflexivity. }
  destruct (t01_chain square P D) as [L [St _]].
  split; [exact Fin|]. split; [apply L, Fin|]. split; [apply St, L, Fin|exact Det].
- split; [reflexivity|]. split; [reflexivity|]. split.
  + intros [l [r H]].
    pose proof (H false false I) as A. pose proof (H false true I) as B.
    pose proof (H true false I) as C. pose proof (H true true I) as F.
    assert (Eq : (mixed qprod == 0)%Q).
    { unfold mixed. rewrite A, B, C, F. ring. }
    discriminate Eq.
  + split; exists (fun _ => 0%Q), (fun _ => 0%Q).
    * intros u v _; reflexivity.
    * intros [|] [|] E; simpl in *; try discriminate; reflexivity.
Qed.
