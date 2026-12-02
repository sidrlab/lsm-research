From Stdlib Require Import List.
From SURKVI Require Import Forest Walks ForestWalk.
Import ListNotations.

(* The integrability criterion itself needs no multiplication or unit. *)
Section AbelianIntegration.
Context {I V K : Type} (veq : forall x y : V, {x=y}+{x<>y}) (src dst : I -> V).
Context (z : K) (add : K -> K -> K) (neg : K -> K).
Local Infix "+" := add.
Local Notation "- x" := (neg x).
Hypotheses (zero_l : forall x, z + x = x)
 (comm : forall x y, x + y = y + x)
 (assoc : forall x y t, (x + y) + t = x + (y + t))
 (inverse : forall x, (-x) + x = z).

Definition difference (x y : K) := x + (-y).
Definition transports E (F : I -> K) (p : V -> K) :=
 forall e, In e E -> F e + p (src e) = p (dst e).

Lemma undo x y : (x + (-y)) + y = x.
Proof. rewrite assoc, inverse, comm, zero_l; reflexivity. Qed.
Lemma switch x y t : x + (y + t) = y + (x + t).
Proof. rewrite <- !assoc, (comm x y); reflexivity. Qed.
Lemma solve_difference x y t : x + y = t <-> x = difference t y.
Proof.
 unfold difference. split.
 - intro H. rewrite <- H, assoc, (comm y (-y)), inverse, comm, zero_l. reflexivity.
 - intro H. rewrite H, undo; reflexivity.
Qed.

Lemma group_realizes E F p :
 transports E F p <-> realizes src dst difference E F p.
Proof.
 unfold transports, realizes, gradient. split; intros H e He;
 apply solve_difference; apply H, He.
Qed.

Lemma abelian_route E F p : transports E F p ->
 forall x w y, route src dst E x w y -> signed_sum z add neg F w + p x = p y.
Proof.
 intros T x w y path. induction path as [x|e u w He path IH|e u w He path IH]; simpl.
 - apply zero_l.
 - rewrite assoc, switch, (T e He); exact IH.
 - rewrite assoc, switch, <- (T e He), <- (assoc (-F e)), inverse, zero_l; exact IH.
Qed.

Lemma group_forest_integrator L F : acyclic src dst L -> exists p, transports L F p.
Proof.
 intro forest. induction forest as [|e L ac [p Hp] apart].
 - exists (fun _ => z); intros i H; contradiction.
 - set (shift := fun x => if decide_connected veq src dst L (dst e) x
         then difference (F e + p (src e)) (p (dst e)) else z).
   exists (fun x => shift x + p x). intros i [<-|Hi].
   + unfold shift. destruct (decide_connected veq src dst L (dst e) (dst e)) as [_|D];
       [|exfalso; apply D, connected_refl].
     destruct (decide_connected veq src dst L (dst e) (src e)) as [C|_].
     * exfalso. apply apart, linked_iff_route, connected_sym, C.
     * unfold difference; rewrite zero_l, undo; reflexivity.
   + assert (same : shift (src i) = shift (dst i)).
     { unfold shift. destruct (decide_connected veq src dst L (dst e) (src i)) as [S|S],
                              (decide_connected veq src dst L (dst e) (dst i)) as [D|D];
         try reflexivity; exfalso.
       - apply D; eapply connected_trans; [exact S|now apply edge_connected].
       - apply S; eapply connected_trans; [exact D|apply connected_sym; now apply edge_connected]. }
     rewrite same, switch, (Hp i Hi); reflexivity.
Qed.

Theorem abelian_exact_iff_closed E F :
 exact src dst difference E F <-> closed_sums_zero src dst z add neg E F.
Proof.
 split.
 - intros [p Hp] x w Hw. apply group_realizes in Hp.
   pose proof (abelian_route _ _ _ Hp _ _ _ Hw) as balance.
   apply solve_difference in balance. rewrite balance; unfold difference.
   rewrite comm; apply inverse.
 - intro closed. pose proof (scan_spans veq src dst [] E) as S.
   destruct (group_forest_integrator _ F (forest_acyclic S)) as [p Hp].
   exists p. apply group_realizes. intros e He.
   destruct (spans_return_route src dst E _ S e He) as [w Hw].
   pose proof (abelian_route _ _ _ Hp _ _ _ Hw) as back.
   assert (cycle : route src dst E (src e) ((e,true)::w) (src e)).
   { constructor; auto. eapply route_included; [apply (tree_in_support _ _ _ _ S)|exact Hw]. }
   pose proof (closed _ _ cycle) as loop. simpl in loop.
   rewrite <- back, <- assoc, loop, zero_l. reflexivity.
Qed.
End AbelianIntegration.
