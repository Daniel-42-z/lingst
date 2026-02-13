#import "lingst.typ": *
#import "@preview/whalogen:0.3.0": *

#lingo-puzzle(
  (
    stack-puzzle((0, 0), (
      (height: Ht.mid, base: blue, question: "rome"),
      (height: Ht.low, base: magenta, question: "instrument")
    ), (9,)),
  )
)

\
#lingo-puzzle(
  unit-length: 2.5cm,
  (
    pipe-puzzle((0, -4), (
      (height: Ht.high, base: magenta),
      (height: Ht.low, base: red, valid: false),
      (height: Ht.mid, base: red),
      (height: Ht.low, base: checkboard-base(brown, black))
    ), "icely", (5, 9)),
  )
)
