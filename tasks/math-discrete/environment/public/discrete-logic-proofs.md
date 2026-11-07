
# Natural Deduction for Propositional Logic

We build formulas from atoms $p,q,r,\dots$ using $\neg$, $\land$, $\lor$, $\to$, and the falsity constant $\bot$. A derivation is a finite tree of formulas: the leaves are assumptions, and every internal node is the conclusion of a rule whose premises are the formulas directly above it. Writing $[\varphi]^n$ marks an assumption $\varphi$ that the rule labelled $n$ may discharge. We write $\Gamma\vdash\varphi$ when some derivation of $\varphi$ has all its undischarged assumptions in $\Gamma$, and $\vdash\varphi$ when none remain.

Each connective has an introduction rule, which concludes a formula with that connective as its main symbol, and an elimination rule, which consumes one. For conjunction and disjunction:
$$\frac{\varphi\quad\psi}{\varphi\land\psi}\ \land\text{I} \qquad \frac{\varphi\land\psi}{\varphi}\ \land\text{E} \qquad \frac{\varphi\land\psi}{\psi}\ \land\text{E}$$
$$\frac{\varphi}{\varphi\lor\psi}\ \lor\text{I} \qquad \frac{\psi}{\varphi\lor\psi}\ \lor\text{I} \qquad \frac{\varphi\lor\psi\quad \begin{array}{c}[\varphi]^n\\ \vdots\\ \chi\end{array}\quad \begin{array}{c}[\psi]^n\\ \vdots\\ \chi\end{array}}{\chi}\ \lor\text{E}$$

For the conditional and negation:
$$\frac{\begin{array}{c}[\varphi]^n\\ \vdots\\ \psi\end{array}}{\varphi\to\psi}\ \to\text{I} \qquad \frac{\varphi\to\psi\quad\varphi}{\psi}\ \to\text{E}$$
$$\frac{\begin{array}{c}[\varphi]^n\\ \vdots\\ \bot\end{array}}{\neg\varphi}\ \neg\text{I} \qquad \frac{\neg\varphi\quad\varphi}{\bot}\ \neg\text{E} \qquad \frac{\begin{array}{c}[\neg\varphi]^n\\ \vdots\\ \bot\end{array}}{\varphi}\ \bot\text{C}$$

The rule $\bot\text{C}$ is the classical absurdity rule: it concludes a positive formula $\varphi$ while discharging an assumption of its negation. Intuitionistic logic keeps $\to\text{I}$, $\neg\text{I}$ and $\neg\text{E}$ but drops $\bot\text{C}$. In $\lor\text{E}$ the same formula $\chi$ must be derived in both branches, and in $\to\text{I}$ and $\neg\text{I}$ the discharged assumptions are the displayed ones; discharging is permitted but never required, so a rule may be applied even when no matching assumption occurs. Quantifiers extend the system with
$$\frac{\varphi(a)}{\forall x\,\varphi(x)}\ \forall\text{I} \qquad \frac{\forall x\,\varphi(x)}{\varphi(t)}\ \forall\text{E} \qquad \frac{\varphi(t)}{\exists x\,\varphi(x)}\ \exists\text{I} \qquad \frac{\exists x\,\varphi(x)\quad \begin{array}{c}[\varphi(a)]^n\\ \vdots\\ \chi\end{array}}{\chi}\ \exists\text{E},$$
where $t$ is a closed term and $a$ is an eigenvariable: in $\forall\text{I}$ and $\exists\text{E}$ the constant $a$ must not occur in the conclusion, in the quantifier premise, or in any undischarged assumption.

As an example, contraposition is derivable with no premises. The goal is $\vdash(\varphi\to\psi)\to(\neg\psi\to\neg\varphi)$.

1. $\varphi\to\psi$ — assumption
2. $\neg\psi$ — assumption
3. $\varphi$ — assumption
4. $\psi$ — $\to\text{E}$ from 1 and 3
5. $\bot$ — $\neg\text{E}$ from 2 and 4
6. $\neg\varphi$ — $\neg\text{I}$ on 3–5, discharging 3
7. $\neg\psi\to\neg\varphi$ — $\to\text{I}$ on 2–6, discharging 2
8. $(\varphi\to\psi)\to(\neg\psi\to\neg\varphi)$ — $\to\text{I}$ on 1–7, discharging 1

Every assumption introduced in the derivation is discharged by the end, so the sequent $\vdash(\varphi\to\psi)\to(\neg\psi\to\neg\varphi)$ is established. The proof never uses $\bot\text{C}$, so contraposition is already intuitionistically valid; its converse $(\neg\psi\to\neg\varphi)\to(\varphi\to\psi)$ is where classical reasoning is needed. In general a derivation shows $\Gamma\vdash\varphi$ only, and the connection with truth is the soundness theorem: if $\Gamma\vdash\varphi$ then every valuation satisfying all of $\Gamma$ satisfies $\varphi$. The converse, completeness, states that $\Gamma\models\varphi$ implies $\Gamma\vdash\varphi$, so the two notions coincide for classical propositional logic.
