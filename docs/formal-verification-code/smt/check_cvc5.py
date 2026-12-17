"""Cross-check a subset of the SMT cores with cvc5 (second solver)."""
import json
from cvc5 import Solver, TermManager, Kind

def run(assertions_fn):
    tm = TermManager(); s = Solver(tm)
    s.setLogic("QF_LIA"); s.setOption("produce-models", "true")
    assertions_fn(tm, s)
    return str(s.checkSat())

def b(tm, name): return tm.mkConst(tm.getBooleanSort(), name)

results = []
# Nobility counter-model SAT
def f1(tm, s):
    fn, ne, ob = b(tm,'function'), b(tm,'necessity'), b(tm,'obligation')
    s.assertFormula(fn); s.assertFormula(ne)
    s.assertFormula(tm.mkTerm(Kind.NOT, ob))
r = run(f1); results.append(("nobility counter-model", r, "sat" in r)); print(results[-1])
# Manifesto UNSAT
def f2(tm, s):
    sov, dom = b(tm,'sovereign'), b(tm,'dominates')
    s.assertFormula(sov); s.assertFormula(dom)
    s.assertFormula(tm.mkTerm(Kind.IMPLIES, sov, tm.mkTerm(Kind.NOT, dom)))
r = run(f2); results.append(("manifesto non-domination", r, "unsat" in r)); print(results[-1])
# Platonic arithmetic: p=6,q=3 impossible with Euler+counting (positive)
def f3(tm, s):
    ints = tm.getIntegerSort()
    V, E, F = (tm.mkConst(ints, n) for n in "VEF")
    zero, two = tm.mkInteger(0), tm.mkInteger(2)
    for x in (V, E, F): s.assertFormula(tm.mkTerm(Kind.GT, x, zero))
    s.assertFormula(tm.mkTerm(Kind.EQUAL, tm.mkTerm(Kind.MULT, tm.mkInteger(6), F),
                              tm.mkTerm(Kind.MULT, two, E)))
    s.assertFormula(tm.mkTerm(Kind.EQUAL, tm.mkTerm(Kind.MULT, tm.mkInteger(3), V),
                              tm.mkTerm(Kind.MULT, two, E)))
    s.assertFormula(tm.mkTerm(Kind.EQUAL,
        tm.mkTerm(Kind.ADD, tm.mkTerm(Kind.SUB, V, E), F), two))
r = run(f3); results.append(("platonic p=6,q=3 impossible", r, "unsat" in r)); print(results[-1])

json.dump([{"name": n, "result": r, "ok": ok} for n, r, ok in results],
          open('results/cvc5.json', 'w'), indent=2)
assert all(ok for _, _, ok in results)
print(f"{len(results)}/{len(results)} cvc5 checks as expected")
