-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Invariants.HannaLegendreCentralBinomialModFour

open D5.S1.Recurrence.Invariants.HannaLegendreCentralBinomialModFour

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, hannaA246423Series, hannaA246423Term, claim, A, term]
    using D5.S1.Recurrence.Invariants.HannaLegendreCentralBinomialModFour.result
