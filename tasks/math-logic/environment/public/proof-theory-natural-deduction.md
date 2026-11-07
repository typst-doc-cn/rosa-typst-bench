
# Two proof systems

Gentzen's 1935 dissertation introduced two formalizations of first-order logic that remain the reference points for structural proof theory. **Natural deduction** mirrors mathematical practice: each connective has introduction rules that build a formula and elimination rules that consume it, and assumptions may be discharged. **Sequent calculus** instead rewrites whole entailments $\Gamma \Rightarrow \Delta$, each connective handled by a left and a right rule.

## Natural deduction

Write $\Gamma \vdash A$ for "there is a derivation of $A$ from the undischarged assumptions $\Gamma$". The core rules of intuitionistic natural deduction are:

$$
\frac{\Gamma, A \vdash B}{\Gamma \vdash A \to B}\;{\to}I
\qquad
\frac{\Gamma \vdash A \to B \qquad \Gamma \vdash A}{\Gamma \vdash B}\;{\to}E
\qquad
\frac{\Gamma \vdash A \qquad \Gamma \vdash B}{\Gamma \vdash A \land B}\;{\land}I
\qquad
\frac{\Gamma \vdash A \land B}{\Gamma \vdash A}\;{\land}E_1
$$

$$
\frac{\Gamma \vdash A}{\Gamma \vdash A \lor B}\;{\lor}I_1
\qquad
\frac{\Gamma \vdash A \lor B \qquad \Gamma, A \vdash C \qquad \Gamma, B \vdash C}{\Gamma \vdash C}\;{\lor}E
\qquad
\frac{\Gamma \vdash \bot}{\Gamma \vdash A}\;{\bot}E
$$

Universal generalization carries the *eigenvariable condition*: from $\Gamma \vdash A(x)$ infer $\Gamma \vdash \forall x\, A(x)$ only when $x$ is not free in $\Gamma$, lest $\forall x\, P(x)$ follow from the assumption $P(x)$.

A short derivation shows double-negation introduction, $\vdash A \to \lnot\lnot A$:

$$
\frac{\dfrac{\dfrac{[A]^1 \quad [\lnot A]^2}{\bot}\;{\lnot}E}{\lnot\lnot A}\;{\lnot}I^{2}}{A \to \lnot\lnot A}\;{\to}I^{1}
$$

The labels mark discharged assumptions; the conclusion depends on none.

## Sequent calculus and cut

A sequent $\Gamma \Rightarrow \Delta$ has a list of antecedents and a list of succedents, read as "the conjunction of $\Gamma$ entails the disjunction of $\Delta$". Logical rules apply only to the principal formula, for example

$$
\frac{\Gamma, A \Rightarrow \Delta \qquad \Gamma \Rightarrow B, \Delta}{\Gamma \Rightarrow A \to B, \Delta}\;{\to}R
\qquad
\frac{\Gamma \Rightarrow A, \Delta \qquad \Gamma, B \Rightarrow \Delta}{\Gamma, A \to B \Rightarrow \Delta}\;{\to}L
$$

Adding the *cut* rule encapsulates arbitrary lemmas:

$$
\frac{\Gamma \Rightarrow \Delta, A \qquad \Gamma, A \Rightarrow \Delta}{\Gamma \Rightarrow \Delta}\;\text{cut}
$$

**Cut elimination theorem (Gentzen).** Every derivation in the sequent calculus can be effectively transformed into a derivation of the same end-sequent containing no application of cut. The proof is a double induction on the cut formula and on derivation height, pushing cuts upward until one premise is an axiom.

Two corollaries explain its centrality. The *subformula property*: a cut-free derivation mentions only subformulas of its end-sequent, giving consistency, since no cut-free derivation ends in $\Rightarrow \bot$. And propositional derivability becomes decidable, since proof search need never guess an intermediate formula.

## Normalization

Natural deduction has an analogous result. A proof in which an introduction is immediately followed by the matching elimination contains a *detour*, for instance

$$
\frac{\left(\dfrac{\dfrac{\vdots}{[A]^1 \quad \vdots \quad B}}{A \to B}\;{\to}I^{1}\right) \qquad \dfrac{\vdots}{A}}{B}\;{\to}E
\;\;\longmapsto\;\;
\frac{\vdots}{B}
$$

Contracting redexes terminates by strong normalization, and the normal form is unique up to the order of independent contractions. This is the proof-theoretic shadow of $\beta$-reduction: a cut on $A \to B$ becomes a detour on the corresponding function type.
