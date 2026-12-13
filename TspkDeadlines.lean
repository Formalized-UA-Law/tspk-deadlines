import TspkDeadlines.Basic
import TspkDeadlines.Generated

open TspkDeadlines.Generated

/-
`lake build` elaborates every theorem.
These commands record the axioms of one theorem of each kind.
`tools/verify.py` prints the axioms of every theorem.
-/

#print axioms deadline_ranges_ordered
#print axioms deadline_fixed_equal
#print axioms deadline_maxima_wf
#print axioms deadline_minima_wf
#print axioms deadline_fixed_count
#print axioms deadline_maximum_count
#print axioms TspkDeadlines.hour_is_not_a_full_day
