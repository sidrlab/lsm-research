From SURKIII Require Import Maps Quotient.
Definition empty_bool (_ _ : bool) : Prop := False.
Definition full_unit (_ _ : unit) : Prop := True.
Definition collapse (_ : bool) : unit := tt.
Theorem collapse_hom : hom empty_bool full_unit collapse.
Proof. intros x y H; contradiction. Qed.
Theorem collapse_not_emb : ~ emb empty_bool full_unit collapse.
Proof. intros [H _]; assert (E : true = false) by (apply H; reflexivity); discriminate E. Qed.
Definition one_loop (x y : bool) : Prop := x = true /\ y = true.
Theorem bad_factor : ~ exists S : unit -> unit -> Prop, exact_rel one_loop collapse S.
Proof.
  intros [S H]. pose proof (exact_requires_stable one_loop collapse S H) as K.
  assert (E : collapse true = collapse false) by reflexivity.
  pose proof (proj1 (K true false true false E E) (conj eq_refl eq_refl)) as F.
  destruct F as [F _]; discriminate F.
Qed.
