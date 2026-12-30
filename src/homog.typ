#import "@local/evan:1.0.0":*

= Computing the rank of a given matrix

Having read the Dragon Scroll, the following goal is now in our sights:
#goal[
  Given a map $T : V -> W$ encoded as a matrix $M$, how can we compute its rank?
]
The strategy is this:
#idea[
  Find $ker M$ using Gaussian elimination, then $rank(M) = dim V - dim ker M$.
]

== Using Gaussian elimination to compute $ker T$

We can dive right in:
#ques[
  For the following matrix $M$, compute $rank(M)$ and give a basis for $ker M$:
  $ M = mat(1,2,4,8;1,4,3,4). $
] <ques-calculate-rank>

#soln[
  The point is that this is just a system of equations:
  a vector $⟨x,y,z,w⟩ in RR^4$ is in $ker M$ if and only if
  $ mat(1,2,4,8;1,4,3,4) vec(x,y,z,w) = bf(0) <==>
    cases(delim: #none,
      x + 2 y + 4 z + 8 w = 0,
      x + 4 y + 3 z + 4 w = 0.
    ) $
  which is a homogeneous system of equations.
  In fact, this is @ques-1248-1434-1337 from last chapter, except the right-hand sides are just $0$.
  So we can solve it directly, following the approach in @table-walk-sys:

  #figure(
    table(
      columns: (40%, 30%),
      align: left,
      table.header(
        table.cell(align: center)[Walkthrough],
        table.cell(align: center)[Equations],
      ),
      [Here's the starting problem statement.],
      [
        $ x + 2 y + 4 z + 8 w &= 0 \
          x + 4 y + 3 z + 4 w &= 0 $
      ],
      [To start, I'll subtract the first equation from the second equation
      to clear the $x$ from the second equation.],
      [
        $ x + 2 y + 4 z + 8 w &= 0 \
          2 y - z - 4 w &= 0 $
      ],
      [Then we can subtract off the second equation from the first,
      to clear out the $2 y$ from the first equation.],
      [
        $ x + 5 z + 12 w &= 0 \
          2 y - z - 4 w &= 0 $
      ],
      [Okay, but at this point, we could also just move the $z$ and $w$ over.],
      [
        $ x &= - 5 z - 12 w \
          2 y &= z + 4 w $
      ],
      [And divide the second equation by $2$.],
      [
        $ x &= - 5 z - 12 w  \
          y &= inline(1/2) z + 2 w $
      ]
    ),
    caption: [Solving @ques-calculate-rank,
      basically the same as @ques-1248-1434-1337 without right-hand sides],
    kind: table
  ) <table-walk-sys>

  In this way, we have determined $ker M$ completely.
  If you want to write an explicit basis for $ker M$, you could write
  $ ker M = op("Span"){ vec(-5, 1/2, 1, 0), vec(-12, 2, 0, 1)} $
  but the message is clear: $ker M$ is $2$-dimensional.
  Hence, $rank(M) = 4 - dim ker M = 2$, that is, $M$ has full rank.
]

== Matrix shorthand

@ques-calculate-rank is really a question about a matrix,
and we just introduced the letters $x$, $y$, $z$, $w$ to make it easier to follow.
But we could imagine that there are ways we can compress the amount of writing
if we were doing @ques-calculate-rank;
like, do we really need to write the variable names?
Probably not. We could have just worked with the matrices directly.

To show you how, we give a new version of @table-walk-sys showing matrix shorthand
for this sort of thing.
(When doing matrix shorthand,
we leave off the final step of "moving $z$ and $w$ over to the other side".)

#figure(
  table(
    columns: (30%, 25%, 40%),
    align: left,
    table.header(
      table.cell(align: center)[Equations],
      table.cell(align: center)[Matrix shorthand],
      table.cell(align: center)[Operation text],
    ),
    [
      $ x + 2 y + 4 z + 8 w &= 0 \
        x + 4 y + 3 z + 4 w &= 0 $
    ],
    [$ mat(1,2,4,8;1,4,3,4) $],
    [Starting matrix.],
    [
      $ x + 2 y + 4 z + 8 w &= 0 \
        2 y - z - 4 w &= 0 $
    ],
    [$ mat(1,2,4,8;0,2,-1,-4) $],
    [Subtract first row from second row.],
    [
      $ x + 5 z + 12 w &= 0 \
        2 y - z - 4 w &= 0 $
    ],
    [$ mat(1,0,5,12;0,2,-1,-4) $],
    [Subtract second row from first row.],
    [
      $ x + 5 z + 12 w &= 0\
        y - inline(1/2) z - 2 w &= 0 $
    ],
    [$ mat(bf(1),0,5,12;0,bf(1),-1/2,-2) $],
    [Multiply the second row by $1/2$.]
  ),
  caption: [Introducing matrix shorthand for @ques-calculate-rank.],
  kind: table
) <table-walk-rank-2x4>


Here's another example of matrix shorthand with more equations:

#ques[
  For the following matrix $M$, compute $rank(M)$ and give a basis for $ker M$:
  $ M = mat(0,8,4,9;1,7,2,9;2,6,0,9). $
] <ques-calculate-rank-bigger>

#soln[
  In system form, we got the following equations to solve:
  $ 8 y + 4 z + 9 w &= 0 \
    x + 7 y + 2 z + 9 w &= 0 \
    2 x + 6 y #hide[0 + z] + 9 w &= 0 $
  If we follow the recipe as written,
  we got a minor annoyance where the first equation doesn't have $x$.
  To make things easier to read from top-to-bottom,
  we'll allow ourselves to reorder the equations as well.
  In system form, this isn't even worth mentioning,
  but in the matrix it does need to be listed as "swap two rows",
  which is stupid, but it is what it is.
  Anyway, plow through.

  #figure(
    table(
      columns: (30%, 25%, 40%),
      align: left,
      table.header(
        table.cell(align: center)[Equations],
        table.cell(align: center)[Matrix shorthand],
        table.cell(align: center)[Operation text],
      ),
      [
        $ 8 y + 4 z + 9 w &= 0 \
          x + 7 y + 2 z + 9 w &= 0 \
          2 x + 6 y #hide[0 + z] + 9 w &= 0 $
      ],
      [$ mat(0,8,4,9;1,7,2,9;2,6,0,9) $],
      [Starting matrix.],
      [
        $ x + 7 y + 2 z + 9 w &= 0 \
          8 y + 4 z + 9 w &= 0 \
          2 x + 6 y #hide[0 + z] + 9 w &= 0 $
      ],
      [$ mat(1,7,2,9;0,8,4,9;2,6,0,9) $],
      [Swap the first and second rows (just to get $x$ in the top equation for cosmetic reasons).],
      [
        $ x + 7 y + 2 z + 9 w &= 0 \
          8 y + 4 z + 9 w &= 0 \
          - 8 y - 4 z - 9 w &= 0 $
      ],
      [$ mat(1,7,2,9;0,8,4,9;0,-8,-4,-9) $],
      [Subtract $2$ times the first row from the third row.],
      [
        $ x + 7 y + 2 z + 9 w &= 0 \
          8 y + 4 z + 9 w &= 0 \
          0 &= 0 $
      ],
      [$ mat(1,7,2,9;0,8,4,9;0,0,0,0) $],
      [Add the second row to the third row.],
      [
        $ x + 7 y + 2 z + 9 w &= 0 \
          y + inline(1/2) z + inline(9/8) w &= 0 \
          0 &= 0 $
      ],
      [$ mat(1,7,2,9;0,1,1/2,9/8;0,0,0,0) $],
      [Multiply the second row by $1/8$.],
      [
        $ x - inline(3/2) z + inline(9/8) w &= 0 \
          y + inline(1/2) z + inline(9/8) w &= 0 \
          0 &= 0 $
      ],
      [$ mat(bf(1),0,-3/2,9/8;0,bf(1),1/2,9/8;0,0,0,0) $],
      [Subtract $7$ times the second row from the first row.],
    ),
    caption: [Matrix shorthands for @ques-calculate-rank-bigger.],
    kind: table
  ) <table-walk-rank-3x4>

  Moving $z$ and $w$ to the other side, we get
  $ x &= 3/2 z - 9/8 w \
    y &= -1/2 z - 9/8 w $
  where $z$ and $w$ can be anything.
  Written more intrinsically, we have
  $ ker M = op("Span"){ vec(3/2, -1/2, 1, 0), vec(-9/8, -9/8, 0, 1)}. $
  Anyway, $dim ker M = 2$ and $rank(M) = 4 - 2 = 2$ (not full rank this time).
]

== Exercises
