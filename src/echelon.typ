#import "@local/evan:1.0.0":*

= Reduced row echelon form <ch-echelon>

== The grading dilemma

Imagine you are overworked, underpaid math PhD student
who is trying to teach a class of $n$ undergraduates how to solve homogeneous systems.
Now you are writing your class midterm, and you want to include systems like
$ 8 y + 4 z + 9 w &= 0 \
  x + 7 y + 2 z + 9 w &= 0 \
  2 x + 6 y #hide[0 + z] + 9 w &= 0 $

Here's the dilemma: suppose $n$ is large.
_How are you going to grade this without ruining your weekend_?
Even if you tell the students to adopt the arbitrary convention of removing variables
from left to right, there are still many different ways the students could do operations:

- What if some students write the answer as a span and others write it as a system?
- What if some students use matrix shorthand and others use full systems?
- What if some students reorder the equations in a different way from the official solution?
- What if some students do the steps in a different order?
- What if some students decide to subtract equations in ways that feel natural to them,
  but are different from what the grader anticipated?

And so on.
Wouldn't it be nice if you could somehow enforce a set of conventions
so that all the students have to write the same work?
That would make grading _so much easier_.

Fortunately, you're in luck!
There are two special terms, widely accepted across universities all over the world,
that you can impose to make sure that every student's output looks about the same.
The two keywords are _elementary row operations_ and _reduced row echelon form_.

- Elementary row operations enforce a consistent way for students to write intermediate steps.
- Reduced row echelon form enforce a consistent way for students to show their final answer.

Both of them use matrix shorthand. Let's discuss them each in turn.

== Elementary row operations

Take a close look at @table-walk-rank-2x4 and @table-walk-rank-3x4.
You will notice that we only did three kinds of operations:

1. Multiply a row by a nonzero constant.
2. Add or subtract a multiple of a row to another row.
3. Swap two rows of the matrix. (Once in a blue moon, for cosmetic reasons.)

To enforce conformity of our undergraduates' scratch work, we give these operations a name,
and *declare that these are the only allowed operations*.

#defn[
  The three kinds of operations above are called *elementary row operations*.
]

If you _really_ want to micromanage the students even further,
you could in principle write a deterministic recipe saying which operation is used when,
rather than letting the students pick which operations to use at each moment.
In this textbook, we won't go into this level of rigidity, because of @thm-graders-dream.

== Reduced row echelon form

Let's look back at the matrix
$ mat(bf(1),0,-3/2,9/8;0,bf(1),1/2,9/8;0,0,0,0) $
that we obtained at the end of @table-walk-rank-3x4,
which we treat as synonymous with the final answer
$ x &= 3/2 z - 9/8 w \
  y &= -1/2 z - 9/8 w. $
We'd like to write an exact criteria for what kind of matrices are accepted as "final answers".
If one thinks about it for a moment, the following is good enough:
#defn[
  A matrix is said to be *reduced row echelon form*, or *RREF* for short,
  if the following four criteria hold:

  1. The first nonzero entry in every nonzero row is a $1$; this is named a *pivot*.
  2. Each pivot is strictly to the right of the pivots in the rows above it.
  3. If a column has a pivot in it, then all the other entries in that column are $0$.
  4. All rows having only zero entries are at the bottom.
]
So now you know why I've been writing the $1$'s in bold, those are the pivots.

(According to Merriam-Webster, the English word "echelon" means
"an arrangement of a body of troops with its units each somewhat to the left or right
of the one in the rear like a series of steps".)

== The grader's dream

These two conventions answer the prayers of our poor hypothetical PhD student,
by making two promises:
elementary row operations are always good enough,
and the final answer is independent of the operations used to get there.

#thm[The grader's dream][
  Let $M$ be a matrix. Then

  - There always exists a sequence of elementary row operations that change $M$ into RREF form.
  - The obtained RREF form is unique, and doesn't depend on how the row operations are performed.

  The resulting RREF matrix is sometimes denoted $op("rref")(M)$.
] <thm-graders-dream>

#todo[do i bother proving this idk]

== A worked example

Here's a $3 times 5$ example showing how this all works.

#ques[
  Transform to RREF:
  $ M = mat(1,1,5,1,3;3,3,15,1,21;2,3,13,3,5). $
] <ques-rref-3x5>

#soln[
  There are five variables now, so we'll name them $x$, $y$, $z$, $w$, $t$ in that order.
  The full sequence of row operations is shown in @table-walk-rref-3x5.

  #figure(
    table(
      columns: (38%, 27%, 32%),
      align: left,
      table.header(
        table.cell(align: center)[Equations],
        table.cell(align: center)[Matrix shorthand],
        table.cell(align: center)[Elementary row operation],
      ),
      [
        $ x + y + 5 z + w + 3 t &= 0 \
          3 x + 3 y + 15 z + w + 21 t &= 0 \
          2 x + 3 y + 13 z + 3 w + 5 t &= 0 $
      ],
      [$ mat(1,1,5,1,3;3,3,15,1,21;2,3,13,3,5) $],
      [Starting matrix.],
      [
        $ x + y + 5 z + w + 3 t &= 0 \
          - 2 w + 12 t &= 0 \
          2 x + 3 y + 13 z + 3 w + 5 t &= 0 $
      ],
      [$ mat(1,1,5,1,3;0,0,0,-2,12;2,3,13,3,5) $],
      [Subtract $3$ times the first row from the second row.],
      [
        $ x + y + 5 z + w + 3 t &= 0 \
          - 2 w + 12 t &= 0 \
          y + 3 z + w - t &= 0 $
      ],
      [$ mat(1,1,5,1,3;0,0,0,-2,12;0,1,3,1,-1) $],
      [Subtract $2$ times the first row from the third row.],
      [
        $ x + y + 5 z + w + 3 t &= 0 \
          y + 3 z + w - t &= 0 \
          - 2 w + 12 t &= 0 $
      ],
      [$ mat(1,1,5,1,3;0,1,3,1,-1;0,0,0,-2,12) $],
      [Swap the second and third rows.],
      [
        $ x + 2 z + 4 t &= 0 \
          y + 3 z + w - t &= 0 \
          - 2 w + 12 t &= 0 $
      ],
      [$ mat(1,0,2,0,4;0,1,3,1,-1;0,0,0,-2,12) $],
      [Subtract the second row from the first row.],
      [
        $ x + 2 z + 4 t &= 0 \
          y + 3 z + w - t &= 0 \
          w - 6 t &= 0 $
      ],
      [$ mat(1,0,2,0,4;0,1,3,1,-1;0,0,0,1,-6) $],
      [Multiply the third row by $-1/2$.],
      [
        $ x + 2 z + 4 t &= 0 \
          y + 3 z + 5 t &= 0 \
          w - 6 t &= 0 $
      ],
      [$ mat(bf(1),0,2,0,4;0,bf(1),3,0,5;0,0,0,bf(1),-6) $],
      [Subtract the third row from the second row. Now it's in RREF.],
    ),
    caption: [Row operations for @ques-rref-3x5.],
    kind: table
  ) <table-walk-rref-3x5>
  Hence
  $ op("rref")(M) = mat(bf(1),0,2,0,4;0,bf(1),3,0,5;0,0,0,bf(1),-6). $
  (The pivots here are in the first, second, and fourth column.
  The lack of a pivot in the third column doesn't violate anything.)
]

== What RREF tells you

I've made fun of $op("rref")(M)$ up to now for theatrical effect,
but it is true that RREF lets us read off a lot of information about the matrix $M$.
For example, you might have already realized:

#propn[
  The rank of a matrix $M$ equals the number of pivots in $op("rref")(M)$.
] <propn-rank-equals-num-pivots>
#proof[
  Because $dim ker T$ is the number of columns with no pivot.
]

#digression[
  Some people like RREF so much that they go as far as to use @propn-rank-equals-num-pivots
  as the _definition_ of the rank of a matrix.
  In the words of John Coleman:
  #quote[That definition should be taken outside and shot.]
]

As an example, let's look back at what @ques-rref-3x5 does for us, where we computed:
$ M = mat(1,1,5,1,3;3,3,15,1,21;2,3,13,3,5)
  ==> op("rref")(M) = mat(bf(1),0,2,0,4;0,bf(1),3,0,5;0,0,0,bf(1),-6). $

Because $op("rref")(M)$ has three pivots, we get $rank(M) = 3$, and $dim ker M = 2$.
And we can read off the kernel of our original matrix: $ker M$ is described as
$ x &= -2 z - 4 t \
  y &= -3 z - 5 t \
  w &= 6 t $
where $z$ and $t$ can be anything.
In other words, $op("rref")(M)$ lets us read off an explicit basis for the kernel:
$ ker M = op("Span"){ vec(-2, -3, 1, 0, 0), vec(-4, -5, 0, 6, 1)}. $

== Exercises

#exer[
  Fix positive integers $m$ and $n$.
  Over all possible $m times n$ matrices $M$,
  what's the maximum possible number of elementary row operations
  that could be necessary to convert $M$ into RREF?
]
