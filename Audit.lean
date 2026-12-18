module

import Solution

/-! Inspect the definition, statements and their logical dependencies. -/
#print Sixth.F
#print Sixth.edgeWeight
#print Sixth.SO6
#print Sixth.IsSplit
#print Sixth.Best
#print Sixth.value
#check Sixth.value_formula
#check Sixth.best_iff
#check Sixth.unique_best
#check Sixth.maximum
#check Sixth.attained
#check Sixth.maximizer_iff
#check Sixth.unique_maximizer
#check Sixth.minimum
#check Sixth.attained_minimum
#check Sixth.small_order

#print axioms Sixth.SO6_eq
#print axioms Sixth.value_formula
#print axioms Sixth.best_iff
#print axioms Sixth.unique_best
#print axioms Sixth.maximum
#print axioms Sixth.attained
#print axioms Sixth.maximizer_iff
#print axioms Sixth.unique_maximizer
#print axioms Sixth.minimum
#print axioms Sixth.attained_minimum
#print axioms Sixth.small_order

/- The independently specified Palomar targets. -/
#check SixthSombor.unique_hub_count
#check SixthSombor.maximum
#check SixthSombor.attained
#check SixthSombor.unique_maximizer
#check SixthSombor.minimum
#check SixthSombor.attained_minimum
#check SixthSombor.small_order

#print axioms SixthSombor.unique_hub_count
#print axioms SixthSombor.maximum
#print axioms SixthSombor.attained
#print axioms SixthSombor.unique_maximizer
#print axioms SixthSombor.minimum
#print axioms SixthSombor.attained_minimum
#print axioms SixthSombor.small_order
