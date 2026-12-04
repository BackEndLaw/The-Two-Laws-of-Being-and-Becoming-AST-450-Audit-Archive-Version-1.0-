# The zeros in the law's coordinates

**Author:** Kingsley Nkrumah  
**Status:** Coordinate theorem and interpretive reading. The theorem characterizes the critical-line condition for an individual nonreal point; the universal Riemann Hypothesis remains the assertion that every nontrivial zero satisfies it.

## Convention

For a pair [math]a,b[/math], set

\[
P=a+b,\qquad \Delta=a-b,\qquad \lambda=ab,\qquad A=\frac{ab}{2}.
\]

Then

\[
P^2=\Delta^2+8A.
\]

Pairing A takes \(b=1-s\), so \(P=1\) and \(P^2=1\). Pairing B takes \(b=1-\overline{s}\). Write \(s=\sigma+i\gamma\). A strict inequality is understood to compare real quantities; in particular, saying a share is negative or exceeds 1 includes its being real.

## Theorem 3: Zero-coordinate characterization

Let \(\rho=\sigma+i\gamma\) be a nontrivial zero of \(\zeta\), and assume Lemma 4 establishes \(\gamma\ne0\). For Pairing A write

\[
\Delta_A=\rho-(1-\rho),\qquad A=\frac{\rho(1-\rho)}2,
\]

and for Pairing B write

\[
\Delta_B=\rho-(1-\overline{\rho}).
\]

Then the following conditions are equivalent:

1. The refused share \(\Delta_A^2\) is real.
2. The refused share \(\Delta_A^2\) is negative.
3. The carried share \(8A=4\rho(1-\rho)\) is real.
4. The carried share exceeds the whole: \(8A>P^2=1\), equivalently \(A>1/8\).
5. The conjugate mirror fixes the zero: \(\rho=1-\overline{\rho}\).
6. The Pairing B difference is balanced: \(\Delta_B=0\).
7. \(\sigma=1/2\), the critical-line condition at \(\rho\).

### Proof

For Pairing A,

\[
\Delta_A=2\rho-1=(2\sigma-1)+2i\gamma,
\]

so

\[
\operatorname{Im}(\Delta_A^2)=4(2\sigma-1)\gamma
=8\left(\sigma-\frac12\right)\gamma.
\]

Also,

\[
8A=4\rho(1-\rho),\qquad
\operatorname{Im}(8A)=4\gamma(1-2\sigma)
=-8\left(\sigma-\frac12\right)\gamma.
\]

Since \(\gamma\ne0\), each imaginary part vanishes exactly when \(\sigma=1/2\). Thus (1), (3), and (7) are equivalent.

On the critical line,

\[
\Delta_A^2=-4\gamma^2<0,
\qquad
8A=1+4\gamma^2>1.
\]

Therefore (7) implies (2) and (4). Conversely, (2) entails that \(\Delta_A^2\) is real, so (2) implies (1); and (4), interpreted as an inequality of real quantities, entails that \(8A\) is real, so (4) implies (3). This proves the equivalence of (1)--(4) with (7).

For Pairing B,

\[
\Delta_B=\rho-(1-\overline{\rho})=2\sigma-1.
\]

Hence (5), (6), and (7) are equivalent. Combining the two pairings proves the theorem. \(\square\)

## The decisive line

The coordinate identity

\[
\operatorname{Im}(8A)=4\gamma(1-2\sigma)
\]

shows, for a nonreal point, that the carried share is real exactly on the critical line. Equivalently, on that line the Pairing A refused share is real and negative and the carried share exceeds the whole. Thus Theorem 3 gives several equivalent coordinate descriptions of the critical-line condition **at an individual nonreal zero**.

The theorem is a condition on the zero set, not a proof that every nontrivial zero satisfies the condition. The Riemann Hypothesis is the universal assertion that all nontrivial zeros lie on the critical line.

## The two pairings

The pairings must not be conflated:

- **Pairing A**, \(s\) with \(1-s\): \(\Delta_A=2s-1\). On the critical line, \(\Delta_A^2=-4\gamma^2<0\). This is the negative-refused-share formulation.
- **Pairing B**, \(s\) with \(1-\overline{s}\): \(\Delta_B=2\sigma-1\). The condition \(\Delta_B=0\) is exactly \(\sigma=1/2\). This is the balanced-mirror formulation.

Thus

\[
\text{Pairing A: }\Delta_A^2<0
\qquad\text{and}\qquad
\text{Pairing B: }\Delta_B=0
\]

are different quantities that characterize the same critical-line condition for nonreal points. The phrase “zero refused share” refers to Pairing B; “negative refused share” refers to Pairing A.

## The pen reading

For real side lengths \(a,b\) with fixed perimeter \(P=1\), the relation \(P^2=\Delta^2+8A\) gives \(A\le P^2/8=1/8\). On the critical line, the complex-coordinate values instead give \(A=1/8+\gamma^2/2>1/8\). In the framework's pen metaphor, the value lies past the real-area ceiling: \(\Delta_A^2<0\), so no real pair of side lengths realizes those same perimeter and area values.

This is a geometric interpretation of the coordinate calculation. The real-rectangle comparison is not, by itself, an additional theorem about zeta zeros.

## Example values

The following are approximate coordinate values for the first three positive ordinates of nontrivial zeros, under the critical-line condition:

| Zero | \(\gamma\) | \(\Delta_A^2=-4\gamma^2\) | \(8A=1+4\gamma^2\) | \(A=1/8+\gamma^2/2\) vs. \(A_{\max}=1/8\) |
|---:|---:|---:|---:|---:|
| 1 | 14.134725 | \(-799.1618\) | 800.1618 | 100.0202 vs. 0.125 |
| 2 | 21.022040 | \(-1767.7046\) | 1768.7046 | 221.0881 vs. 0.125 |
| 3 | 25.010858 | \(-2502.1720\) | 2503.1720 | 312.8965 vs. 0.125 |

Each row satisfies \(\Delta_A^2+8A=1=P^2\), up to rounding.

## The “leak” interpretation

For Pairing A, the two shares have opposite imaginary parts off the critical line, so their sum remains the real number \(1\). On the line, both shares are real, with \(\Delta_A^2=-4\gamma^2\) and \(8A=1+4\gamma^2\).

Calling the off-line imaginary parts a “leak” is the framework's interpretive analogy. The exact mathematical statement is that the shares are nonreal away from the critical line (for \(\gamma\ne0\)) and their imaginary parts cancel in the budget identity. No physical interpretation follows from that algebra alone.

## Scope and proof boundary

The calculation proves equivalences among coordinate conditions for a given nonreal point. To obtain RH, one still needs a reason that every nontrivial zero satisfies one of these equivalent conditions. The coordinate theorem itself does not supply that universal zero-location assertion.
