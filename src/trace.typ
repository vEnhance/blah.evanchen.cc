#import "@local/evan:1.0.0":*

= Trace <ch-trace>

// https://mathoverflow.net/a/470948/432295

Here's a magic trick:

#propn[
  If $A$ and $B$ are similar square matrices,
  then the sum of the diagonal entries of $A$ equals
  the sum of the diagonal entries of $B$.
]

#todo[write proof; I might just use char poly]



== Exercises

#exer[
  Let $V$ be a finite dimensional vector space.
  Let $P : V -> V$ be an _idempotent_ map, meaning $P(P(bf(v))) = P(bf(v))$ for all $bf(v) in V$.
  Prove that $ op("Tr") P = dim im P. $
]

#exer[
  Let $n >= 2$ be an integer.
  Show that if $A$ and $B$ are similar $n times n$ square matrices then
  $
    sum_(1 <= i < j <= n) a_(i i) a_(j j)
    - sum_(1 <= i < j <= n) a_(i j) a_(j i)
    =
    sum_(1 <= i < j <= n) b_(i i) b_(j j)
    - sum_(1 <= i < j <= n) b_(i j) b_(j i).
  $
, ]
