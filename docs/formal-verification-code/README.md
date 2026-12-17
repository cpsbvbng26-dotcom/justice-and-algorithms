# Formal verification core code (2026-12-17)

Core code copied from the 2026-12-17 formal-verification work.
Toolchains, dependency binaries, generated interface files and bitcode are not included.

Scope limit: what was verified is implications from stated definitions and
premises, counter-models, and numerical/specification consistency. This is
not proof that the papers' claims themselves are true, not peer review, and
not proof that the real software implementations are correct.
Frama-C/WP proved 47 of 49 goals; 2 goals remained Unknown.
KLEE is symbolic execution and Hypothesis is property-based testing; neither
is deductive proof. CBMC is bounded model checking.

Tools in this copy: pvs, acl2, mizar, metamath, smt.

The SMT Python checkers are not included in this copy because they require external packages (z3, cvc5) that this repository does not declare; core.smt2 is included.
