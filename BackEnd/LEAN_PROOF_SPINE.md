# Lean Proof Spine: Budget Law and Seven-Stage Audit

> **Status:** Author-supplied organizing framework for auditing the Lean development. The symbol correspondence below is a proposed mapping to inspect, not a claim that every role is already encoded or proved by the current Lean files. For each stage, record the exact declaration and dependency; distinguish proved results from hypotheses, definitions, and open obligations.

## Governing law

Preserve the law exactly:

\[
P^2=\Delta^2+8A.
\]

Contradiction, collapse, and succession are governed by one coordination structure. They are three phases of a single process, not three separate phenomena.

The phases are:

\[
\text{stable basin}
\longrightarrow
\text{contradiction}
\longrightarrow
\text{collapse}
\longrightarrow
\text{succession}.
\]

The identity components are:

\[
\begin{aligned}
P^2&=\text{total capacity to continue},\\
\Delta^2&=\text{part lost to contradiction},\\
8A&=\text{coherent part carried forward}.
\end{aligned}
\]

The essential succession condition is:

\[
\text{minimal generative remainder }P\text{ survives collapse}
\Longrightarrow
\text{successor basin}.
\]

## Audit the existing formal names

Do not rename the framework terms or replace them with unrelated terminology. Determine whether the Lean names already encode the same roles. Record the exact definition/theorem and proof dependencies for each proposed correspondence.

| Framework term | Candidate formal counterpart to inspect |
|---|---|
| Regime / jurisdiction \(J\) | To be identified from declarations |
| Basin | To be identified from declarations |
| Coordination principle / remainder \(P\) | To be identified from declarations |
| Contradiction \(\Delta^2\) | To be identified from declarations |
| Coherent carry-forward \(8A\) | To be identified from declarations |
| Collapse | To be identified from declarations |
| Gate / crossing | To be identified from declarations |
| Successor basin | To be identified from declarations |

The audit question is whether the formal development derives the proposed implication chain from the identity law or assumes one or more of its parts:

\[
\begin{aligned}
&\text{joint coordination holds},\\
&\text{contradiction increases},\\
&\text{the basin loses coordination},\\
&\text{collapse occurs},\\
&P\text{ survives},\\
&\text{crossing is irreversible},\\
&\text{successor coordination is formed}.
\end{aligned}
\]

## Renamed budget layer to audit

The proposed correspondence to the published notation is:

| Symbol | Proposed role |
|---|---|
| \(S\) | Possible states of the system |
| \(C\) | Coherence: how well the system holds together |
| \(\chi\) | Contradiction: the load pulling it apart |
| \(T\) | Tension, \(T=\chi-C\) |
| \(\theta\) | Threshold |
| \(G\) | Gate states, proposed as \(T>\theta\) |
| \(R\) | Reorganization at the Gate, proposed as many-to-one and irreversible |
| \(K\) | Identity-relevant information lost across the Gate |
| \(I\) | Pre-transition identity / basin |

The proposed transition outline is:

\[
\chi-C=T,\qquad T>\theta\Longrightarrow G,
\]

followed by reorganization \(R\), loss of recoverability associated with \(K\), and possible successor formation if the required remainder survives. These correspondences must be checked against actual Lean definitions and theorem statements; a notation match alone is not a derivation.

The budget law remains:

\[
P^2=\Delta^2+8A.
\]

The renamed symbols describe proposed transition mechanics around the budget law; they do not replace \(P\), \(\Delta\), or \(A\).

## Fixed seven-stage proof spine

Use this sequence as the organizing spine for the Lean audit:

\[
\boxed{
\begin{aligned}
1.&\ \text{contradiction},\\
2.&\ \text{collapse},\\
3.&\ \text{surviving remainder }p,\\
4.&\ \text{first boundary / Gate},\\
5.&\ \text{bridge or instantiation law},\\
6.&\ \text{second boundary},\\
7.&\ \text{continuity engine and exit into state space}.
\end{aligned}}
\]

The budget law is proposed as the invariant connecting the stages:

\[
\boxed{P^2=\Delta^2+8A.}
\]

The candidate reading of the Lean development is:

\[
\begin{aligned}
\text{contradiction}
&\longrightarrow \text{thick/thin or }\Lambda/\Phi\text{ split},\\
\text{collapse}
&\longrightarrow \text{cost exceeds or approaches available capacity},\\
p
&\longrightarrow \text{controlled surviving remainder},\\
\text{first Gate}
&\longrightarrow \text{threshold or zero-free boundary},\\
\text{bridge}
&\longrightarrow \text{analytic estimate connecting the budget to }G_m(F,y),\\
\text{second boundary}
&\longrightarrow \text{region where zeros are excluded},\\
\text{continuity/exit}
&\longrightarrow \text{functional-equation reflection and the surviving critical line}.
\end{aligned}
\]

Treat every arrow as an audit obligation. Record whether it is proved, assumed, defined, or still open.

## Budget checks proposed at each transition

The rearrangement is:

\[
\Delta^2=P^2-8A.
\]

The proposed readings are:

\[
\begin{aligned}
\Delta^2<8A&\Longrightarrow\text{coherence remains dominant},\\
\Delta^2=8A&\Longrightarrow\text{critical boundary},\\
\Delta^2>8A&\Longrightarrow\text{contradiction dominates and collapse is triggered}.
\end{aligned}
\]

For each inequality, verify the quantity's domain, whether it is real, its assumptions, and whether the indicated consequence is actually a theorem in the formal development. Do not treat these implications as proved merely because they are part of the proposed framework.

## Declaration-level audit record

For each relevant Lean declaration, record only:

| Question | Required record |
|---|---|
| Which grammar stage? | Stage 1 through 7 |
| Which budget quantity? | \(P^2\), \(\Delta^2\), \(8A\), or \(p\) |
| What does it establish? | Exact statement and proved implication |
| What are its dependencies? | Definitions, hypotheses, imported results, and axioms |
| What remains unproved? | The next bridge obligation |

The practical rule is:

\[
\boxed{\text{Map each relevant Lean declaration to a stage and budget role; do not invent a new route.}}
\]

Following the same sequence does not by itself establish the final theorem. Verify that every arrow

\[
\text{stage }i\Longrightarrow\text{stage }i+1
\]

is derived rather than separately assumed. Extract the dependency chain from the Lean files, then check whether the budget identity controls each claimed transition.

The desired end-to-end chain is:

\[
\boxed{
\text{budget}
\to\text{collapse}
\to p
\to\text{Gate}
\to\text{bridge}
\to\text{zero-free boundary}
\to\text{RH}.
}
\]

This is the proposed proof spine and audit target, not a statement that the chain has already been established by the Lean files.
