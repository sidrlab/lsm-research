From Stdlib Require Import Lists.List.
From SURKV Require Import Epistemic.
Import ListNotations.
Set Universe Polymorphism.

Section Certificates.
Context {W T I : Type} (t : W -> T) (B : W -> Prop)
 (C : I -> W -> Prop) (P : T -> Prop).
Definition accepts (s : list I) (w : W) :=
 forall i, In i s -> C i w.
Definition covers (s : list I) :=
 forall w, B w -> ~ P (t w) -> exists i, In i s /\ ~ C i w.
Definition certifies (s : list I) :=
 knows t (upd B (accepts s)) P.

Theorem cover_certifies s :
 (forall w, ~~ P (t w) -> P (t w)) ->
 covers s -> certifies s.
Proof.
 intros stable H w [HB HA]. apply stable. intro Hbad.
 destruct (H w HB Hbad) as [i [Hi Hnot]]. apply Hnot, HA, Hi.
Qed.

Lemma finite_failure s w :
 (forall i, C i w \/ ~ C i w) ->
 ~ accepts s w -> exists i, In i s /\ ~ C i w.
Proof.
 intros dec H. induction s as [|i rest IH].
 - exfalso. apply H. intros j Hj; inversion Hj.
 - destruct (dec i) as [yes|no].
   + assert (F : ~ accepts rest w).
     { intro good. apply H. intros j [E|J].
       - subst j; exact yes.
       - apply good, J. }
     destruct (IH F) as [j [J bad]]. exists j; split; [right; exact J|exact bad].
   + exists i; split; [left; reflexivity|exact no].
Qed.

Theorem certifies_cover s :
 (forall i w, C i w \/ ~ C i w) ->
 certifies s -> covers s.
Proof.
 intros dec H w HB Hbad.
 apply finite_failure; [intro i; apply dec|].
 intro HA. apply Hbad. apply H. split; assumption.
Qed.

Theorem certificate_equivalence s :
 (forall i w, C i w \/ ~ C i w) ->
 (forall w, ~~ P (t w) -> P (t w)) ->
 (certifies s <-> covers s).
Proof.
 intros dec stable; split.
 - apply certifies_cover, dec.
 - apply cover_certifies, stable.
Qed.

Theorem certificate_true s w :
 B w -> (forall i, In i s -> C i w) ->
 certifies s -> P (t w).
Proof. intros HB HA H; apply H; split; assumption. Qed.
Theorem certificate_extend s u :
 (forall i, In i s -> In i u) -> certifies s -> certifies u.
Proof.
 intros incl H w [HB HA]. apply H. split; [exact HB|].
 intros i Hi; apply HA, incl, Hi.
Qed.
End Certificates.
