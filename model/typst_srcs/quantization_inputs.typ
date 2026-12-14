// "For Inputs" with min/max (asymmetric) quantization, laid out like quantization.pdf

#set page(margin: 1.8cm, numbering: "1")
#set text(size: 11.5pt)

#let blue = rgb("#1f5fbf")
#let red = rgb("#d02020")
#let green = rgb("#1a7f37")
#let purple = rgb("#7a3fb5")
#let c(col, x) = text(fill: col, x)
#let hl(x) = highlight(fill: rgb("#fff176"), extent: 2pt, x)

#let section(title) = block(above: 1.4em, below: 0.9em)[
  #text(fill: blue, size: 14pt, weight: "bold")[#underline(offset: 4pt, title)]
]

// number line from a to b, ticks = ((value, label), ...), used = (from, to) in red
#let numline(a, b, ticks, used: none, width: 13cm) = {
  let x(v) = (v - a) / (b - a) * width
  block(height: 1.5cm, width: width, above: 0.8em, below: 0.8em, {
    place(dy: 0.5cm, line(length: width, stroke: 0.9pt))
    if used != none {
      place(dx: x(used.at(0)), dy: 0.5cm,
        line(length: x(used.at(1)) - x(used.at(0)), stroke: 3pt + red))
    }
    for (v, label) in ticks {
      place(dx: x(v), dy: 0.32cm, line(angle: 90deg, length: 0.36cm, stroke: 0.9pt))
      place(dx: x(v) - 0.8cm, dy: 0.8cm, box(width: 1.6cm, align(center, text(size: 9.5pt, label))))
    }
  })
}

#section[For Inputs (min / max version)]

// sketch of a ReLU-like distribution
#grid(columns: (5.2cm, 1fr), gutter: 12pt, align: horizon,
  box(width: 5cm, height: 3cm, {
    place(dy: 2.6cm, line(length: 5cm, stroke: 0.9pt))
    place(dx: 1.6cm, dy: 0.1cm, line(angle: 90deg, length: 2.5cm, stroke: 0.9pt))
    let pts = ((1.6, 0.5), (2.0, 0.55), (2.25, 1.1), (2.5, 1.8), (2.9, 2.2), (3.5, 2.45), (4.8, 2.55))
    for i in range(pts.len() - 1) {
      let (p, q) = (pts.at(i), pts.at(i + 1))
      place(line(start: (p.at(0) * 1cm, p.at(1) * 1cm), end: (q.at(0) * 1cm, q.at(1) * 1cm), stroke: 1.4pt + blue))
    }
  }),
  [$->$ After ReLU there is nothing below 0. Symmetric quantization (the weight way)
   would never use the negative half of int8, and centering on the *average* still
   leaves part of the range unused.],
)

#c(purple)[*Idea:* Don't center on anything. Take the smallest and the largest input
and stretch them over the *whole* int8 range:
$"min"(I_x) -> -128$ and $"max"(I_x) -> 127$.]

$ i_x = S_i dot I_x + z_i $
#grid(columns: (1fr, 1fr), align: center,
  c(red)[$arrow.t$ new int8], c(red)[$arrow.t$ old fp32])

== Finding $S_i$ and $z_i$

We want two things to be true:

$ (1) quad S_i dot "max"(I_x) + z_i = 127 $
$ (2) quad S_i dot "min"(I_x) + z_i = -128 $

Subtract (2) from (1). #c(red)[$z_i$ cancels:]

$ S_i dot "max"(I_x) - S_i dot "min"(I_x) = 127 - (-128) $
$ S_i ("max"(I_x) - "min"(I_x)) = 255 $
#align(center, box(fill: rgb("#fff176"), inset: 8pt, radius: 2pt, $ S_i = 255 / ("max"(I_x) - "min"(I_x)) $))

So $255$ is the number of steps in int8, and $"max" - "min"$ is how wide our data is.

Now put $S_i$ back into (2) to get $z_i$:

$ z_i = -128 - S_i dot "min"(I_x) $

and since $z_i$ has to be an integer:

#align(center, box(fill: rgb("#fff176"), inset: 8pt, radius: 2pt, $ z_i = -128 - "round"(S_i dot "min"(I_x)) $))

== Example (same numbers as before)

$[0, 1, 3, 8, 10] quad -> quad "min" = 0, quad "max" = 10$

#numline(0, 10, ((0, [0]), (1, [1]), (3, [3]), (8, [8]), (10, [10])), used: (0, 10))

#c(red)[The whole width ($10 - 0 = 10$) gets all 255 steps.]

$ S_i = 255 / (10 - 0) = 25.5 $
$ z_i = -128 - "round"(25.5 dot 0) = -128 $

So to map everything from fp32 $->$ int8 we do

$ i_x = "round"(25.5 dot I_x - 128) $

$ i_(x "first") = 25.5 dot 0 - 128 = -128 $
$ i_(x "last") = 25.5 dot 10 - 128 = 127 $

All elements:

#align(center, table(columns: 6, inset: 7pt, align: center,
  [$I_x$], [0], [1], [3], [8], [10],
  [$25.5 I_x - 128$], [$-128$], [$-102.5$], [$-51.5$], [$76$], [$127$],
  [$i_x$], [$-128$], [$-102$], [$-52$], [$76$], [$127$],
))
#text(size: 9.5pt)[(halves round to the even integer)]

== Compared with the average way

With the average ($4.4$) we got $S_i = 22.68$ and the int8 range was $-99.78 -> 127$:

#numline(-128, 127, ((-128, [$-128$]), (-99.78, [$-99.78$]), (0, [0]), (127, [127])), used: (-99.78, 127), width: 13cm)

With min / max the range is $-128 -> 127$:

#numline(-128, 127, ((-128, [$-128$]), (0, [0]), (127, [127])), used: (-128, 127), width: 13cm)

== So the formulas to go from $I_x -> i_x$

$ S_i = 255 / ("max"(I_x) - "min"(I_x)) $
$ i_x = S_i I_x + z_i quad quad z_i = -128 - S_i "min"(I_x) $

Expanding it:

$ i_x = S_i I_x - S_i "min"(I_x) - 128 = S_i (I_x - "min"(I_x)) - 128 $

#c(red)[Read it as: shift so the minimum sits at 0, scale to $0 -> 255$, then move down by 128.]

#c(green)[*Note:* For actual inputs that land above 127 or below $-128$, fold them to 127 or $-128$, same as before.]

= Our conv1 input

This one is *not* after ReLU: the log-mel has negative values, but it is very lopsided, so the same idea helps.
From calibration: $"min" = -0.8809$, $"max" = 0.8877$, $"avg" = -0.6753$.

#c(green)[(Here "min" and "max" are the 0.1% and 99.9% points, averaged over 99 clips, so outliers don't stretch the range.)]

#grid(columns: (1fr, 1fr), gutter: 14pt,
  [
    *Average way*
    $ S_i = 127 / (0.8877 - (-0.6753)) = 81.25 $
    $ z_i = -"round"(81.25 dot (-0.6753)) = 55 $
    $ "min" -> -17 quad "max" -> 127 $
    #c(red)[144 of 256 levels used]
  ],
  [
    *Min / max way*
    $ S_i = 255 / (0.8877 - (-0.8809)) = 144.2 $
    $ z_i = -128 - "round"(144.2 dot (-0.8809)) = -1 $
    $ "min" -> -128 quad "max" -> 127 $
    #c(red)[256 of 256 levels used]
  ],
)

The smallest step we can tell apart is $1\/S_i$: $0.0123$ (average) vs $0.0069$ (min/max).

= Does the MAC change?

#c(red)[No.] Both ways are $i_x = S_i I_x + z_i$, only the numbers $S_i$, $z_i$ are different. So, same as before:

$ b' = "round"(S_w S_i B) - z_i sum w_x quad quad "Acc" = 1/(S_w S_i) (sum w_x i_x + b') $

and conv inputs are still padded with $z_i$.

#v(0.5em)
#block(width: 100%, inset: 10pt, stroke: 1.2pt + red)[
  #c(red)[*Summary:*]
  #grid(columns: (1fr, 1fr), gutter: 10pt,
    [#hl[$S_i$] $ = 255 / ("max"(I_x) - "min"(I_x))$

     #hl[$z_i$] $ = -128 - "round"(S_i "min"(I_x))$],
    [#hl[$i_x$] $ = "round"(S_i I_x) + z_i$

     then fold into $[-128, 127]$],
  )
  Both ways are *uniform* quantization (equal step sizes). Min/max is called
  *asymmetric* (affine min-max) quantization.
]
