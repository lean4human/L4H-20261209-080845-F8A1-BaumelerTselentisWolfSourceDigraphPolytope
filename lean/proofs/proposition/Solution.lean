-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S0.FiniteGeometry.Polytopes.BaumelerTselentisWolfSourceDigraphPolytope

open D5.S0.FiniteGeometry.Polytopes.BaumelerTselentisWolfSourceDigraphPolytope
  (HasSource sourcePolytope kefalopodaPolytope claim result)

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, sourceDigraphKefalopodaPolytope, sourceDigraphPolytope,
    sourceDigraphHasSource, claim, kefalopodaPolytope, sourcePolytope, HasSource] using result
