#import "@local/evan:1.0.0":*

= Tying systems back to linear maps

Let's now step back a bit and talk about systems of linear equations,
tied back to our language of linear maps.

== Homogeneous systems vs inhomogeneous systems

Classically, linear systems of equations like the ones in the previous chapter
come in two different flavors:

- In a *homogeneous* system, we require all the right-hand side constants to be zero.
- In an *inhomogeneous* system, the right-hand side constants can be anything.

#example[
  #table(
    columns: 2,
    align: center,
    stroke: none,
    table.header(
      [Homogeneous system (all $0$'s):],
      [Inhomogeneous system (any numbers):]
    ),
    [
      $ x + 2 y + 4 z + 8 w = 0 \
        x + 4 y + 3 z + 4 w = 0 $
    ],
    [
      $ x + 2 y + 4 z + 8 w = 13 \
        x + 4 y + 3 z + 4 w = 37 $
    ]
  )
]
If this is your first foray into linear algebra,
you might wonder why anyone cares about this distinction.
There are a few remarks I can make to address this:

/ You can translate from one to the other easily.:
  If you did the exercises in @ch-easiest, you might have realized a point
  I was trying to make with the pairs of exercises
  @exer-sys-1a/@exer-sys-1b and @exer-sys-2a/@exer-sys-2b.
  In principle, if you have constants on the right hand side of your system,
  all you actually have to do is add one extra dummy variable.
  That is, if I have a recipe to solve the system of equations
  $ x + 2 y + 4 z + 8 w + 13 t = 0 \
    x + 4 y + 3 z + 4 w + 37 t = 0 $
  then I can certainly solve the special case $t = -1$.

/ Homogeneous systems are a bit nicer theoretically, though.:
  Their solution set is exactly the kernel of the matrix of coefficients.
  In particular, it's always nonempty, and a vector subspace.

/ Homogeneous systems come up more often than you might expect.:
  For example, the systems you encountered last chapter
  (when trying to determine $rank M$) are all homogeneous ones.
  We actually won't really see inhomogeneous systems at all in Phases IV or V.

== What to expect from an inhomogeneous system

From @sec-invert, we already know that in our most well-behaved case,
when $M$ is a invertible square matrix,
the systems of equation $M bf(v) = bf(b)$ has a unique solution for every $bf(b)$
(namely $bf(v) = M^(-1) bf(b)$).

But what about the case where $det M = 0$, or worse, $M$ isn't square?

To make things concrete, let's go back to our old example
$ x + 2 y + 4 z + 8 w &= 13 \
  x + 4 y + 3 z + 4 w &= 37 $
and let $M = mat(1,2,4,8;1,4,3,4)$.
We already solved this before and got
$ cases(delim: #none,
    x = - 5 z - 12 w - 11,
    y = 1/2 z + 2 w + 12
  )
  <==> vec(x,y,z,w) = vec(-5z-12w-11, 1/2 z+2w+12, z, w). $
I want to break down the second thing a bit more, and write it like this:
$ vec(x,y,z,w) = vec(-11,12,0,0) + underbrace(vec(-5,1/2,1,0) z + vec(-12,2,0,1) w, "in" ker M). $
The thing I want to point out is that the blurb on the far right
is actually just a random element in $ker M$.
Indeed, if you compare @table-walk-elim and @table-walk-sys side by side
(where we solved @ques-1248-1434-1337 and @ques-calculate-rank)
you'll see this is obvious.
We merge the tables in @table-walk-side-by-side.

#figure(
  table(
    columns: (30%, 30%, 30%),
    align: left,
    table.header(
      table.cell(align: center)[Walkthrough],
      table.cell(align: center)[Solving $M bf(v) = vec(13, 37)$],
      table.cell(align: center)[Solving $M bf(v) = bf(0)$],
    ),
    [Here's the starting problem statement.],
    [
      $ x + 2 y + 4 z + 8 w &= 13 \
        x + 4 y + 3 z + 4 w &= 37 $
    ],
    [
      $ x + 2 y + 4 z + 8 w &= 0 \
        x + 4 y + 3 z + 4 w &= 0 $
    ],
    [Subtract the first equation from the second equation.],
    [
      $ x + 2 y + 4 z + 8 w &= 13 \
        2 y - z - 4 w &= 24 $
    ],
    [
      $ x + 2 y + 4 z + 8 w &= 0 \
        2 y - z - 4 w &= 0 $
    ],
    [Subtract the second equation from the first equation.],
    [
      $ x + 5 z + 12 w &= -11 \
        2 y - z - 4 w &= 24 $
    ],
    [
      $ x + 5 z + 12 w &= 0 \
        2 y - z - 4 w &= 0 $
    ],
    [Move the $z$ and $w$ over.],
    [
      $ x &= - 5 z - 12 w - 11 \
        2 y &= z + 4 w + 24 $
    ],
    [
      $ x &= - 5 z - 12 w \
        2 y &= z + 4 w $
    ],
    [Divide the second equation by $2$.],
    [
      $ x &= - 5 z - 12 w - 11 \
        y &= inline(1/2) z + 2 w + 12 $
    ],
    [
      $ x &= - 5 z - 12 w \
        y &= inline(1/2) z + 2 w $
    ],
  ),
  caption: [Solving @ques-1248-1434-1337 and @ques-calculate-rank side by side.],
  kind: table
) <table-walk-side-by-side>

Abstracting away the specific numbers, here's the general principle:

#propn[
  Suppose $T : V -> W$ is a linear map, and $bf(b) in W$ is given.
  Consider trying to find $bf(v)$ such that $T(bf(v)) = bf(b)$.
  Then exactly one of these two cases occurs:

  - There are no solutions; or
  - If $bf(v)_0$ is any _particular_ solution,
    then the set of _all_ solutions is given exactly by the set
    $ { bf(v)_0 + bf(w) | bf(w) in ker T }. $

  In other words, _if_ there are any solutions at all,
  then the space of such solutions is almost like $ker M$, but *shifted by some offset*.
] <propn-inhomog>

Written in this nicer abstract format, the proof is similarly compact.

#proof[
  Suppose there is at least one solution, say $bf(v)_0$ with $T(bf(v)_0) = bf(b)$.
  Then
  $ T bf(v) = bf(b) & <==> T bf(v) = T bf(v)_0 \
    & <==> T(bf(v) - bf(v)_0) = bf(0) \
    & <==> bf(v) - bf(v)_0 in ker T. #qedhere $
]

== Augmented matrices

Last chapter we saw RREF helped us standardize solving homogeneous systems.
Can we do something like this for inhomogeneous systems too?

Well, in principle, we could use the "dummy variable" trick to convert
our inhomogeneous system to a homogeneous one, and then that would be good enough.
That would definitely work.

However, to avoid the extra variable,
people have a special notation called an *augmented matrix*
that basically puts glitter on the last column and says "look, I'm special", like this:
$ mat(augment: #4, 1,2,4,8,13;1,4,3,4,37) $
Then you can ignore the glitter and convert this to RREF as in the last chapter,
and read off the result in the same way.

Here's how an augmented matrix compression of @ques-1248-1434-1337 would look like.

#figure(
  table(
    columns: (32%, 28%, 35%),
    align: left,
    table.header(
      table.cell(align: center)[Equations],
      table.cell(align: center)[Augmented matrix],
      table.cell(align: center)[Elementary row operation],
    ),
    [
      $ x + 2 y + 4 z + 8 w &= 13 \
        x + 4 y + 3 z + 4 w &= 37 $
    ],
    [$ mat(augment: #4, 1,2,4,8,13;1,4,3,4,37) $],
    [Starting augmented matrix.],
    [
      $ x + 2 y + 4 z + 8 w &= 13 \
        2 y - z - 4 w &= 24 $
    ],
    [$ mat(augment: #4, 1,2,4,8,13;0,2,-1,-4,24) $],
    [Subtract the first row from the second row.],
    [
      $ x + 5 z + 12 w &= -11 \
        2 y - z - 4 w &= 24 $
    ],
    [$ mat(augment: #4, 1,0,5,12,-11;0,2,-1,-4,24) $],
    [Subtract the second row from the first row.],
    [
      $ x + 5 z + 12 w &= -11 \
        y - inline(1/2) z - 2 w &= 12 $
    ],
    [$ mat(augment: #4, bf(1),0,5,12,-11;0,bf(1),-1/2,-2,12) $],
    [Multiply the second row by $1/2$. Now it's in RREF.],
  ),
  caption: [Standardizing @ques-1248-1434-1337 with an augmented matrix.],
  kind: table
) <table-walk-augment-2x4>

From @table-walk-augment-2x4 we can read off the same conclusion
that we had before.

Similarly, let's consider a bigger system of equations:
#ques[
  Solve the system of equations
  $ x + y + 5 z + w &= 3 \
    3 x + 3 y + 15 z + w &= 21 \
    2 x + 3 y + 13 z + 3 w &= 5 $
]

#soln[
  This has been cherry-picked to match the numbers in
  @ques-rref-3x5 (@table-walk-rref-3x5) from before.
  Indeed, you can do the RREF in exactly the same way, and end up with
  $ x &= 4 - 2z \
    y &= 5 - 3z \
    w &= -6 $
  for an arbitrary choice of real number $z$.
  See @table-walk-augment-3x4 if you need this spelled out.
]

#figure(
  table(
    columns: (33%, 29%, 33%),
    align: left,
    table.header(
      table.cell(align: center)[Equations],
      table.cell(align: center)[Augmented matrix],
      table.cell(align: center)[Elementary row operation],
    ),
    [
      $ x + y + 5 z + w &= 3 \
        3 x + 3 y + 15 z + w &= 21 \
        2 x + 3 y + 13 z + 3 w &= 5 $
    ],
    [$ mat(augment: #4, 1,1,5,1,3;3,3,15,1,21;2,3,13,3,5) $],
    [Starting augmented matrix.],
    [
      $ x + y + 5 z + w &= 3 \
        - 2 w &= 12 \
        2 x + 3 y + 13 z + 3 w &= 5 $
    ],
    [$ mat(augment: #4, 1,1,5,1,3;0,0,0,-2,12;2,3,13,3,5) $],
    [Subtract $3$ times the first row from the second row.],
    [
      $ x + y + 5 z + w &= 3 \
        - 2 w &= 12 \
        y + 3 z + w &= -1 $
    ],
    [$ mat(augment: #4, 1,1,5,1,3;0,0,0,-2,12;0,1,3,1,-1) $],
    [Subtract $2$ times the first row from the third row.],
    [
      $ x + y + 5 z + w &= 3 \
        y + 3 z + w &= -1 \
        - 2 w &= 12 $
    ],
    [$ mat(augment: #4, 1,1,5,1,3;0,1,3,1,-1;0,0,0,-2,12) $],
    [Swap the second and third rows.],
    [
      $ x + 2 z &= 4 \
        y + 3 z + w &= -1 \
        - 2 w &= 12 $
    ],
    [$ mat(augment: #4, 1,0,2,0,4;0,1,3,1,-1;0,0,0,-2,12) $],
    [Subtract the second row from the first row.],
    [
      $ x + 2 z &= 4 \
        y + 3 z + w &= -1 \
        w &= -6 $
    ],
    [$ mat(augment: #4, 1,0,2,0,4;0,1,3,1,-1;0,0,0,1,-6) $],
    [Multiply the third row by $-1/2$.],
    [
      $ x + 2 z &= 4 \
        y + 3 z &= 5 \
        w &= -6 $
    ],
    [$ mat(augment: #4, bf(1),0,2,0,4;0,bf(1),3,0,5;0,0,0,bf(1),-6) $],
    [Subtract the third row from the second row. Now it's in RREF.],
  ),
  caption: [Standardizing @ques-rref-3x5 with an augmented matrix.],
  kind: table
) <table-walk-augment-3x4>


== If you ever need to manually invert a matrix

#todo[write this]

== Exercises

#exer[
  Suppose $A$ is the augmented matrix corresponding to a system of equations.
  Show that the system has at least one solution
  if and only if $op("rref")(A)$ does not have a pivot in the last column.
]
