#import "@local/evan:1.0.0":*

= The easiest chapter <ch-systems>

The most important thing to know about solving systems of equations is that
_you probably already know how to do this_.

#figure(
  image("/media/kung-fu-panda-gaussian.jpg", width: 60%),
  caption: [
    The #link("https://kungfupanda.fandom.com/wiki/Dragon_Scroll")[Dragon Scroll]
    in _Kung Fu Panda_.
    In the movie, the scroll supposedly holds the secret to limitless power,
    but is actually blank (albeit shiny enough the reader sees their own reflection).
],
) <fig-kung-fu-panda-gaussian>


For this chapter, we are intentionally _not_ going to use any of the notation
we have seen in Phases I and II --- so no vector spaces or linear maps yet.
Just good old-fashioned systems of linear equations.
So in principle, this entire chapter could be taught in a high school algebra class.
Please enjoy this chapter as a nice break from all the linear algebra you've been learning.

== What does "simplest form" mean?

The main difference between how linear systems will be treated in this chapter
versus how you might have handled them in school is that
we will be a bit more general about what a "final answer" might look like.
In high school algebra, when you were given a system of equations like
$x + 2y = 3$ and $4x + 5y = 6$, you probably only had three "kinds" of possible answers:

1. A single solution, like $(x,y) = (-1,2)$.
2. On occasion, just "no solutions".
3. And on occasion, "infinitely many solutions".

The first two cases make sense.
But now that you're doing college math,
we'd like to zoom in more on the "infinitely many solutions" case and be able
to say something more precise than just "there's too many to count I give up!!!".

The question is, what kind of final answer are we looking for?
In order for your teacher to ask you "solve this system of equations",
you need to first have a mutual agreement on what constitutes a final answer.

== An example of a system with lots of solutions

To make things more concrete, let's consider the following example:
#ques[
  Describe all solutions to
  $ x + 2 y + 4 z + 8 w &= 13 \
    x + 4 y + 3 z + 4 w &= 37. $
] <ques-1248-1434-1337>

#soln[
  You can probably already tell there are going to be _lots_ of solutions.
  We're going to keep hacking away at this until we reach a state for which
  we can pretty confidently say, "yeah, there's no point going further".
  The guiding principle is this:

  #idea[
    Pick a variable, then eliminate all but one appearance of that variable.
    Repeat until satisfied.
  ]

  @table-walk-elim shows how we do this with an approach where we get rid of all $x$
  and then all $y$.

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
        $ x + 2 y + 4 z + 8 w &= 13 \
          x + 4 y + 3 z + 4 w &= 37 $
      ],
      [To start, I'll subtract the first equation from the second equation
      to clear the $x$ from the second equation.],
      [
        $ x + 2 y + 4 z + 8 w &= 13 \
          2 y - z - 4 w &= 24 $
      ],
      [Then we can subtract off the second equation from the first,
      to clear out the $2 y$ from the first equation.],
      [
        $ x + 5 z + 12 w &= -11 \
          2 y - z - 4 w &= 24 $
      ],
      [Okay, but at this point, we could also just move the $z$ and $w$ over.],
      [
        $ x &= - 5 z - 12 w - 11 \
          2 y &= z + 4 w + 24 $
      ],
      [And divide the second equation by $2$.],
      [
        $ x &= - 5 z - 12 w - 11 \
          y &= inline(1/2) z + 2 w + 12 $
      ]
    ),
    caption: [Solving @ques-1248-1434-1337 by eliminating $x$ then $y$.],
    kind: table
  ) <table-walk-elim>

  At this point, I think we can comfortably say
  that the result we got is a pretty good stopping point:
  #conclusion[
    The solutions to @ques-1248-1434-1337 are given exactly by
    $ x &= - 5 z - 12 w - 11 \
      y &= inline(1/2) z + 2 w + 12 $
    for any choice of two real numbers $w$ and $z$.
  ]
  There are two parameters, $z$ and $w$, that can do whatever they want.
  And then for each choice of ordered pair $(z,w)$,
  we have an explicit formula that tells you the unique $(x,y)$ that goes with them.
  It's hard to say we could be more "simplified" than that.
  If you prefer vector notation, we could also say that the set of solutions
  to @ques-1248-1434-1337 given by exactly
  $ vec(x,y,z,w) = vec(-5z-12w-11, 1/2 z+2w+12, z, w) $
  for any choice of $z$ and $w$.
]

Now, of course, this is not the _only_ way to get something that is arguably simplest form.
For example, our strategy was to eliminate $x$ and $y$
but we could equally well have chosen to get rid of $w$ and $z$ instead.
#exer[
  Redo @ques-1248-1434-1337 but where one eliminates $w$ then $z$ to get
  $ vec(x,y,z,w) = vec(x, y, (-x-6y+61)/2, (x+10y-109)/8). $
] <exer-linsys-reorder>
However, in the absence of more context,
there's no reason one of these is better than the other.
If nobody cares, the arbitrary convention is that we prefer to
eliminate variables from left to right, so that we prefer
$ x &= - 5 z - 12 w - 11 \
  y &= 1/2 z + 2 w + 12 $
to the alternative given in @exer-linsys-reorder.

In any case, we can summarize the overall goal as:
#goal[
  When we have a system of equations, we want to either

  - prove there are no solutions, or
  - reach a state where there are some "free" variables
    and every remaining variable is written in terms of only those free variables, like above.
    (The case of $0$ free variables corresponds to the system having a unique solution.)
]

If we generalize the idea used in @ques-1248-1434-1337,
we get a procedure called *Gaussian elimination*,
where we just go from left to right and eliminate all the variables one by one.
In the next section @sec-dragon-scroll,
we explain everything else you need to know to do Gaussian elimination by yourself.

== How to do Gaussian elimination <sec-dragon-scroll>

// This chapter intentionally left blank, as you might guess from the section name ;)

== Exercises

In these exercises,
please continue to follow the convention of eliminating $x$ first, then $y$, ...

#exer[
  Solve the system of equations
  $ 6 x + 7 y + 7 z &= 6 \
    7 x + 6 y + 7 z &= 7 \
    7 x + 7 y + 6 z &= 67. $
] <exer-sys-1a>

#exer[
  Solve the system of equations
  $ 6 x + 7 y + 7 z &= 6 w \
    7 x + 6 y + 7 z &= 7 w \
    7 x + 7 y + 6 z &= 67 w. $
] <exer-sys-1b>

#exer[
  Solve the system of equations
  $ x + 2 y + 3 z &= 42 \
    4 x + 5 y + 6 z &= 69 \
    7 x + 8 y + 9 z &= 96. $
] <exer-sys-2a>

#exer[
  Solve the system of equations
  $ x + 2 y + 3 z - 42 w &= 0 \
    4 x + 5 y + 6 z - 69 w &= 0 \
    7 x + 8 y + 9 z - 96 w &= 0. $
] <exer-sys-2b>
