#import "@local/evan:1.0.0":*

= Bonus chapter: _Lights Out_ <ch-lights-out>

This chapter is an optional example application and can be safely skipped.

== Rules of _Lights Out_

Here's Wikipedia's description, except I replaced $5$ with $n$:

#quote[
  _Lights Out_ is an electronic game released by Tiger Electronics in 1995.
  The game consists of an $n times n$ grid of lights.
  When the game starts, a random number or a stored pattern of these lights is switched on.
  Pressing any of the lights will toggle it and the adjacent lights.
  The goal of the puzzle is to switch all the lights off.
]

You can see an image of the actual 1995 toy in @fig-lo-vintage.
I think this game also has the distinction of being ported as the
#link("https://duckduckgo.com/?q=first+native+iphone+game")[first native iPhone game in 2007].

#figure(
  image("/media/lights-out-vintage.jpg", width: auto),
  caption: [This thing is older than me.],
) <fig-lo-vintage>

Here's a picture of someone playing for $n=5$, making two moves:

#figure(
  image("/media/lights-out-illustration.svg", width: auto),
  caption: [Illustration of the _Lights Out_ game.
  (Figure in #link("https://commons.wikimedia.org/wiki/File:LightsOutIllustration.svg")[public domain].)],
) <fig-lo-illustration>

#tip[
  Single-page interactive HTML version for $n=5$: #url("https://blah.evanchen.cc/lo").
]

== Examples of _Lights Out_ theorems

In this chapter we'll show that _Lights Out_ is really a linear algebra problem over $FF_2$.
As a result, by casting the problem appropriately in linear algebra language,
we will be able to prove three theorems:

#thm[
  The number of solvable _Lights Out_ puzzles is always a power of $2$, i.e.
  of the form $2^k$ for some nonnegative integer $k$.
] <thm-lo-num-solvable>

#thm[
  If a _Lights Out_ puzzle is solvable,
  the number of ways to solve it (ignoring order of moves or repeated moves) is
  always the same number, namely $2^(n-k^2)$ (where $2^k$ is the number of solvable puzzles).
] <thm-lo-num-solutions>

#thm[
  The _Lights Out_ puzzle where every light is on initially is always solvable.
] <thm-lo-all-on>

We prove @thm-lo-num-solvable in @exer-lo-num-solvable
and @thm-lo-num-solutions in @exer-lo-num-solutions.
Proving @thm-lo-all-on will need to wait until the end of @ch-linmap,
at which point we'll provide exercises to complete it.

These are by no means the only results you can prove about Lights Out.
But they give a starting point and a nice showcase of our general theory.

== Modeling _Lights Out_ using linear algebra

So that we can draw illustrations concretely, we specialize to $n=3$.
Let's number the cells of the grid from $1$ to $9$ as shown in @fig-lo-grid (left).
We then consider the nine possible moves,
encoding each move as a vector in $FF_2^9$.
For example, selecting the cell marked $1$ would toggle the cells $1$, $2$, $4$,
so we define the _move vector_
$ bf(m)_1 := ⟨1,1,0,1,0,0,0,0,0⟩; $
again as in @fig-lo-grid (center and right).

#figure(
  grid(
    columns: 4,
    column-gutter: (3em, 0.8em, 0.8em),
    align: center + horizon,
    image("/figures/lights-out/grid.svg", height: 3.2cm),
    image("/figures/lights-out/press-1.svg", height: 3.2cm),
    image("/figures/lights-out/arrow.svg", height: 3.2cm),
    image("/figures/lights-out/move-1.svg", height: 3.2cm),
  ),
  caption: [The $3 times 3$ grid with cells numbered $1$ to $9$.
    The move $bf(m)_1 := ⟨1,1,0,1,0,0,0,0,0⟩$ toggles cells $1$, $2$, $4$.]
) <fig-lo-grid>

To really make everything fully explicit, here are all $9$ move vectors
and their corresponding illustrations, in @fig-lo-all-moves.
We've written the components of the vectors in three lines in a suggestive way,
to make it easier to compare to the image,
but you should still think of them as vectors in $FF_2^9$.

#figure(
  grid(
    columns: 6,
    align: (center + horizon, left + horizon) * 3,
    column-gutter: (0.3em, 1.2em) * 3,
    row-gutter: 0.6em,
    image("/figures/lights-out/move-1.svg", width: 1.9cm),
    $ bf(m)_1 := ⟨ & 1,1,0, \
              & 1,0,0, \
              & 0,0,0 ⟩ $,
    image("/figures/lights-out/move-2.svg", width: 1.9cm),
    $ bf(m)_2 := ⟨ & 1,1,1, \
              & 0,1,0, \
              & 0,0,0 ⟩ $,
    image("/figures/lights-out/move-3.svg", width: 1.9cm),
    $ bf(m)_3 := ⟨ & 0,1,1, \
              & 0,0,1, \
              & 0,0,0 ⟩ $,
    image("/figures/lights-out/move-4.svg", width: 1.9cm),
    $ bf(m)_4 := ⟨ & 1,0,0, \
              & 1,1,0, \
              & 1,0,0 ⟩ $,
    image("/figures/lights-out/move-5.svg", width: 1.9cm),
    $ bf(m)_5 := ⟨ & 0,1,0, \
              & 1,1,1, \
              & 0,1,0 ⟩ $,
    image("/figures/lights-out/move-6.svg", width: 1.9cm),
    $ bf(m)_6 := ⟨ & 0,0,1, \
              & 0,1,1, \
              & 0,0,1 ⟩ $,
    image("/figures/lights-out/move-7.svg", width: 1.9cm),
    $ bf(m)_7 := ⟨ & 0,0,0, \
              & 1,0,0, \
              & 1,1,0 ⟩ $,
    image("/figures/lights-out/move-8.svg", width: 1.9cm),
    $ bf(m)_8 := ⟨ & 0,0,0, \
              & 0,1,0, \
              & 1,1,1 ⟩ $,
    image("/figures/lights-out/move-9.svg", width: 1.9cm),
    $ bf(m)_9 := ⟨ & 0,0,0, \
              & 0,0,1, \
              & 0,1,1 ⟩ $,
  ),
  caption: [All nine move vectors for $n=3$.],
) <fig-lo-all-moves>

Now the punch line is this:
#idea[
  Solving a Lights Out puzzle is the same as finding $bf(m)_i$ vectors that sum to the given puzzle.
]

To illustrate, let's consider the $3 times 3$ Lights Out puzzle in @fig-lo-puzzle,
which we encode as
$ bf(p) := ⟨ & 1,0,1, \
          & 0,0,0, \
          & 0,0,1 ⟩. $
#figure(
  image("/figures/lights-out/puzzle.svg", width: 3.8cm),
  caption: [A $3 times 3$ puzzle with lights $1$, $3$, $9$ on.],
) <fig-lo-puzzle>
Then pressing light $2$ corresponds to adding the vector $bf(m)_2$:
#block(width: 100%, above: 1.2em, below: 1.2em, align(center, grid(
    columns: 6,
    align: horizon,
    column-gutter: 0.6em,
    $bf(p) + bf(m)_2 =$,
    $⟨ & 1,0,1, \
        & 0,0,0, \
        & 0,0,1 ⟩$,
    $+$,
    $⟨ & 1,1,1, \
        & 0,1,0, \
        & 0,0,0 ⟩$,
    $=$,
    $⟨ & 0,1,0, \
        & 0,1,0, \
        & 0,0,1 ⟩.$,
  )))

#figure(
  grid(
    columns: 3,
    align: center + horizon,
    column-gutter: 0.8em,
    image("/figures/lights-out/sol-1.svg", height: 2.4cm), image("/figures/lights-out/arrow.svg", height: 2.4cm), image("/figures/lights-out/puzzle-m2.svg", height: 2.4cm),
  ),
  caption: [Selecting cell $2$ in the puzzle $bf(p)$ gives $bf(p) + bf(m)_2$.],
) <fig-lo-puzzle-m2>

Now, suppose I tell you that the answer to our $bf(p)$ in @fig-lo-puzzle is
to press the three lights $2$, $3$, $6$ (in any order).
To check this, you would compute
#block(width: 100%, above: 1.2em, below: 1.2em, align(center, grid(
    columns: 9,
    align: horizon,
    column-gutter: 0.6em,
    $bf(m)_2 + bf(m)_3 + bf(m)_6 =$,
    $⟨ & 1,1,1, \
        & 0,1,0, \
        & 0,0,0 ⟩$,
    $+$,
    $⟨ & 0,1,1, \
        & 0,0,1, \
        & 0,0,0 ⟩$,
    $+$,
    $⟨ & 0,0,1, \
        & 0,1,1, \
        & 0,0,1 ⟩$,
    $=$,
    $⟨ & 1,0,1, \
        & 0,0,0, \
        & 0,0,1 ⟩$,
    $= bf(p)$
  )))
which when working modulo $2$ is equivalent to
$ bf(p) + bf(m)_2 + bf(m)_3 + bf(m)_6 = bf(0) $
and that's exactly what we wanted.

#figure(
  grid(
    columns: 7,
    align: center + horizon,
    column-gutter: 0.6em,
    image("/figures/lights-out/sol-1.svg", height: 2.4cm), image("/figures/lights-out/arrow.svg", height: 2.4cm),
    image("/figures/lights-out/sol-2.svg", height: 2.4cm), image("/figures/lights-out/arrow.svg", height: 2.4cm),
    image("/figures/lights-out/sol-3.svg", height: 2.4cm), image("/figures/lights-out/arrow.svg", height: 2.4cm),
    image("/figures/lights-out/sol-4.svg", height: 2.4cm),
  ),
  caption: [Illustration of $bf(p) + bf(m)_2 + bf(m)_3 + bf(m)_6 = bf(0)$.],
) <fig-lo-puzzle-sol>

In summary, solving Lights Out, for any $n$, is exactly equivalent
to writing the given puzzle as a linear combination of the move vectors $bf(m)_i$.

#propn[
  An $n times n$ _Lights Out_ puzzle is solvable if and only if
  its corresponding $FF_2^(n^2)$ vector is in
  $op("Span")(bf(m)_1, ..., bf(m)_(n^2))$.
] <prop-lo-span>

/*
#exer[
  Prove that every possible $2 times 2$ Lights Out puzzle has a unique solution,
  by showing that the $4$ move vectors form a basis.
]
*/

At this point, the first advertised theorem, @thm-lo-num-solvable, is proved:
#exer[
  Combine @prop-lo-span with @prop-2-to-the-dim to conclude @thm-lo-num-solvable.
] <exer-lo-num-solvable>

== Every $3 times 3$ Lights Out puzzle has a unique solution

In this section, we will still only focus on $n = 3$,
but these results do _not_ generalize to all $n$.
Our goal is to prove:

#fact[
  On a $3 times 3$ board, every _Lights Out_ puzzle has a unique solution.
] <fact-lo-3-unique>

The basic strategy of the proof is to show that $bf(m)_i$ are _spanning_ in $FF_2^9$.
Then we can apply @thm-50-off-basis to conclude $bf(m)_i$ are a _basis_,
and then we're done.

#exer[
  Solve the puzzle when only one edge light is on (e.g., light 2).
] <exer-lo-one-light>

#exer[
  Consider any vector with exactly one $1$ (i.e. a standard basis vector for $FF_2^9$).
  Show that it's in the span of the move vectors, by considering three cases:

  - If the $1$ is on an "edge" (2,4,6,8), use @exer-lo-one-light once.
  - If the $1$ is on a "corner" (1,3,7,9), use @exer-lo-one-light twice.
  - If the $1$ is the "center" (5), use @exer-lo-one-light 4 times.

  Conclude that $bf(m)_1$, ..., $bf(m)_9$ are indeed spanning.
]

#exer[
  Finish the proof of @fact-lo-3-unique.
]

== Not every $4 times 4$ grid is solvable

For more practice with the linear algebra ideas, here is $n=4$.

#exer[
  For $n = 4$:

  - Suppose all the lights are on. Find a way to turn them all off.
  - Show that the solution you found is _not_ unique. (One way is to rotate or reflect.)
  - Conclude that not every $4 times 4$ Lights Out puzzle can be solved.
] <exer-lo-4x4>

This is as good a time as any to prove @thm-lo-num-solutions.
While we outline this proof in an ad hoc way,
if you are able to solve this exercise,
you will basically be holding a proof of @propn-inhomog later.
Conversely, if this exercise is too difficult now,
come back after reaching @propn-inhomog and it may seem much easier.

Let's agree to encode choices of moves as vectors $bf(c) = (c_1, ..., c_(n^2)) in FF_2^(n^2)$,
where $c_i = 1$ means "press the $i$th light".
We say $bf(c)$ solves a puzzle $bf(p)$ if the
corresponding sequence of moves turns its lights off.
In particular, $bf(c)$ solves the all-off board if pressing $bf(c)$ does nothing.

#exer[
  Use your work in @exer-lo-4x4 to find an example of a nonzero $bf(c)$
  that solves the all-off $4 times 4$ board.
]

Okay, now for the main heart of the proof.

#exerstar[
  Let $bf(p)$ be some solvable puzzle, and fix one particular solution $bf(s)$.

  - Show that if $bf(c)$ solves $bf(p)$, then $bf(c) + bf(s)$ solves the all-off board.
  - Show that if $bf(c)$ solves the all-off board, then $bf(c) + bf(s)$ solves $bf(p)$.
  - Conclude that the number of ways to solve $bf(p)$
    is the same as the number of ways to solve the all-off board.

] <exer-lo-num-solutions>

From @exer-lo-num-solutions we conclude @thm-lo-num-solutions:
the number of ways to solve every solvable board is the same.
Since there are $2^k$ solvable puzzles,
and $2^(n^2)$ possible choices of moves $bf(c)$, the number is $2^(n-k^2)$.

== How to beat the 1995 video game (chasing lights)

Finally we turn to $n=5$.
Here, it turns out (we won't prove this, it's a boring calculation):
#fact[
  For $n=5$, the subspace of winnable boards is $23$-dimensional.
] <fact-lo-quarter>
That means of the $2^(25)$ possible starting boards, exactly $1/4$ are doable.

This is all fine and well.
But suppose you are telling your friend about the math you studied today,
so you show them _Lights Out_ on your phone
(using either #url("https://blah.evanchen.cc/lo") or someone else's version).
Your friend will probably be much more impressed if you can,
you know, actually play the game (without having to look things up).

So much for all these theoretical results.
Merely knowing the number of winnable configurations does nothing for you now;
the game only gives you grids that are solvable.
Your friend is now eagerly watching you.
What are you going to do?

The first thing you might notice is the following low-hanging fruit:
#exer[
  Devise a simple strategy (i.e. one you could actually carry out in front of your friend)
  that makes the first four rows completely off.
  Do not press any buttons in the top row.
] <exer-lo-push>

Hence, you can pretty quickly reach a situation where the remaining lights are all in the bottom row.
#exer[
  Assuming @fact-lo-quarter,
  show that there are exactly eight possible configurations
  of lights remaining in the bottom row (including the case they are all off).
]
Since there are only eight possibilities here left,
if you just memorize the solutions to all eight, you're good.

However, I think this exercise is more interesting if I
minimize the amount of memorization needed,
and see if you can work out the rest for yourself.
So here. I'm going to tell you *just two pieces of information*,
which I've drawn in @fig-lo-chase.
I've intentionally chosen the data to be easy to remember.
I have a comedically terrible memory, and even I can remember it.

#figure(
  grid(
    columns: 6,
    align: center + horizon,
    column-gutter: (0.6em, 0.6em, 2.4em, 0.6em, 0.6em),
    image("/figures/lights-out/chase-1-press.svg", height: 2.4cm), image("/figures/lights-out/arrow.svg", height: 2.4cm), image("/figures/lights-out/chase-1-end.svg", height: 2.4cm),
    image("/figures/lights-out/chase-2-press.svg", height: 2.4cm), image("/figures/lights-out/arrow.svg", height: 2.4cm), image("/figures/lights-out/chase-2-end.svg", height: 2.4cm),
  ),
  caption: [
    A picture accompanying @fact-lo-key that you need to remember.
    It tells you what happens if you apply @exer-lo-push to two specific starting patterns.
  ],
) <fig-lo-chase>

Here's what this figure means.
#fact[
  1. Suppose you start from an empty board and press the first two switches in the top row.
    Then applying @exer-lo-push yields exactly the two corner lights on in the bottom row.
  2. Suppose you start from an empty board and press the second switch in the top row.
    Then applying @exer-lo-push yields exactly
    the first three lights on in the final row.

  Note that these two items each have a mirror image
  (if one presses either the last two switches, or only the second-to-last switch).
] <fact-lo-key>

#exer[
  Try out @fact-lo-key on a blank board to make sure you understand the statement.
  Then memorize @fig-lo-chase.
]

If you've made it all the way here, you've probably gained enough experience points
with $FF_2$ linear algebra that you can now finish the rest yourself:

#exerstar[
  Having memorized @fig-lo-chase, devise a winning strategy that
  you could actually carry out in front of a friend.
  Try several random $5 times 5$ puzzles to make sure it works.
]

There's also the question of how to solve a puzzle in the smallest number of moves possible.
That's a bit more computationally involved and we don't address that here.
