(* Numeric closure rules for the concrete compiler. *)
From SURKVII Require Export Search.
From Stdlib Require Import Lia.
Set Universe Polymorphism.

Lemma r_pred {X} o (G:env X) f : R o G f -> R o G (fun x=>Nat.pred (f x)).
Proof.
  intros H d a L; destruct (H d a L) as [c C]; exists (Cat c (Case d Skip Skip)); intros x r E.
  destruct (C x r E) as [s [V [D F]]]; destruct (f x) as [|n].
  - exists s; split; [eapply xcat; [exact V|eapply xzero; [exact D|constructor]]|auto].
  - exists (write_reg s d n); split; [eapply xcat; [exact V|eapply xpos; [exact D|constructor]]|].
    rewrite write_same; split; auto. intros j J; now rewrite write_reg_other,F by lia.
Qed.

Definition fold_op (body:nat->nat->nat) a n := foldn (fun v i (_:unit)=>body v i) tt a n.
Lemma r_add {X} o (G:env X) f g : R o G f -> R o G g -> R o G (fun x=>f x+g x).
Proof.
  intros F H; pose (step:=fun a (_:nat) (_:X)=>S a).
  eapply r_ext; [apply (r_fold o G g f step H F); apply r_succ; exact (r_var o (loop_env G) 0)|].
  intro x; unfold step; induction (g x); simpl; lia.
Qed.
Lemma r_sub {X} o (G:env X) f g : R o G f -> R o G g -> R o G (fun x=>f x-g x).
Proof.
  intros F H; pose (step:=fun a (_:nat) (_:X)=>Nat.pred a).
  eapply r_ext; [apply (r_fold o G g f step H F); apply r_pred; exact (r_var o (loop_env G) 0)|].
  intro x; unfold step; induction (g x); simpl; lia.
Qed.
Lemma r_mul {X} o (G:env X) f g : R o G f -> R o G g -> R o G (fun x=>f x*g x).
Proof.
  intros F H; pose (step:=fun a (_:nat) (x:X)=>a+f x).
  eapply r_ext; [apply (r_fold o G g (fun _=>0) step H (r_const _ _ _)); apply r_add;
     [exact (r_var o (loop_env G) 0)|now apply lift_loop]|].
  intro x; unfold step; induction (g x); simpl; lia.
Qed.
Lemma r_tri {X} o (G:env X) f : R o G f -> R o G (fun x=>tri (f x)).
Proof.
  intro F; pose (step:=fun a i (_:X)=>S i+a).
  eapply r_ext; [apply (r_fold o G f (fun _=>0) step F (r_const _ _ _)); apply r_add;
    [apply r_succ; exact (r_var o (loop_env G) 1)|exact (r_var o (loop_env G) 0)]|].
  intro x; unfold step; induction (f x); cbn [foldn tri]; congruence.
Qed.
Lemma r_pack {X} o (G:env X) f g : R o G f -> R o G g -> R o G (fun x=>pack (f x) (g x)).
Proof. intros F H; unfold pack; apply r_add; auto; apply r_tri,r_add; auto. Qed.

(* Count completed diagonals by bounded iteration. Avoid a circular use of
   the projections to compute the projections themselves. *)
Definition diag_step a k := if Nat.eqb (tri (S a)) (S k) then S a else a.
Definition diagonal n := fold_op diag_step 0 n.
Lemma tri_step n : tri (S n)=S n+tri n.
Proof. reflexivity. Qed.
Lemma tri_mono a b : a<=b -> tri a<=tri b.
Proof. intro L; induction L; auto; rewrite tri_step; lia. Qed.
Lemma diag_bounds n : tri (diagonal n)<=n /\ n<tri (S (diagonal n)).
Proof.
  induction n as [|n [A B]]; [simpl; lia|]. change (tri (diag_step (diagonal n) n)<=S n /\ S n<tri (S (diag_step (diagonal n) n))).
  unfold diag_step; destruct (Nat.eqb_spec (tri (S (diagonal n))) (S n)); [rewrite (tri_step (S (diagonal n)))|]; lia.
Qed.
Lemma diagonal_pack i j : diagonal (pack i j)=i+j.
Proof.
  pose proof (diag_bounds (pack i j)) as [A B]; unfold pack in *.
  destruct (Nat.lt_trichotomy (diagonal (tri (i+j)+i)) (i+j)) as [L|[L|L]]; auto.
  - pose proof (tri_mono _ _ L); lia.
  - pose proof (tri_mono _ _ L); rewrite (tri_step (i+j)) in H; lia.
Qed.
Definition leftn n := fst (unpack n).
Definition rightn n := snd (unpack n).
Lemma left_formula n : leftn n=n-tri (diagonal n).
Proof.
  unfold leftn; pose proof (unpack_pack n) as E; destruct (unpack n) as [i j]; cbn [fst].
  rewrite <- E,diagonal_pack; unfold pack; lia.
Qed.
Lemma right_formula n : rightn n=diagonal n-leftn n.
Proof.
  unfold leftn,rightn; pose proof (unpack_pack n) as E; destruct (unpack n) as [i j]; cbn [fst snd].
  rewrite <- E,diagonal_pack; lia.
Qed.

Lemma r_eqcase {X} o (G:env X) f g a b : R o G f -> R o G g -> R o G a -> R o G b ->
 R o G (fun x=>if Nat.eqb (f x) (g x) then a x else b x).
Proof.
  intros F H A B. eapply r_ext; [apply (r_if o G (fun x=>(f x-g x)+(g x-f x)) a b);
    auto using r_add,r_sub|]. intro x; destruct (Nat.eqb_spec (f x) (g x));
    destruct (Nat.eqb_spec (f x-g x+(g x-f x)) 0); congruence || lia.
Qed.
Lemma r_lecase {X} o (G:env X) f g a b : R o G f -> R o G g -> R o G a -> R o G b ->
 R o G (fun x=>if Nat.leb (f x) (g x) then a x else b x).
Proof.
  intros F H A B. eapply r_ext; [apply (r_if o G (fun x=>f x-g x) a b);auto using r_sub|].
  intro x; destruct (Nat.leb_spec0 (f x) (g x)); destruct (Nat.eqb_spec (f x-g x) 0); auto; lia.
Qed.
Lemma r_diag {X} o (G:env X) f : R o G f -> R o G (fun x=>diagonal (f x)).
Proof.
  intro F; pose (step:=fun a i (_:X)=>diag_step a i).
  eapply r_ext; [apply (r_fold o G f (fun _=>0) step F (r_const _ _ _))|].
  - unfold step,diag_step; apply r_eqcase.
    + apply r_tri,r_succ; exact (r_var o (loop_env G) 0).
    + apply r_succ; exact (r_var o (loop_env G) 1).
    + apply r_succ; exact (r_var o (loop_env G) 0).
    + exact (r_var o (loop_env G) 0).
  - intro x; unfold diagonal,fold_op,step; induction (f x); simpl; congruence.
Qed.
Lemma r_left {X} o (G:env X) f : R o G f -> R o G (fun x=>leftn (f x)).
Proof. intro H; eapply r_ext; [apply (r_sub o G f (fun x=>tri (diagonal (f x)))); auto using r_tri,r_diag|intro; symmetry; apply left_formula]. Qed.
Lemma r_right {X} o (G:env X) f : R o G f -> R o G (fun x=>rightn (f x)).
Proof. intro H; eapply r_ext; [apply (r_sub o G (fun x=>diagonal (f x)) (fun x=>leftn (f x))); auto using r_diag,r_left|intro; symmetry; apply right_formula]. Qed.

Lemma r_div {X} o (G:env X) (q:nat) f : 0<q -> R o G f -> R o G (fun x=>f x/q).
Proof.
  intros Q F; pose (step:=fun a i (_:X)=>if Nat.eqb ((S a)*q) (S i) then S a else a).
  eapply r_ext; [apply (r_fold o G f (fun _=>0) step F (r_const _ _ _))|].
  - unfold step; apply r_eqcase.
    + apply r_mul; [apply r_succ; exact (r_var o (loop_env G) 0)|apply r_const].
    + apply r_succ; exact (r_var o (loop_env G) 1).
    + apply r_succ; exact (r_var o (loop_env G) 0).
    + exact (r_var o (loop_env G) 0).
  - intro x; unfold step; induction (f x) as [|k IH]; [now destruct q|].
    cbn [foldn]; rewrite IH. pose proof (Nat.div_mod k q ltac:(lia)).
    pose proof (Nat.mod_upper_bound k q ltac:(lia)).
    destruct (Nat.eqb_spec (S (k/q)*q) (S k)); apply Nat.div_unique with
      (r:=if Nat.eqb (S (k/q)*q) (S k) then 0 else S (k mod q));
      destruct (Nat.eqb_spec (S (k/q)*q) (S k)); nia.
Qed.
Lemma r_mod {X} o (G:env X) (q:nat) f : 0<q -> R o G f -> R o G (fun x=>f x mod q).
Proof.
  intros Q F; eapply r_ext; [apply (r_sub o G f (fun x=>q*(f x/q))); auto using r_mul,r_const,r_div|].
  intro x; pose proof (Nat.div_mod (f x) q ltac:(lia)); cbn beta; lia.
Qed.
Lemma left_pack i j : leftn (pack i j)=i.
Proof. unfold leftn; now rewrite pair_codec. Qed.
Lemma right_pack i j : rightn (pack i j)=j.
Proof. unfold rightn; now rewrite pair_codec. Qed.

(* Synthesis only composes the proved machine rules above. *)
Ltac basic_num :=
  first [assumption | apply r_const
    | exact (r_var _ _ 0) | exact (r_var _ _ 1) | exact (r_var _ _ 2)
    | match goal with
      | |- R _ (loop_env _) (fun v=>fst v) => exact (r_var _ _ 0)
      | |- R _ (loop_env _) (fun v=>fst (snd v)) => exact (r_var _ _ 1)
      | |- R _ (one_env _) (fun v=>fst v) => exact (r_var _ _ 0)
      | |- R _ unary_env (fun v=>v) => exact (r_var _ _ 0)
      end
    | apply r_succ; basic_num | apply r_pred; basic_num
    | apply r_left; basic_num | apply r_right; basic_num | apply r_pack; basic_num
    | apply r_add; basic_num | apply r_sub; basic_num | apply r_mul; basic_num
    | apply r_div; [lia|basic_num] | apply r_mod; [lia|basic_num]
    | apply r_eqcase; basic_num | apply r_lecase; basic_num | apply r_ask; basic_num
    | apply lift_loop; basic_num | apply lift_one; basic_num ].
