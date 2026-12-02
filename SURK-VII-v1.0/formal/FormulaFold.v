(* A single total fold on numeric syntax, using a
   table of earlier values. Its specification is required on valid codes. *)
From SURKVII Require Export Interpreter.
From Stdlib Require Import Lia.
Import ListNotations.
Set Universe Polymorphism.

Record alg := Alg { az:nat; au:nat; av:nat->nat; an:nat->nat;
                    ac:nat->nat->nat; ad:nat->nat->nat }.
Fixpoint interpret (a:alg) (p:form) :=
  match p with Lit false=>az a | Lit true=>au a | Var j=>av a j
  | Neg h=>an a (interpret a h) | Con p q=>ac a (interpret a p) (interpret a q)
  | Dis p q=>ad a (interpret a p) (interpret a q) end.
Definition lookup k buf child := fetch buf (k-S child).
Definition node (a:alg) k buf :=
  let read:=lookup k buf in let tag:=k mod 5 in let v:=k/5 in
  if Nat.eqb k 0 then az a else if Nat.eqb k 1 then au a else
  if Nat.eqb tag 2 then av a v else if Nat.eqb tag 3 then an a (read v) else
  if Nat.eqb tag 4 then ac a (read (leftn v)) (read (rightn v)) else
  if Nat.eqb tag 0 then let w:=(k-5)/5 in ad a (read (leftn w)) (read (rightn w))
  else 0.
Fixpoint history a n :=
  match n with 0=>0 | S k=>let t:=history a k in pack (node a k t) t end.
Definition fold_code a z := leftn (history a (S z)).
Lemma dis_div u : (5+5*u-5)/5=u /\ (5+5*u) mod 5=0.
Proof.
  replace (5+5*u-5) with (u*5) by lia; rewrite Nat.div_mul by lia.
  replace (5+5*u) with (0+5*(S u)) by lia. exact (conj eq_refl (proj2 (code_divmod 0 (S u) ltac:(lia)))).
Qed.
Lemma node_valid a p t :
  (forall q, fcode q<fcode p -> lookup (fcode p) t (fcode q)=interpret a q) ->
  node a (fcode p) t=interpret a p.
Proof.
  intro H; destruct p as [b|i|p|p q|p q]; [destruct b; reflexivity| | | |].
  all: cbn [fcode] in H |- *; unfold node; cbn [interpret].
  all: repeat match goal with |- context[Nat.eqb ?z 0] =>
           match z with _ + 5*_ => rewrite (proj2 (Nat.eqb_neq z 0) ltac:(lia)) end end.
  all: repeat match goal with |- context[Nat.eqb ?z 1] =>
           match z with _ + 5*_ => rewrite (proj2 (Nat.eqb_neq z 1) ltac:(lia)) end end.
  - destruct (code_divmod 2 i ltac:(lia)) as [D M]; now rewrite D,M.
  - destruct (code_divmod 3 (fcode p) ltac:(lia)) as [D M]; rewrite D,M; cbn [Nat.eqb]; now rewrite H by lia.
  - set (u:=pack (fcode p) (fcode q)) in *.
    destruct (code_divmod 4 u ltac:(lia)) as [D M]; rewrite D,M; cbn [Nat.eqb].
    assert (B:fcode p<=u /\ fcode q<=u) by (split; [apply pack_left|apply pack_right]).
    unfold u at 2 4; rewrite left_pack,right_pack; now rewrite !H by lia.
  - set (u:=pack (fcode p) (fcode q)) in *.
    destruct (dis_div u) as [D M]; rewrite M; cbn [Nat.eqb]; rewrite D.
    assert (B:fcode p<=u /\ fcode q<=u) by (split; [apply pack_left|apply pack_right]).
    unfold u at 2 4; rewrite left_pack,right_pack; now rewrite !H by lia.
Qed.
Lemma history_valid a n : forall p, fcode p<n -> lookup n (history a n) (fcode p)=interpret a p.
Proof.
  induction n as [|k IH]; intros p L; [lia|].
  destruct (Nat.eq_dec (fcode p) k) as [E|N].
  - subst k; unfold lookup; rewrite Nat.sub_diag; cbn [history]; rewrite fetch_head; now apply node_valid.
  - unfold lookup; replace (S k-S (fcode p)) with (S (k-S (fcode p))) by lia.
    cbn [history]; rewrite fetch_tail; apply IH; lia.
Qed.
Lemma fold_code_valid a p : fold_code a (fcode p)=interpret a p.
Proof.
  pose proof (history_valid a (S (fcode p)) p ltac:(lia)) as H.
  unfold lookup in H; rewrite Nat.sub_diag in H; exact H.
Qed.

Definition op1 o (f:nat->nat) := forall X (G:env X) x, R o G x -> R o G (fun w=>f (x w)).
Definition op2 o (f:nat->nat->nat) := forall X (G:env X) x y, R o G x -> R o G y ->
  R o G (fun w=>f (x w) (y w)).
Definition op3 o (f:nat->nat->nat->nat) := forall X (G:env X) x y z, R o G x -> R o G y ->
  R o G z -> R o G (fun w=>f (x w) (y w) (z w)).
Record alg_rules o (a:nat->alg) : Prop := Rules {
 rule_z:op1 o (fun p=>az (a p)); rule_u:op1 o (fun p=>au (a p));
 rule_v:op2 o (fun p=>av (a p)); rule_n:op2 o (fun p=>an (a p));
 rule_c:op3 o (fun p=>ac (a p)); rule_d:op3 o (fun p=>ad (a p)) }.
Lemma r_lookup {X} o (G:env X) k t i : R o G k -> R o G t -> R o G i ->
  R o G (fun w=>lookup (k w) (t w) (i w)).
Proof. intros; unfold lookup; apply r_fetch; basic_num. Qed.
Lemma r_node {X} o (G:env X) a p k t : alg_rules o a -> R o G p -> R o G k -> R o G t ->
  R o G (fun w=>node (a (p w)) (k w) (t w)).
Proof.
  intros [Z U V N C D] P K T; unfold node,op1,op2,op3 in *.
  repeat (apply r_eqcase; [basic_num|basic_num| |]); try basic_num.
  - apply Z; auto.
  - apply U; auto.
  - apply V; basic_num.
  - apply N; [basic_num|apply r_lookup; basic_num].
  - apply C; first [basic_num|apply r_lookup; basic_num].
  - apply D; first [basic_num|apply r_lookup; basic_num].
Qed.
Lemma r_fold_code {X} o (G:env X) a p z : alg_rules o a -> R o G p -> R o G z ->
  R o G (fun w=>fold_code (a (p w)) (z w)).
Proof.
  intros A P Z; unfold fold_code; apply r_left.
  pose (step:=fun t k (w:X)=>pack (node (a (p w)) k t) t).
  eapply r_ext; [apply (r_fold o G (fun w=>S (z w)) (fun _=>0) step); [basic_num|basic_num|]|].
  - unfold step; apply r_pack; [apply r_node; [exact A|basic_num|basic_num|basic_num]|basic_num].
  - intro w; cbv beta; generalize (S (z w)) as n; intro n; induction n; [reflexivity|].
    cbn [foldn history]; rewrite IHn; reflexivity.
Qed.

Definition syntax (v:nat->nat) :=
  Alg 0 1 v (fun h=>3+5*h) (fun i j=>4+5*pack i j) (fun i j=>5+5*pack i j).
Lemma syntax_rules o f : op2 o f -> alg_rules o (fun p=>syntax (f p)).
Proof. intro V; constructor; unfold op1,op2,op3; cbn [syntax az au an av ac ad]; intros; first [apply V; assumption|basic_num]. Qed.
Lemma syntax_valid f s p : (forall i, f i=fcode (s i)) ->
  interpret (syntax f) p=fcode (subst s p).
Proof. intro H; induction p; cbn [subst interpret fcode syntax az au an av ac ad]; try congruence; destruct b; reflexivity. Qed.
Lemma slot_mod i : slot i=if Nat.eqb (i mod 2) 0 then inl (i/2) else inr (i/2).
Proof.
  pose proof (Nat.div_mod i 2 ltac:(lia)); pose proof (Nat.mod_upper_bound i 2 ltac:(lia)).
  destruct (Nat.eqb_spec (i mod 2) 0).
  - replace i with (oldidx (i/2)) at 1 by (unfold oldidx; lia); apply (proj1 (slots _)).
  - replace i with (newidx (i/2)) at 1 by (unfold newidx,oldidx; lia); apply (proj2 (slots _)).
Qed.
Definition width m := Alg m m (fun i=>match slot i with inl _=>m | inr k=>Nat.max k m end)
   (fun h=>h) Nat.max Nat.max.
Lemma max_append (u v:list nat) m : fold_right Nat.max m (u++v)=
  Nat.max (fold_right Nat.max m u) (fold_right Nat.max m v).
Proof. induction u; cbn [app fold_right]; [pose proof (proj1 (max_list_bound v m)); lia|rewrite IHu; lia]. Qed.
Lemma width_valid m p : interpret (width m) p=schedule m p.
Proof.
  unfold schedule,newvars; induction p; cbn [width interpret az au an av ac ad vars flat_map fold_right]; auto.
  - destruct b; reflexivity.
  - destruct (slot i); reflexivity.
  - rewrite flat_map_app,max_append; now rewrite IHp1,IHp2.
  - rewrite flat_map_app,max_append; now rewrite IHp1,IHp2.
Qed.
Lemma r_max {X} o (G:env X) f g : R o G f -> R o G g -> R o G (fun x=>Nat.max (f x) (g x)).
Proof.
  intros F H; eapply r_ext; [apply (r_lecase o G f g g f); auto|].
  intro x; cbv beta; destruct (Nat.leb_spec0 (f x) (g x)); lia.
Qed.
Lemma width_rules o : alg_rules o width.
Proof.
  constructor; unfold op1,op2,op3; cbn [width az au an av ac ad]; intros; try basic_num; try (apply r_max; assumption).
  eapply r_ext; [apply (r_eqcase o _ (fun w=>y w mod 2) (fun _=>0) x
    (fun w=>Nat.max (y w/2) (x w))); try basic_num; apply r_max; basic_num|].
  intro w; cbv beta; rewrite slot_mod; now destruct (Nat.eqb _ 0).
Qed.
