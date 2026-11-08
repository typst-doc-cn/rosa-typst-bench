= Angle chasing in a cyclic quadrilateral

A quadrilateral is _cyclic_ when its vertices lie on one circle. Two propositions from Book III of the _Elements_ supply the whole angle-chasing toolkit: angles in the same segment are equal, and opposite angles of a cyclic quadrilateral are supplementary.

*Proposition (Euclid III.21).* Let $A$, $B$, $C$, $D$ lie on a circle, with $C$ and $D$ on the same side of the chord $A B$. Then

$
  ∠ A C B = ∠ A D B .
$

Both subtend the arc $A B$; the angle at the centre is twice each of them (III.20).

*Proposition (Euclid III.22).* If $A B C D$ is cyclic, then

$
  ∠ D A B + ∠ B C D = 180°, wide ∠ A B C + ∠ C D A = 180° .
$

_Proof._ Draw the diagonal $A C$. The angles of $△ A B C$ sum to two right angles, so

$
  ∠ B A C + ∠ A B C + ∠ B C A = 180° .
$

By III.21, $∠ B A C = ∠ B D C$, since both stand on the arc $B C$, and $∠ B C A = ∠ B D A$, since both stand on the arc $A B$. Substituting,

$
  ∠ B D C + ∠ A B C + ∠ B D A = 180° ,
$

and the left-hand side is precisely $∠ C D A + ∠ A B C$. $□$

The exterior form follows: if $B C$ is produced to $E$, then

$
  ∠ D C E = 180° - ∠ B C D = ∠ D A B .
$

This is the form most often used: it turns a distant angle into an adjacent one.

*Example.* Let $A B C D$ be cyclic with $B C = C D$ and $∠ B A D = 100°$. Then III.22 gives $∠ B C D = 80°$, and $△ B C D$ is isosceles with apex at $C$, so

$
  ∠ C B D = ∠ C D B = (180° - 80°) / 2 = 50° .
$

Hence $∠ B A C = ∠ B D C = 50°$ and $∠ C A D = ∠ C B D = 50°$, so the diagonal $A C$ bisects $∠ B A D$.

= The power of a point

*Proposition (Euclid III.35).* If two chords $A C$ and $B D$ of a circle meet at a point $E$ inside it, then

$
  A E ⋅ E C = B E ⋅ E D .
$

_Proof._ The angles $∠ A E B$ and $∠ D E C$ are vertical, hence equal. Also $∠ A B E = ∠ A B D$ and $∠ D C E = ∠ D C A$ stand on the same arc $A D$, so they are equal by III.21. Therefore $△ A E B ∼ △ D E C$, and

$
  (A E) / (D E) = (B E) / (C E), wide "that is," wide A E ⋅ C E = B E ⋅ D E . wide □
$

The common value depends only on $E$. For a circle of centre $O$, radius $r$, and a point $P$ with $d = O P$, define

$
  op("pow") (P) = d^2 - r^2.
$

For any line through $P$ meeting the circle at $A$ and $B$ one has, in directed lengths,

$
  P A ⋅ P B = op("pow") (P) = d^2 - r^2.
$

When $P$ is outside and the line is tangent at $T$, the two intersections coincide and III.36 gives the same identity in the form

$
  P T^2 = d^2 - r^2.
$

For an interior point the directed product is negative; Euclid states only magnitudes, which is why III.35 speaks of rectangles.

*Example.* Let $r = 5$ and $O P = 13$. The tangent length is

$
  P T = sqrt(13^2 - 5^2) = sqrt(144) = 12 .
$

The secant through $O$ meets the circle at the near point $A$ and the far point $B$, with $P A = 13 - 5 = 8$ and $P B = 13 + 5 = 18$, and indeed

$
  8 ⋅ 18 = 144 = 12^2.
$

Finally, the locus of points having equal power with respect to two circles is a line, the _radical axis_. If the centres $O_1$, $O_2$ are a distance $d$ apart and the radii are $r_1$, $r_2$, a point at distance $x$ from $O_1$ along $O_1 O_2$ and height $h$ satisfies

$
  x^2 + h^2 - r_1^2 = (d - x)^2 + h^2 - r_2^2,
$

so the height cancels and

$
  x = (d^2 + r_1^2 - r_2^2) / (2 d).
$

So the radical axis is perpendicular to the line of centres.
