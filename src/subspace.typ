#import "@local/evan:1.0.0":*

= Spans and subspaces

== Subspaces

In general, when a vector space lives inside a bigger one, we use the word "subspace".

#defn[Subspace][
  Let $V$ be a vector space.
  A *subspace* $V'$ of $V$ is a vector space $V'$
  such that every element of $V'$ is also an element of $V$.
]

Given a vector space, many other vector spaces live inside it.
This short chapter will introduce the words we use to describe them,
but otherwise be rather boring.

#example(title: [Example: Subspaces of $PP_n$])[
  Let $n >= 2$ be an integer.
  The following subsets each constitute a subspace of $PP_n$:

  - The even polynomials $f$, meaning $f(x) = f(-x)$.
  - The odd polynomials $f$, meaning $f(x) = -f(-x)$.
  - The polynomials $f$ such that $x-3$ divides $f(x)$.
  - The polynomials $f$ satisfying $f(2+i) = 0$. (Here $i=sqrt(-1)$.)
]

#exer[
  Show that the subspaces in the previous example have dimension
  $ceil(n/2)$, $floor(n/2)$, $n-1$, $n-2$, respectively.
]

#example(title: [Example: Subspaces of $RR^n$])[
  Let $V = RR^n$.
  The set of vectors $⟨x_1, ..., x_n⟩$ for which $x_1 + ... + x_n = 0$
  is also a subspace of $V$.
]

#exer[
  Show that this subspace has dimension $n-1$.
]

== Basis of subspaces

As you might have noticed, subspaces are smaller than their parent spaces.
We state this precisely:

#lem[
  If $V$ is a finite-dimensional vector space and $V'$ is a subspace,
  then $V'$ is finite-dimensional and $dim V' <= dim V$.
] <lem-subspace-smaller>
#proof[
  Since $V'$ is itself a vector space, we can choose a basis for it.
  Those basis elements are linearly independent in $V'$, and hence in $V$,
  so there can be at most $dim V$ of them.
]

This is fine, but even more useful is the following result:
if you start from a basis of $V'$, you can add some vectors to get a basis of $V$.

#thm[Basis completion][
  Let $V$ be an $n$-dimensional space.
  Let $V'$ be a $k$-dimensional subspace of $V$, with basis $bf(v)_1$, ..., $bf(v)_k$.
  Then we can choose $n-k$ additional vectors $bf(v)_(k+1)$, ..., $bf(v)_n$ in $V$
  such that the $n$ vectors collectively form a basis of $V$.
] <thm-basis-completion>

#proof[
  Let $bf(w)_1$, ..., $bf(w)_n$ be a basis of $V$.
  Run the proof of the Steinitz exchange lemma (@thm-steinitz) on $bf(w)_i$ and $bf(v)_i$.
  (Note the reversal of the letter roles relative to @thm-steinitz; sorry about that.)
  The end result is a basis of $V$ using the $k$ basis vectors
  and $n-k$ of the $bf(w)_i$'s.
]

== Spans

Earlier, we referred to the concept that a set of vectors can be spanning.
We can generalize this as follows:

#defn[Span of a set][
  Let $V$ be a vector space and $S$ be any subset of vectors of $V$ (possibly infinite).
  The *span* of $S$, denoted $op("span")(S)$,
  consists of any vector that can be written as a linear combination of vectors in $S$.
]
By definition, a span always contains $bf(0)$.
Colloquially, the way you should think of this in your head is:
#align(center)[
  "$op("span")(S)$ is anything you can make out of $S$".
]
In particular, a set $S$ of vectors is _spanning_ if $op("span")(S) = V$ is the whole space.
So the span measures how much you can make out of $S$.

The first thing you should know about spans is this:
#propn[
  For any set $S$, $op("span")(S)$ is a subspace of $V$.
]
#exer[Prove this.]

Conversely, if $V'$ is a subspace of $V$, and $bf(v)_1$, ..., $bf(v)_k$ form a basis of $V'$,
then it's also true that
$ V' = op("span")(bf(v)_1, ..., bf(v)_k). $
So spans and subspaces are two ways of expressing the same idea.

== Direct sum decomposition

In general, if $V$ is an $n$-dimensional vector space,
then finding a basis can be thought of as breaking $V$ down into $n$ copies of $RR$.
Sometimes we want to still decompose $V$ into just two smaller parts.
There is a notation to support this as well.

#defn[Direct sum decomposition with two parts][
  Let $V$ be a vector space, and let $V_1$ and $V_2$ be subspaces of $V$.
  Suppose that every $v in V$ can be written in the form
  $v_1 + v_2$, for $v_1 in V$ and $v_2 in V$,
  in exactly one way.
  Then we write $ V = V_1 plus.o V_2 $
  and call this a *direct sum decomposition* of $V$.
]

#exer[
  Assuming $V$ is finite-dimensional,
  show that $dim V = dim V_1 + dim V_2$ in this situation.
]

We next give several examples.

=== Boring examples of direct sum

#example(title: [$RR^2$ is the direct sum of the $x$  and $y$-axis])[
  Consider the Cartesian plane as $RR^2$.
  The $X$ and $Y$ axes are subspaces of it:
  $ X = {⟨x, 0⟩ | x in RR} "and" Y = {⟨0, y⟩ | y in RR}. $
  Then $RR^2 = X plus.o Y$.

]

#example(title: [$RR^3$ is the direct sum of the $x y$-plane and $z$-axis])[
  Similarly, consider three-dimensional $RR^3$.
  The following two subspaces:
  $ P = {⟨x, y, 0⟩ | x, y in RR} "and" Z = {⟨0, 0, z⟩ | z in RR}. $
  Then $RR^3 = P plus.o Z$.
]

#example(title: [Breaking $PP_4$ into even and odd polynomials])[
  Let's consider $PP_4 = {a x^4 + b x^3 + c x^2 + d x + e | a,b,c,d,e in RR}$.
  The following two vector spaces are subspaces of $PP_4$:

  - $E = { a x^4 + c x^2 + e | a,c,e in RR }$ is the subspace of even polynomials.
  - $O = { b x^3 + d x | b,d in RR }$ is the subspace of odd polynomials.

  Then $PP_4 = E plus.o O$.
  That is, every polynomial in $PP_4$ can be written as the sum of an
  even polynomial and an odd polynomial in exactly one way.
]

=== $star.filled$ Polynomial long division from high school is a direct sum statement

The last three examples are boring because they don't tell us much
that isn't already obvious from the standard basis of the vector space.
Direct sum decomposition is more eye-catching if it lets you talk about
statements for which trying to pick a basis is unnatural.

One example is polynomial long division.
To remind you from high school algebra,
if I have a "numerator" polynomial like $f(x) = x^4 + x^3 + x^2 + x + 1$
then I can divide it by a "denominator" polynomial like $g(x) = x^2 + 2 x + 3$, like so:
$ f(x)/g(x) = (x^4+x^3+x^2+x+1) / (x^2+2x+3) = (x^2-x) + (4x+1)/(x^2+2x+3) $
Without the fractions, that's
$ f(x) = underbrace((x^2-x), "quotient") dot underbrace((x^2+2x+3), g(x))
    + underbrace((4x+1), "remainder"). $
So high school polynomial long division is saying:
every polynomial $f$ can be uniquely written as the sum of

1. a *multiple of $g(x)$*, that is, $g$ times the quotient; and
2. a *remainder*, which is some polynomial of degree less than $deg g$.

If you're not afraid of infinite-dimensional vector spaces,
that means polynomial long division can be translated into linear algebra language as follows:

#fact[
  Let $g$ be a nonconstant polynomial $g$ of degree $d >= 1$.
  Let $g dot RR[x]$ denote the subspace of multiples of $g$.
  Then $ RR[x] = g dot RR[x] plus.o PP_(d-1). $
]

If you are scared of infinite-dimensional vector spaces,
here's the version that uses degree at most $n$.
It actually reads a little less naturally, because it has an extra variable $n$,
but there's no essential difference.

#fact[
  Let $g$ be a nonconstant polynomial $g$ of degree $d >= 1$.
  Let $n >= d$ be an integer.
  Let $g dot PP_(n-d)$ denote the multiples of $g$ in $PP_n$
  (that is, the subspace of $g$ times polynomials of degree up to $n-d$).
  Then
  $ PP_n = g dot PP_(n-d) plus.o PP_(d-1). $
]

=== $star.filled$ Every function is the sum of an even and odd function

If you're not scared of infinite dimensional vector spaces,
the following gives an example of a direct sum statement
for which taking a basis does _not_ help you.

#fact[
  Let $V$ be the (infinite-dimensional) vector space of all functions $f : RR -> RR$.
  Let $E$ and $O$ denote the subspace of even and odd functions.
  Then $ V = E plus.o O. $
] <fact-even-odd-linalg>

I think that example is a bit interesting as well because you can rewrite it
in a way that makes sense to a high schooler, with no linear algebra words:

#fact[@fact-even-odd-linalg but rewritten][
  Every function $f colon RR -> RR$ can be written as the sum of an
  even function and an odd function in exactly one way.
] <fact-even-odd-hs>

You might find @fact-even-odd-hs counter-intuitive at first, but I proimse it's true.
Here are some examples of the previous fact at work:

$ x^3 + 3 x^2 + 3 x + 7 &= (3 x^2 + 7) &+& (x^3 + 3 x) \
  sin x &= 0 &+& sin x \
  e^x &= cosh x &+& sinh x. $

You might not have ever heard of the functions $cosh(x)$ and $sinh(x)$ before.
However, you're not actually missing much,
because if you search up the definition of $cosh(x)$ and $sinh(x)$,
it gives away the trick to @fact-even-odd-hs:
$ cosh(x) := (e^x + e^(-x)) / 2 quad "and" quad sinh(x) := (e^x - e^(-x)) / 2. $

== Direct sum decompositions with more parts

There is nothing wrong with extending this to more than two vector spaces:

#defn[Direct sum decomposition with $m$ parts][
  Let $V$ be a vector space, and let $V_1$, ..., $V_m$  be subspaces of $V$.
  The notation $ V = V_1 plus.o ... plus.o V_m $
  means that every vector in $v$ can be written as
  $v_1 + ... + v_m$ in exactly one way.
]

#example(title: [$RR^3$ is the direct sum of the three axes])[
  Consider three-dimensional $RR^3$ again and the three subspaces.
  $ X = {⟨x, 0, 0⟩ | x in RR}, quad Y = {⟨0, y, 0⟩ | y in RR}, quad
    Z = {⟨0, 0, z⟩ | z in RR}. $
  Then $RR^3 = X plus.o Y plus.o Z$.
]

More generally if $V$ is an $n$-dimensional vector space $bf(v)_1$, ..., $bf(v)_m$,
you could always write $V$ as the direct sum of $n$ one-dimensional subspaces,
with the $i$'th space consisting of multiples of $bf(v)_i$.

== Exercises

#exer[
  Take your birthday and write it in eight-digit $Y_1 Y_2 Y_3 Y_4$-$M_1 M_2$-$D_1 D_2$ format.
  Consider the two vectors
  $ bf(v)_1 = vec(M_1 M_2, D_1 D_2) " and " bf(v)_2 = vec(Y_1 Y_2, Y_3 Y_4). $
  For example, if your birthday was May 17, 1994
  you would take $bf(v)_1 = vec(5, 17)$ and $bf(v)_2 = vec(19, 94)$.

  - Compute the span of those two vectors in $RR^2$.
  - Find a current or former K-pop idol who gets a different answer from you
    when they use their birthday.
] <exer-basis-birthday>

#exer[
  Let $V$ be a vector space and $S$ a subset of $V$ (not necessarily finite).

  - Wrap your head around the following tongue-twister:
    #align(center)[
      $S$ is a subspace $<==>$ $S$ is $op("span")(S)$.
    ]

  - Come up with a better (true) tongue-twister.
  // In other words, prove that $S$ is a subspace of $V$ if and only if $S = op("span")(S)$.
]

#exer[
  Let $V$ be an $n$-dimensional vector space, let $bf(v)_1$, ..., $bf(v)_k$ be vectors,
  and set $W = op("span")(bf(v)_1, ..., bf(v)_k)$.
  Consider the following nine assertions:

  1. $bf(v)_1$, ..., $bf(v)_k$ are linearly independent.
  2. $bf(v)_1$, ..., $bf(v)_k$ span $V$.
  3. $bf(v)_1$, ..., $bf(v)_k$ are a basis of $V$.
  4. $bf(v)_1$, ..., $bf(v)_k$ span $W$.
  5. $bf(v)_1$, ..., $bf(v)_k$ are a basis of $W$.
  6. $V = W$.
  7. $n = k$.
  8. $2 + 2 = 4$.
  9. $2 + 2 = 5$.

  Label @fig-logictree with the numbers 1 through 9
  showing the logical dependencies between these statements.
  (There are exactly $16$ possible valid labellings.)
] <exer-logictree>

#figure(
  image("/figures/logictree.svg", width: auto),
  caption: [The diagram of implications in @exer-logictree. Fill in with 1 through 9.],
) <fig-logictree>


#exer[
  Let $V$ and $W$ be two subspaces of $RR^7$, with $dim V = 3$ and $dim W = 5$.
  Prove that there exists a nonzero vector in both $V$ and $W$.
]

#exer[
  In $RR^n$, let
  $ V_1 &= {⟨x_1, ..., x_n⟩ in RR^n | x_1 + ... + x_n = 0 } \
    V_2 &= {⟨t, ..., t⟩ | t in RR } $
  denote the subspaces consisting of the vectors with sum zero
  and the vectors where all $n$ components are equal.
  Show that $ RR^n = V_1 plus.o V_2. $
]

#exerstar[Putnam 2003][
  Do there exist polynomials $a(x)$, $b(x)$, $c(y)$, $d(y)$ such that
  $ 1 + x y + (x y)^2 = a(x) c(y) + b(x) d(y) $
  holds identically?
]
