-- trureturing-ref: 5c944556f920f3b2806b458e82866ad0544e7b5b
import Target
import D5.S3.Arith.PolynomialValues.KurkovA248667CompositeFactorization

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, KurkovA248667.IsSourceSequence,
    KurkovA248667.sourcePolynomial,
    D5.S3.Arith.PolynomialValues.KurkovA248667CompositeFactorization.claim,
    D5.S3.Arith.PolynomialValues.KurkovA248667CompositeFactorization.IsSourceSequence,
    D5.S3.Arith.PolynomialValues.KurkovA248667CompositeFactorization.sourcePolynomial] using
    D5.S3.Arith.PolynomialValues.KurkovA248667CompositeFactorization.result
