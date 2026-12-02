From Stdlib Require Import List Bool Ring.
Import ListNotations.

(* A step records the edge as well as its direction, so repeated vertices,
   parallel edges and walks of length zero have their usual semantics. *)
Section Routes.
Context {I V : Type} (src dst : I -> V).

Inductive route (E : list I) : V -> list (I * bool) -> V -> Prop :=
| route_nil x : route E x [] x
| route_fwd e z tail : In e E -> route E (dst e) tail z ->
                       route E (src e) ((e,true) :: tail) z
| route_bwd e z tail : In e E -> route E (src e) tail z ->
                       route E (dst e) ((e,false) :: tail) z.

Definition connected E x y := exists steps, route E x steps y.

Lemma route_append E x a y b z :
  route E x a y -> route E y b z -> route E x (a ++ b) z.
Proof.
  intros Ha Hb. induction Ha; simpl; eauto using route_fwd, route_bwd.
Qed.

Lemma route_included L E : incl L E ->
  forall x w y, route L x w y -> route E x w y.
Proof.
  intros Hin x w y H. induction H; eauto using route_nil, route_fwd, route_bwd.
Qed.

Fixpoint retrace (steps : list (I * bool)) : list (I * bool) :=
  match steps with
  | [] => []
  | (e,b) :: tail => retrace tail ++ [(e, negb b)]
  end.

Lemma route_reverse E x w y : route E x w y -> route E y (retrace w) x.
Proof.
  intro H. induction H; simpl; eauto using route_nil, route_append, route_fwd, route_bwd.
Qed.

Lemma connected_refl E x : connected E x x.
Proof. exists []; constructor. Qed.

Lemma connected_sym E x y : connected E x y -> connected E y x.
Proof. intros [w H]; exists (retrace w); now apply route_reverse. Qed.

Lemma connected_trans E x y z :
  connected E x y -> connected E y z -> connected E x z.
Proof.
  intros [a Ha] [b Hb]. exists (a ++ b). eauto using route_append.
Qed.

Lemma edge_connected E e : In e E -> connected E (src e) (dst e).
Proof. intro He. exists [(e,true)]. constructor; auto using route_nil. Qed.

Lemma constant_along_route {B : Type} E (label : V -> B) :
  (forall e, In e E -> label (src e) = label (dst e)) ->
  forall x w y, route E x w y -> label x = label y.
Proof.
  intros H x w y Hw. induction Hw; eauto using eq_trans, eq_sym.
Qed.

End Routes.

Section Integrals.
Context {I V K : Type} (src dst : I -> V).
Context (zero one : K) (plus times minus : K -> K -> K) (opp : K -> K).
Context (alg : ring_theory zero one plus times minus opp (@eq K)).
Add Ring walk_ring : alg.

Definition gradient (p : V -> K) e := minus (p (dst e)) (p (src e)).
Definition realizes (E : list I) (F : I -> K) (p : V -> K) :=
  forall e, In e E -> F e = gradient p e.
Definition exact E F := exists p, realizes E F p.

Fixpoint signed_sum (F : I -> K) (steps : list (I * bool)) : K :=
  match steps with
  | [] => zero
  | (e,b) :: tail => plus (if b then F e else opp (F e)) (signed_sum F tail)
  end.

Lemma signed_sum_append F a b :
  signed_sum F (a ++ b) = plus (signed_sum F a) (signed_sum F b).
Proof.
  induction a as [|[e dir] a IH]; simpl; try rewrite IH; ring.
Qed.

Lemma signed_sum_reverse F w :
  signed_sum F (retrace w) = opp (signed_sum F w).
Proof.
  induction w as [|[e dir] w IH]; simpl; [ring|].
  rewrite signed_sum_append, IH. destruct dir; simpl; ring.
Qed.

Lemma signed_sum_plus (F G : I -> K) w :
  signed_sum (fun e => plus (F e) (G e)) w = plus (signed_sum F w) (signed_sum G w).
Proof.
  induction w as [|[e dir] w IH]; simpl; [ring|]. rewrite IH. destruct dir; ring.
Qed.

Theorem potential_route E F p : realizes E F p ->
  forall x w y, route src dst E x w y -> signed_sum F w = minus (p y) (p x).
Proof.
  intros H x w y Hw. induction Hw as [x|e z tail He Htail IH|e z tail He Htail IH];
    simpl; try rewrite (H e He), IH; unfold gradient; ring.
Qed.

Definition closed_sums_zero E F :=
  forall x w, route src dst E x w x -> signed_sum F w = zero.

Theorem exact_closed_sums E F : exact E F -> closed_sums_zero E F.
Proof.
  intros [p Hp] x w Hw. rewrite (potential_route E F p Hp x w x Hw). ring.
Qed.

(* VI-T03. *)
Theorem closed_sum_gauge_invariant E F p x w : route src dst E x w x ->
  signed_sum (fun e => plus (F e) (gradient p e)) w = signed_sum F w.
Proof.
  intro Hw. rewrite signed_sum_plus.
  rewrite (potential_route E (gradient p) p (fun _ _ => eq_refl) x w x Hw). ring.
Qed.

Lemma path_independence E F : closed_sums_zero E F ->
  forall x a b y, route src dst E x a y -> route src dst E x b y ->
                  signed_sum F a = signed_sum F b.
Proof.
  intros Hz x a b y Ha Hb.
  pose proof (Hz x _ (route_append src dst E x a y _ x Ha
                        (route_reverse src dst E x b y Hb))) as H.
  rewrite signed_sum_append, signed_sum_reverse in H.
  replace (signed_sum F a) with
      (plus (plus (signed_sum F a) (opp (signed_sum F b))) (signed_sum F b)) by ring.
  rewrite H. ring.
Qed.

(* VI-T04 with constructive representatives and explicit root-to-vertex routes.
   Path independence and the root normalization are consequences of the cycle
   hypothesis. *)
Theorem integrate_rooted_routes E F (root : V -> V) paths :
  (forall x, route src dst E (root x) (paths x) x) ->
  (forall e, In e E -> root (src e) = root (dst e)) ->
  closed_sums_zero E F ->
  let p := fun x => signed_sum F (paths x) in
  realizes E F p /\ forall x, p (root x) = zero.
Proof.
  intros Hr Hroot Hz. split.
  - intros e He. unfold gradient.
    pose proof (route_append src dst E _ _ _ [(e,true)] _
                  (Hr (src e)) (route_fwd src dst E e _ _ He
                                (route_nil src dst E (dst e)))) as Hthrough.
    rewrite (Hroot e He) in Hthrough.
    pose proof (path_independence E F Hz _ _ _ _ (Hr (dst e)) Hthrough) as H.
    rewrite H, signed_sum_append. simpl. ring.
  - intro x. apply (Hz (root x)).
    pose proof (Hr (root x)) as H.
    rewrite (constant_along_route src dst E root Hroot _ _ _ (Hr x)) in H. exact H.
Qed.

(* All integrators differ by a single additive constant on each component,
   including components consisting of an isolated vertex. *)
Theorem potentials_component_constant E F p q :
  realizes E F p -> realizes E F q ->
  forall x y, connected src dst E x y ->
    minus (p x) (q x) = minus (p y) (q y).
Proof.
  intros Hp Hq x y [w Hw].
  pose proof (potential_route E F p Hp x w y Hw) as H.
  rewrite (potential_route E F q Hq x w y Hw) in H.
  replace (minus (p y) (q y)) with
    (plus (minus (p y) (p x)) (minus (p x) (q y))) by ring.
  rewrite <- H. ring.
Qed.

Theorem normalized_potential_unique E F p q (root : V -> V) :
  (forall x, connected src dst E (root x) x) ->
  realizes E F p -> realizes E F q ->
  (forall x, p (root x) = zero) -> (forall x, q (root x) = zero) ->
  forall x, p x = q x.
Proof.
  intros Hr Hp Hq Hpz Hqz x.
  pose proof (potentials_component_constant E F p q Hp Hq _ _ (Hr x)) as H.
  rewrite Hpz, Hqz in H.
  replace (p x) with (plus (minus (p x) (q x)) (q x)) by ring.
  rewrite <- H. ring.
Qed.

Theorem normalize_potential E F p (root : V -> V) :
  realizes E F p ->
  (forall x, connected src dst E (root x) x) ->
  (forall e, In e E -> root (src e) = root (dst e)) ->
  let q := fun x => minus (p x) (p (root x)) in
  realizes E F q /\ forall x, q (root x) = zero.
Proof.
  intros Hp Hr Hroot. split.
  - intros e He. rewrite (Hp e He). unfold gradient. rewrite (Hroot e He). ring.
  - intro x. destruct (Hr x) as [w Hw].
    rewrite (constant_along_route src dst E root Hroot _ _ _ Hw). ring.
Qed.

Definition residual F p e := minus (F e) (gradient p e).

Lemma forest_residual_zero L F p :
  realizes L F p -> forall e, In e L -> residual F p e = zero.
Proof. intros H e He. unfold residual. rewrite (H e He). ring. Qed.

(* VI-T05. The fundamental walk traverses the chord forward, then returns
   from its target to its source along the forest. The signed sum does not
   depend on the chosen return route, even if it contains backtracking. *)
Theorem fundamental_cycle_sum L F p e back :
  realizes L F p -> route src dst L (dst e) back (src e) ->
  signed_sum F ((e,true) :: back) = residual F p e.
Proof.
  intros Hp Hw. simpl. rewrite (potential_route L F p Hp _ _ _ Hw).
  unfold residual, gradient. ring.
Qed.

Lemma fundamental_cycle_closed L E e back : incl L E -> In e E ->
  route src dst L (dst e) back (src e) ->
  route src dst E (src e) ((e,true) :: back) (src e).
Proof. intros Hin He Hw. constructor; eauto using route_included. Qed.

Definition fundamental_sums_zero E L F :=
  forall e, In e E -> ~ In e L -> forall back,
    route src dst L (dst e) back (src e) -> signed_sum F ((e,true)::back) = zero.

Theorem fundamental_cycle_criterion E L F p :
  incl L E ->
  (forall e, In e E -> In e L \/ ~ In e L) ->
  (forall e, In e E -> ~ In e L -> connected src dst L (dst e) (src e)) ->
  realizes L F p ->
  (exact E F <-> fundamental_sums_zero E L F).
Proof.
  intros Hin Hmem Hspan Hp. split.
  - intros H e He Hchord back Hw. apply (exact_closed_sums E F H (src e)).
    eauto using fundamental_cycle_closed.
  - intro H. exists p. intros e He. destruct (Hmem e He) as [Hl|Hl]; auto.
    destruct (Hspan e He Hl) as [back Hw].
    specialize (H e He Hl back Hw).
    rewrite (fundamental_cycle_sum L F p e back Hp Hw) in H. unfold residual in H.
    replace (F e) with (plus (minus (F e) (gradient p e)) (gradient p e)) by ring.
    rewrite H. ring.
Qed.

Theorem exact_iff_closed_forest E L F p :
  incl L E ->
  (forall e, In e E -> connected src dst L (dst e) (src e)) ->
  realizes L F p -> (exact E F <-> closed_sums_zero E F).
Proof.
  intros Hin Hspan Hp. split; [apply exact_closed_sums|].
  intro Hz. exists p. intros e He. destruct (Hspan e He) as [back Hw].
  pose proof (Hz _ _ (fundamental_cycle_closed L E e back Hin He Hw)) as H.
  rewrite (fundamental_cycle_sum L F p e back Hp Hw) in H. unfold residual in H.
  replace (F e) with (plus (minus (F e) (gradient p e)) (gradient p e)) by ring.
  rewrite H. ring.
Qed.

(* A single return route per chord is enough. No enumeration of all walks
   is hidden in this test. Existence allows the witnesses to be given locally. *)
Theorem single_cycle_per_chord E L F p :
  incl L E ->
  (forall e, In e E -> In e L \/ ~ In e L) ->
  (forall e, In e E -> ~ In e L -> connected src dst L (dst e) (src e)) ->
  realizes L F p ->
  (exact E F <-> forall e, In e E -> ~ In e L ->
    exists back, route src dst L (dst e) back (src e) /\
                 signed_sum F ((e,true)::back) = zero).
Proof.
  intros Hin Hmem Hspan Hp.
  rewrite (fundamental_cycle_criterion E L F p Hin Hmem Hspan Hp). split.
  - intros H e He Hl. destruct (Hspan e He Hl) as [back Hw].
    exists back. split; auto.
  - intros H e He Hl back Hw. destruct (H e He Hl) as [chosen [Hc Hz]].
    rewrite (fundamental_cycle_sum L F p e chosen Hp Hc) in Hz.
    now rewrite (fundamental_cycle_sum L F p e back Hp Hw).
Qed.

(* Adding a bridge permits an arbitrary prescribed weight: translating the
   entire target component preserves every previous edge difference. *)
Lemma integrate_bridge L F p e :
  (forall x, {connected src dst L (dst e) x} + {~ connected src dst L (dst e) x}) ->
  ~ connected src dst L (src e) (dst e) -> realizes L F p ->
  exists q, realizes (e :: L) F q.
Proof.
  intros decide Hapart Hp.
  set (shift := fun x => if decide x then residual F p e else zero).
  exists (fun x => plus (p x) (shift x)). intros f Hf.
  destruct Hf as [<-|Hf].
  - unfold gradient, shift.
    destruct (decide (dst e)) as [Hd|Hd]; [|exfalso; apply Hd, connected_refl].
    destruct (decide (src e)) as [Hs|Hs]; [exfalso; apply Hapart, connected_sym; exact Hs|].
    unfold residual, gradient. ring.
  - assert (Hs : shift (src f) = shift (dst f)).
    { unfold shift. destruct (decide (src f)) as [H1|H1], (decide (dst f)) as [H2|H2];
        try reflexivity; exfalso.
      - apply H2. eapply connected_trans; [exact H1|]. now apply edge_connected.
      - apply H1. eapply connected_trans; [exact H2|]. apply connected_sym. now apply edge_connected. }
    rewrite (Hp f Hf). unfold gradient. rewrite Hs. ring.
Qed.

End Integrals.

Section Bipartite.
Context {A S I K : Type} (left : I -> A) (right : I -> S).
Context (zero one : K) (plus times minus : K -> K -> K) (opp : K -> K).
Context (alg : ring_theory zero one plus times minus opp (@eq K)).
Add Ring bipartite_walk_ring : alg.

Theorem bipartite_additive_iff_exact (E : list I) (F : I -> K) :
  (exists u : A -> K, exists v : S -> K,
     forall e, In e E -> F e = plus (u (left e)) (v (right e))) <->
  exact (fun e => @inl A S (left e)) (fun e => @inr A S (right e)) minus E F.
Proof.
  split.
  - intros [u [v H]]. exists (fun x => match x with inl a => opp (u a) | inr s => v s end).
    intros e He. rewrite (H e He). unfold gradient. ring.
  - intros [p H]. exists (fun a => opp (p (inl a))), (fun s => p (inr s)).
    intros e He. rewrite (H e He). unfold gradient. ring.
Qed.
End Bipartite.
