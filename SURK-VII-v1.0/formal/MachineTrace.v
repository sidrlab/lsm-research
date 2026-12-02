From SURKVII Require Export MachineModel.
Import ListNotations.
From Stdlib Require Import Lia.
Set Universe Polymorphism.
Lemma fuel_from_monotone n m o e s y : n <= m ->
  run_from n o e s = Some y -> run_from m o e s = Some y.
Proof.
  revert m s; induction n as [|n IH]; intros [|m] s L E; try discriminate; try lia.
  simpl in *. destruct (advance o e s) as [u|]; auto. apply IH; [lia|exact E].
Qed.

(* VII-XSH-01 *)
Lemma fuel_monotone n m o e x y : n <= m ->
  run n o e x = Some y -> run m o e x = Some y.
Proof.
unfold run; apply fuel_from_monotone.
Qed.
Lemma advance_oracle_ext o v e s : eqs o v -> advance o e s = advance v e s.
Proof.
  intro E. destruct s as [pc r]. unfold advance.
  destruct (unpack (instruction e pc / 4)) as [i j].
  destruct (instruction e pc mod 4) as [|[|[|k]]]; auto. now rewrite E.
Qed.

(* VII-XSH-02 *)
Lemma oracle_run_ext n x y e i : eqs x y -> run n x e i = run n y e i.
Proof.
intro E; unfold run. generalize (initial i) as s.
induction n as [|n IH]; intro s; simpl; auto. rewrite (advance_oracle_ext x y e s E).
destruct (advance y e s); auto.
Qed.
Lemma one_oracle_trace o e s :
  exists js : list nat, forall v, (forall j, In j js -> v j = o j) ->
  advance v e s = advance o e s.
Proof.
  destruct s as [pc r]; unfold advance.
  destruct (unpack (instruction e pc / 4)) as [i j].
  destruct (instruction e pc mod 4) as [|[|[|k]]]; try (exists []; intros; reflexivity).
  exists [r i]; intros v V. rewrite V; simpl; auto.
Qed.

(* VII-XSH-03 *)
Lemma finite_oracle_trace n o e x y : run n o e x = Some y ->
  exists js : list nat, forall v : stream,
    (forall j, In j js -> v j = o j) -> run n v e x = Some y.
(* Generalize to run_from and record an index only at an oracle instruction. *)
Proof.
unfold run. generalize (initial x) as s.
induction n as [|n IH]; intros s E; [discriminate|].
destruct (one_oracle_trace o e s) as [js J].
simpl in E. destruct (advance o e s) as [u|] eqn:A.
- destruct (IH u E) as [ks K]. exists (js ++ ks).
  intros v V; simpl; rewrite (J v ltac:(intros; apply V; auto using in_or_app)). apply K; intros; apply V; auto using in_or_app.
- exists js; intros v V; simpl; now rewrite (J v V).
Qed.
Definition Kstage (n e : nat) :=
  match run n empty_oracle e e with Some _ => true | None => false end.
(* VII-XSH-04 *)
Lemma finite_halting_approx (o : stream) : names haltset o -> forall js : list nat,
  exists N, forall n, N <= n -> forall j, In j js -> Kstage n j = o j.
(* Induct on js, maximizing the finitely many halting computation lengths. *)
Proof.
intros O js; induction js as [|j js [N G]].
- exists 0; simpl; tauto.
- destruct (o j) eqn:E.
  + assert (H : haltset j) by (apply (O j), E).
    destruct H as [t [v V]]. exists (Nat.max N t).
    intros n L k [<-|K].
    * unfold Kstage. rewrite (fuel_monotone t n empty_oracle j j v) by (auto; lia); symmetry; exact E.
    * apply G; auto; lia.
  + exists N; intros n L k [<-|K]; [|apply G; auto].
    unfold Kstage. destruct (run n empty_oracle j j) as [v|] eqn:A; auto using eq_sym.
    assert (H : haltset j) by (exists n,v; exact A). apply O in H; congruence.
Qed.
