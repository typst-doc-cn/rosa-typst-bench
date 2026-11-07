
# Angle chasing in a cyclic quadrilateral

A quadrilateral is *cyclic* when its vertices lie on one circle. Two propositions from Book III of the *Elements* supply the whole angle-chasing toolkit: angles in the same segment are equal, and opposite angles of a cyclic quadrilateral are supplementary.

**Proposition (Euclid III.21).** Let $A$, $B$, $C$, $D$ lie on a circle, with $C$ and $D$ on the same side of the chord $AB$. Then
$$\angle ACB = \angle ADB .$$

Both subtend the arc $AB$; the angle at the centre is twice each of them (III.20).

**Proposition (Euclid III.22).** If $ABCD$ is cyclic, then
$$\angle DAB + \angle BCD = 180^\circ, \qquad \angle ABC + \angle CDA = 180^\circ .$$

*Proof.* Draw the diagonal $AC$. The angles of $\triangle ABC$ sum to two right angles, so
$$\angle BAC + \angle ABC + \angle BCA = 180^\circ .$$
By III.21, $\angle BAC = \angle BDC$, since both stand on the arc $BC$, and $\angle BCA = \angle BDA$, since both stand on the arc $AB$. Substituting,
$$\angle BDC + \angle ABC + \angle BDA = 180^\circ ,$$
and the left-hand side is precisely $\angle CDA + \angle ABC$. $\square$

The exterior form follows: if $BC$ is produced to $E$, then
$$\angle DCE = 180^\circ - \angle BCD = \angle DAB .$$
This is the form most often used: it turns a distant angle into an adjacent one.

**Example.** Let $ABCD$ be cyclic with $BC = CD$ and $\angle BAD = 100^\circ$. Then III.22 gives $\angle BCD = 80^\circ$, and $\triangle BCD$ is isosceles with apex at $C$, so
$$\angle CBD = \angle CDB = \frac{180^\circ - 80^\circ}{2} = 50^\circ .$$
Hence $\angle BAC = \angle BDC = 50^\circ$ and $\angle CAD = \angle CBD = 50^\circ$, so the diagonal $AC$ bisects $\angle BAD$.

# The power of a point

**Proposition (Euclid III.35).** If two chords $AC$ and $BD$ of a circle meet at a point $E$ inside it, then
$$AE \cdot EC = BE \cdot ED .$$

*Proof.* The angles $\angle AEB$ and $\angle DEC$ are vertical, hence equal. Also $\angle ABE = \angle ABD$ and $\angle DCE = \angle DCA$ stand on the same arc $AD$, so they are equal by III.21. Therefore $\triangle AEB \sim \triangle DEC$, and
$$\frac{AE}{DE} = \frac{BE}{CE}, \qquad\text{that is,}\qquad AE \cdot CE = BE \cdot DE . \qquad \square$$

The common value depends only on $E$. For a circle of centre $O$, radius $r$, and a point $P$ with $d = OP$, define
$$\operatorname{pow}(P) = d^{2} - r^{2}.$$
For any line through $P$ meeting the circle at $A$ and $B$ one has, in directed lengths,
$$PA \cdot PB = \operatorname{pow}(P) = d^{2} - r^{2}.$$
When $P$ is outside and the line is tangent at $T$, the two intersections coincide and III.36 gives the same identity in the form
$$PT^{\,2} = d^{2} - r^{2}.$$
For an interior point the directed product is negative; Euclid states only magnitudes, which is why III.35 speaks of rectangles.

**Example.** Let $r = 5$ and $OP = 13$. The tangent length is
$$PT = \sqrt{13^{2} - 5^{2}} = \sqrt{144} = 12 .$$
The secant through $O$ meets the circle at the near point $A$ and the far point $B$, with $PA = 13 - 5 = 8$ and $PB = 13 + 5 = 18$, and indeed
$$8 \cdot 18 = 144 = 12^{2}.$$

Finally, the locus of points having equal power with respect to two circles is a line, the *radical axis*. If the centres $O_1$, $O_2$ are a distance $d$ apart and the radii are $r_1$, $r_2$, a point at distance $x$ from $O_1$ along $O_1O_2$ and height $h$ satisfies
$$x^{2} + h^{2} - r_1^{2} = (d - x)^{2} + h^{2} - r_2^{2},$$
so the height cancels and
$$x = \frac{d^{2} + r_1^{2} - r_2^{2}}{2d}.$$
So the radical axis is perpendicular to the line of centres.
