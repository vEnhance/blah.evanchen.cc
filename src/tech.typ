#import "@local/evan:1.0.0":*

= Technicalities on vector spaces

There are two parts of the preceding chapter that I technically should elaborate on.

- One is how to define addition and scaling correctly,
  which I deferred in @sec-example-vspace.
  This is done in @sec-full-def-vspace.
- The other is about linear combinations of infinite sets (@sec-inf-lincomb).
  As a benefit, this unlocks infinite-dimensional vector spaces (@sec-inf-dim).

This is one of those "if you don't get it, skip it and come back later" chapters.

== The official definition of vector space <sec-full-def-vspace>

One of the important philosophies I tried to drive home in the preceding chapter
is that anything is a vector space as long as it satisfies the axioms
we listed in @sec-example-vspace.
But I told you that was a white lie, because I never explained how to add or scale.
It just happened that for all the examples we've encountered,
the addition or scaling was something you were already familiar with.
That will remain true for the rest of these notes,
but I may as well tell you the full truth if you want to know it.

Remember what I told you about wishlists in @sec-wishlist?
The punch line is that if you look at how a vector space is defined in an
abstract algebra textbook, they go one step further than us:
they _also_ use a wishlist-based definition of addition and scaling.
Here's the full definition:

#defn[Vector space axioms, actual official definition][
  A *vector space* is a set $V$ equipped with an addition operation (denoted $+$)
  and a scaling by real numbers (denoted $dot$).

  Addition must accept two vectors in $V$ and output a vector in $V$.
  The addition is required to satisfy the following axioms:

  #set enum(numbering: "(i)")
  + $bf(v) + bf(w) = bf(w) + bf(v)$.
  + $(bf(u) + bf(v)) + bf(w) = bf(u) + (bf(v) + bf(w))$.
  + There is a zero vector $bf(0) in V$
    satisfying $bf(v) + bf(0) = bf(v)$ for every $bf(v)$.
  + Every $bf(v)$ has an additive inverse $- bf(v)$ with $bf(v) + (-bf(v)) = bf(0)$.

  Scaling must accept a real number plus a vector in $V$ and output a vector in $V$.
  The multiplication is required to satisfy the following axioms:

  #set enum(numbering: "(i)", start: 5)
  + $r_1 dot (r_2 dot bf(v)) = (r_1 r_2) dot bf(v)$.
  + $(r_1 + r_2) dot bf(v) = r_1 dot bf(v) + r_2 dot bf(v)$
    and $r dot (bf(v)_1 + bf(v)_2) = r dot bf(v)_1 + r dot bf(v)_2$.
  + $1 dot bf(v) = bf(v)$.
] <def-vector-space-official>

What this means is that if someone is telling you about a _specific_ vector space $V$,
and you want a full description, it's technically their job to tell you how to add and scale.

This level of abstraction will be overkill for us.
In this book, we won't have a need for any non-obvious addition operations:
we will only use the "obvious" ones.

=== Example: $RR^n$

This means that officially, when we move need to define the specific vector space $RR^n$,
the addition and scaling operations are _defined_ as the obvious ones:
$ vec(x_1, dots.v, x_n) + vec(y_1, dots.v, y_n) :=
  vec(x_1 + y_1, dots.v, x_n + y_n)
  #h(2em) "and" #h(2em)
  c dot vec(x_1, dots.v, x_n) := vec(c x_1, dots.v, c x_n). $

Strictly speaking, to then officially certify $RR^n$ is a vector space,
I would have to manually verify the seven axioms (i)--(vii) above are true.
This is almost tautological; they follow from the corresponding axioms about real numbers.
For example, because addition of real numbers is commutative,
it follows directly (by looking at each component)
that adding two vectors in $RR^n$ is commutative too. And so on.

My sense is asking a student to verify these seven axioms for every vector space they encounter
would be more distracting than helpful for less experienced undergraduates.
(Indeed, the proofs are not too hard, but rather _too easy_:
the statements are so obvious it becomes confusing what there is to prove.)
That's why this book restricts attention to "obvious" addition and scaling operations,
where the truth of the axioms is taken for granted.

=== An example of a weird vector space

If your curiosity can't be controlled,
and you really want to see at least one example of a weird vector space
where verifying @def-vector-space-official takes some thought, here is one:
#exerstar[Aitchison simplex][
  Fix an integer $n >= 2$.
  Let's say a _probability distribution_ is a list of $n$ positive real numbers
  $[p_1, ..., p_n]$ of positive real numbers with sum $1$.
  We can define "addition" and "scaling" for probability distributions as follows:
  $ [p_1, ..., p_n] plus.o [q_1, ..., q_n] &:= [
      (p_1 q_1) / (p_1 q_1 + ... + p_n q_n),
      (p_2 q_2) / (p_1 q_1 + ... + p_n q_n),
      ...
      (p_n q_n) / (p_1 q_1 + ... + p_n q_n)
    ] \
    r dot.o [p_1, ..., p_n] &:= [
      p_1^r / (p_1^r + ... + p_n^r),
      p_2^r / (p_1^r + ... + p_n^r),
      ...,
      p_n^r / (p_1^r + ... + p_n^r)
    ]. $
  We contend these operations turn the set of probability distributions into a vector space,
  which is called the _Aitchison simplex_.
  (Wikipedia: #link("https://w.wiki/3bN4U").)

  #set enum(numbering: "(a)")
  + Verify that these operations satisfy all the requirements in @def-vector-space-official
    (this involves identifying which probability distribution is the "zero vector").
  + Compute the dimension in terms of $n$.
] <exer-bayesian>



== $star.filled$ Linear combinations of infinite sets <sec-inf-lincomb>

Let's go back briefly to the definition of a linear combination.
There is an annoying technical point for infinite sets $S$ that we mention here,
though it won't come up that often.

In general, we don't ever allow sums with infinitely many terms in these notes.
(As mathematicians, we're generally scared of infinity,
because it makes definitions harder to think about.)
So if we have an infinite set $S$ of vectors,
we instead say that a linear combination of $S$ is a sum built out of _finitely_ many vectors in $S$.
Here's the official definition:

#defn[Linear combination][
  Let $S$ be a set of vectors (either finite or infinite) in a vector space $V$.
  A linear combination of $S$ is a sum of the form
  $ r_1 bf(v)_1 + dots.c + r_k bf(v)_k $
  where $k$ is a finite nonnegative integer,
  $r_1, ..., r_k in RR$, and $bf(v)_1, ..., bf(v)_k$ are distinct elements of $S$.
]
The difference here is that we are only sampling $k$ of the vectors from $S$.

- When $S = {bf(v)_1, ..., bf(v)_n}$ was finite,
  this distinction was irrelevant because you could always just pick $k = n$.
  (If you have a vector you don't want to use, just set the coefficient to $0$.)
  So this definition is not any different from the one we saw in @sec-basis.

- However, if $S$ is infinite, the distinction now actually matters.
  The sum can never sample all the vectors in $S$;
  you are using just a finite subset at any moment.

Anyway, the good news is most of the time we are going to only work with finite sets $S$
when we talk about things like linear combinations or choosing a basis.
Thus this distinction can usually be ignored.

== $star.filled$ Infinite-dimensional vector spaces <sec-inf-dim>

With the upgraded definition of "linear combination",
the definition of basis can be extended to infinite sets.
You can either use "every vector is a linear combination in exactly one way"
or "linearly independent and spanning".
In that case, the following result holds.

#lem[
  Every vector space has a basis, possibly infinite.
]

Then a vector space is said to be finite-dimensional if that basis is a finite set.

However, with infinite-dimensional vector spaces,
many of the previous theorems we stated no longer apply.
Roughly speaking, if the theorem has "$n$" in its statement, it is not legal to just set $n = oo$ and pray.
For example, it's not even clear how one would interpret @thm-50-off-basis.
(In an infinite-dimensional vector space,
an infinite set can be linearly independent or spanning without being a basis.)
So the finiteness of the dimension is actually doing something substantial,
because it gives us results like @thm-50-off-basis that don't work otherwise.

Because of this, if you are being super diligent,
often the first thing you will want to do when you meet a vector space
is make sure it's finite-dimensional so you can stop worrying about this.
One typical way to do this is:

#lem[
  If a vector space $V$ has a spanning set which is finite,
  then $V$ is finite-dimensional.
]
#proof[
  Immediate from @exer-span-subset.
]

So when you run into a new vector space, you quickly check you can cover it _somehow_;
doesn't matter how many vectors you need as long as it's finite.
(Another way to do this is with @lem-subspace-smaller later.)
Then you can forgot about all this scary infinite-dimensional stuff.

== $star.filled$ Philosophy question: How many vector spaces are there?

Here's a philosophy question: how many different vector spaces are there?
For simplicity, let's just think about the finite-dimensional vector spaces.

The answer to this depends on what you mean by "different".
Roughly, there are two possible schools of thought:

/ Answer 1: Because @def-vector-space-official is so broad that,
  even for a fixed dimension, there are tons of different vector spaces you could imagine.
/ Answer 2: For every $n$, there's only a single vector space of dimension $n$.

Who is right?

It's clear that dimension is a valid discriminator:
no one would dispute $RR^3$ and $RR^5$ are different.
The murky part is when the vector spaces have the same dimension, like $RR^3$ and $PP^2$.
After all, $RR^3$ is just ordered tuples $(a,b,c)$
and $PP^2$ is just polynomials $a x^2 + b x + c$.
If all we've done is change the names of the elements,
without changing the way addition or scaling work, is that really "different"?
A rose by any other name would smell as sweet.

#figure(
  image("/media/samepic.jpg", width: 40%),
  caption: [I think I missed a chance to use philosoraptor here.],
) <fig-samepic>

Even more bluntly, suppose $V$ is a vector space of given dimension $n$,
and you are doing some boring homework problem about $V$.
Suppose further the homework problem doesn't really care what kind of objects are in $V$.
In that case, often you just choose a basis $bf(v)_1$, ..., $bf(v)_n$,
and then only work with the basis after that.
It's almost like the dimension theorem lets you pretend that every vector space is $RR^n$
as long as you agree to use the symbol $bf(v)_i$ rather than the symbol $bf(e)_i$.
More generally, the following assertion is true:

#idea[
  If $V$ and $W$ are vector spaces with $dim V = dim W$
  then it's possible to rename the elements of $V$ to match with $W$.
]

#digression[
  The official mathematical term for "$Y$ is just $X$ with its elements renamed"
  is "isomorphic", denoted $X tilde.equiv Y$.
  The process of renaming is called an "isomorphism",
  a term you will meet in @def-inj-surj-bij.
  This term is used in many, many branches of mathematics for different kinds of objects
  besides vector spaces.

  Linear algebra is actually unusual in mathematics in that
  concept of the isomorphism holds less clout.
  In many other branches of mathematics, to quote Tom Leinster again,
  "we neither know nor care whether two isomorphic objects are actually equal".
  But for vector spaces, "$V tilde.equiv W$" only says $dim V = dim W$.
]

Philosophy questions aren't supposed to have answers,
so we won't decide on whether Answer 1 or Answer 2 is right.
You be the judge.

== Exercises

#exer[
  Consider the vector space of all polynomials $RR[x]$.
  Show that ${1, x, x^2, x^3, ...}$ forms a basis of $RR[x]$.
]
#exer[
  Let $V$ denote the vector space of infinite sequences $(a_1, a_2, a_3, ...)$ of real numbers.
  (Addition and scaling are done componentwise.)
  Let $bf(s)_k$ denote the sequence where the $k$th term is $1$ and the others are $0$, that is,
  $ bf(s)_1 &= (1,0,0,0,0,...) \
    bf(s)_2 &= (0,1,0,0,0,...) \
    bf(s)_3 &= (0,0,1,0,0,...) \
    &dots.v $
  Show that the $bf(s)_k$ are linearly independent but not spanning.
  Thus, in contrast to the example for $RR[x]$, the $bf(s)_k$ do _not_ form a basis.
]
