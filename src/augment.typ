#import "@local/evan:1.0.0":*

= Augmented matrices

Let's recap what we saw in the last two chapters:

- In @ch-systems, we saw that solving linear systems of equations
  is really easy, and can be done in lots of ways.
  All we did was explain what we consider to be an acceptable final answer,
  and handed the reader a Dragon Scroll in @sec-dragon-scroll.

- In @ch-echelon, we saw how RREF can
  standardize the process of solving $M bf(v) = bf(0)$ for $bf(v)$ given a matrix $M$.
  (It also takes much less writing, because it suppresses all the variable names,
  so it can be thought of standardized shorthand.)

But in fact, RREF can be used to standardize solving systems
where the right-hand side is given as well.
This chapter will talk a bit about that.

== Before we touch matrices, what are we hoping for, on paper?

Before we get into those weeds,
it's useful to first step back and ask what we're expecting to see.
From @sec-invert, we already know that in our most well-behaved case,
when $M$ is a invertible square matrix,
the systems of equation $M bf(v) = bf(b)$ has a unique solution for every $bf(b)$
(namely $bf(v) = M^(-1) bf(b)$).

But what about the case where $det(M) = 0$, or worse, $M$ isn't square?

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
  Consider a system of equations of the form $M bf(v) = bf(b)$.
  Then exactly one of these two cases occurs:

  - There are no solutions; or
  - If $bf(v)_0$ is any _particular_ solution,
    then the set of _all_ solutions is given exactly by the set
    $ { bf(v)_0 + bf(w) | bf(w) in ker M } $
    which is sometimes written as just $bf(v)_0 + ker M$.
]

So, _if_ there are any solutions at all,
then the space of such solutions is almost like $ker M$, but shifted by some offset.

#todo[proof]

== Augmented matrices

Now, what about using RREF to standardize $M bf(v) = bf(b)$?

If you did the exercises in @ch-systems, you might have realized a point
I was trying to make with the pairs of exercises
@exer-sys-1a/@exer-sys-1b and @exer-sys-2a/@exer-sys-2b.
In principle, if you have constants on the right hand side of your system,
all you actually have to do is add one extra dummy variable.
That is, if I have a recipe to solve the system of equations
$ x + 2 y + 4 z + 8 w + 13 t = 0 \
  x + 4 y + 3 z + 4 w + 37 t = 0 $
then I can certainly solve the special case $t = -1$.

In real life, the minus signs you have to think about are a little annoying,
so people have a special notation called an *augmented matrix*
that basically puts glitter on the last column and says "look, I'm special".
Then you convert the augmented matrix to RREF by using your cookbook or intern or whatever
and then read off the result in a similar way.

Let's see this with two examples.

TODO: table for $x + 2y + 4z + 8w = 13$ and $x + 4y + 3z + 4w = 37$

TODO: table for $x + y + 5z + w = 3$, etc.

== If you ever need to manually invert a matrix
