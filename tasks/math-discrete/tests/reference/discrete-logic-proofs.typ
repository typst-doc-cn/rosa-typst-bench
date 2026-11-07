= Natural Deduction for Propositional Logic

We build formulas from atoms $p, q, r, dots$ using $not$, $and$, $or$, $arrow.r$, and the falsity constant $bot$. A derivation is a finite tree of formulas: the leaves are assumptions, and every internal node is the conclusion of a rule whose premises are the formulas directly above it. Writing $[phi]^n$ marks an assumption $phi$ that the rule labelled $n$ may discharge. We write $Gamma tack.r phi$ when some derivation of $phi$ has all its undischarged assumptions in $Gamma$, and $tack.r phi$ when none remain.

Each connective has an introduction rule, which concludes a formula with that connective as its main symbol, and an elimination rule, which consumes one. For conjunction and disjunction:

$
frac(phi quad psi, phi and psi) thin and "I" wide frac(phi and psi, phi) thin and "E" wide frac(phi and psi, psi) thin and "E"
$

$
frac(phi, phi or psi) thin or "I" wide frac(psi, phi or psi) thin or "I" wide frac(phi or psi quad vec(delim: #none, [phi]^n, dots.v, chi) quad vec(delim: #none, [psi]^n, dots.v, chi), chi) thin or "E"
$

For the conditional and negation:

$
frac(vec(delim: #none, [phi]^n, dots.v, psi), phi arrow.r psi) thin arrow.r "I" wide frac(phi arrow.r psi quad phi, psi) thin arrow.r "E"
$

$
frac(vec(delim: #none, [phi]^n, dots.v, bot), not phi) thin not "I" wide frac(not phi quad phi, bot) thin not "E" wide frac(vec(delim: #none, [not phi]^n, dots.v, bot), phi) thin bot "C"
$

The rule $bot "C"$ is the classical absurdity rule: it concludes a positive formula $phi$ while discharging an assumption of its negation. Intuitionistic logic keeps $arrow.r "I"$, $not "I"$ and $not "E"$ but drops $bot "C"$. In $or "E"$ the same formula $chi$ must be derived in both branches, and in $arrow.r "I"$ and $not "I"$ the discharged assumptions are the displayed ones; discharging is permitted but never required, so a rule may be applied even when no matching assumption occurs. Quantifiers extend the system with

$
frac(phi(a), forall x thin phi(x)) thin forall "I" wide frac(forall x thin phi(x), phi(t)) thin forall "E" wide frac(phi(t), exists x thin phi(x)) thin exists "I" wide frac(exists x thin phi(x) quad vec(delim: #none, [phi(a)]^n, dots.v, chi), chi) thin exists "E",
$

where $t$ is a closed term and $a$ is an eigenvariable: in $forall "I"$ and $exists "E"$ the constant $a$ must not occur in the conclusion, in the quantifier premise, or in any undischarged assumption.

As an example, contraposition is derivable with no premises. The goal is $tack.r (phi arrow.r psi) arrow.r (not psi arrow.r not phi)$.

+ $phi arrow.r psi$ — assumption
+ $not psi$ — assumption
+ $phi$ — assumption
+ $psi$ — $arrow.r "E"$ from 1 and 3
+ $bot$ — $not "E"$ from 2 and 4
+ $not phi$ — $not "I"$ on 3–5, discharging 3
+ $not psi arrow.r not phi$ — $arrow.r "I"$ on 2–6, discharging 2
+ $(phi arrow.r psi) arrow.r (not psi arrow.r not phi)$ — $arrow.r "I"$ on 1–7, discharging 1

Every assumption introduced in the derivation is discharged by the end, so the sequent $tack.r (phi arrow.r psi) arrow.r (not psi arrow.r not phi)$ is established. The proof never uses $bot "C"$, so contraposition is already intuitionistically valid; its converse $(not psi arrow.r not phi) arrow.r (phi arrow.r psi)$ is where classical reasoning is needed. In general a derivation shows $Gamma tack.r phi$ only, and the connection with truth is the soundness theorem: if $Gamma tack.r phi$ then every valuation satisfying all of $Gamma$ satisfies $phi$. The converse, completeness, states that $Gamma models phi$ implies $Gamma tack.r phi$, so the two notions coincide for classical propositional logic.
