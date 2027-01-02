#import "@local/evan:1.0.0":*

= Notes to the instructor

I made several opinionated pedagogical choices that may surprise others
and describe some of them here.
While written for fellow instructors,
curious students might glean some wisdom or foreshadowing from this.
But students can also skip straight to Orientation (@ch-orientation).

== Matrices are supporting characters that encode linear maps

The majority of undergraduate treatments of linear algebra are based mostly on matrices.
This book instead postpones matrices for several chapters
in favor of developing vector spaces and linear maps as intrinsic objects.
A matrix is instead described as an _encoding_ of a linear map,
and matrix multiplication is described as coming out of function composition.

It has been said that such an approach is too abstract for most undergraduates.
However, I can't bring myself to agree.
Indeed, I did this while teaching 18.02 at MIT,#footnote[The
  course 18.02 is nominally multivariable calculus at MIT,
  but there is a crash course in linear algebra at the start of the class,
  since $2 times 2$ and $3 times 3$ matrices are ubiquitous there.
]
even though 18.02 is actually a course for _all_ undergraduates, not just math majors.
And it worked.
Thus, for a prospective-math-major book (which certainly should be pitched at a higher level),
I insisted on taking this approach as well.

== We consider abstract vector spaces, but don't emphasize a list of axioms

Developing the abstraction further,
I consider arbitrary finite-dimensional vector spaces, not merely $RR^n$.
This allows me to define "basis" and "dimension" in more natural ways.

However, despite this, I chose to postpone introducing vector spaces as
abstract objects via a list of axioms (like is traditionally done in abstract algebra).
Not only is this bewildering for normal undergraduates, nobody thinks this way in real life.
When you encounter a new object and someone claims it's a vector space,
do you actually go and run through the list of axioms:
"Okay, I'll check the addition is commutative, associative, has an identity ..."?
Of course not.
Instead, what you really do is check that it's closed under addition and scaling.
If you are using the symbol $+$ at all,
the addition operation is already understood to be commutative and associative, say.

So that's how I initially introduce it in @defn-provisional-vspace,
and then include the "official" definition in @sec-full-def-vspace.

== Wedge products and determinants

The determinant is a really thorny object.
Sheldon Axler, the author of _Linear Algebra Done Right_,
won an expository writing award for a paper#footnote[See
  _Down with Determinants!_,
  American Mathematical Monthly 102 (1995), 139-154.
  Linked at #link("https://www.axler.net/DwD.html").]
on why determinants should be postponed as long as possible when teaching linear algebra.

This book ignores Axler's advice and introduces determinants almost as early as possible,
in @ch-dets, by means of the wedge product (introduced in @ch-wedge).
In fact, the wedge product is defined _before_ we even get to linear maps
(in part because it's good practice with a vector space that isn't $RR^n$).
This is an unusual decision and I'm not aware of many other books that do this.
However, even with one-off talks for high school audiences,
I have had great success using the wedge product to motivate the determinant.
I think wedge products are great and it's astonishing how few other people use them.

In order to have such a natural-looking definition of determinant early on,
I have to "cheat" in some way.
The way I do so in these notes is by postponing the proof of @thm-wedge-basis,
that $Lam^k RR^n$ is an $binom(n,k)$-dimensional space.
I feel happy to do so because after doing some concrete calculations,
I think students are convinced that @thm-wedge-basis _has_ to be true,
even though they cannot prove it.
In fact, it seems so obvious that some students don't even realize it _needs_ to be proved.

== Nouns before verbs: somewhat postponing the linear map

Most textbooks are eager to introduce linear maps and matrices,
often within the first few pages of the course.
However, I think babies should learn to walk before they run.
The concept of linear independence, spans, and so on are so important
that I don't think linear maps should appear until those concepts click.
Otherwise, why are we even here?

This is why Phase I is dedicated entirely to single vector spaces, with no maps between them yet.

Phase I ends with @ch-lights-out, which might look like it's inserted as one of those cheesy
"make math fun" or "real-life applications" things you make up at professional development workshops.
But I didn't write this chapter trying to be cute.
To me the finale exercise @exer-lo-final is practically a litmus test for whether
the student has internal mastery of vector addition, because it tests the student
several times on the key concepts in Phase I:

- The student first needs to have internalized @exer-lo-push, since it's used twice, not just once.
- Next, she needs to recognize the candidate taps in the top row of @fig-lo-chase,
  and the resulting lights in the bottom row, are both $FF_2$ vector spaces.
- Next, she needs to do realize that @fig-lo-chase (and its reflection)
  gives three linearly independent bottom row configurations,
  so they must form a basis for the subspace of the $8$ possible bottom rows
  (promised by @exer-lo-eight).
  Moreover, she needs to actually calculate the combination in real life.
- Finally, she needs to do vector addition _again_ with the clicks on the top row.

== Linear before quadratic: really postponing dot products

We don't start taking the dot product until Phase V.
I intentionally want to stretch out the part of the class that doesn't depend on it,
because I think it's easier to think about just addition and scaling
before adding the dot product into the mix.

Once the dot product is introduce,
it might be more accurate to call your course "quadratic algebra" instead of "linear algebra",
because that's really what is going on.
We need to do that eventually, of course, but I don't want to rush to it.
I'd rather make sure the students feel comfortable with degree $1$ before degree $2$.
You can do a surprisingly large amount without the dot product.

== Omitted topics

Compared to my #link("https://web.evanchen.cc/napkin.html")[Napkin] textbook,
this book is intended to be more accessible and undergraduate-friendly.
Consequently, dual spaces and tensor products do not appear.

Also, because abelian groups are not covered the same way they appeared as a prerequisite
in Napkin, comparisons relying on analogies to those are de-emphasized.
For example, the concept of isomorphism of vector spaces is only mentioned
and not emphasized as much here. (Sorry to the category theorists!)

The pace of the book is also much slower,
and there is a greater emphasis on concrete calculations.
