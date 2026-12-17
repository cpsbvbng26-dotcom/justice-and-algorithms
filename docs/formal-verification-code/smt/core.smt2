; SMT-LIB core, solvable by Z3 or cvc5.
; Nobility counter-model: function and necessity, no obligation.
(declare-const function Bool)
(declare-const necessity Bool)
(declare-const obligation Bool)
(assert function)
(assert necessity)
(assert (not obligation))
(check-sat)
; Expected: sat
