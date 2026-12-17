"""SMT (Z3) counterexample / entailment checks for the abstract cores
recorded in lean-all-papers-2026-12-17.md.  Each check is either
SAT (a counter-model exists) or UNSAT (the negated conclusion is
impossible under the stated premises).  No empirical/normative claim
is asserted; only the logical skeleton is tested."""
import json
from z3 import Bool, Solver, And, Or, Not, Implies, Int, sat, unsat

results = []

def check(name, assertions, expected):
    s = Solver()
    s.add(*assertions)
    r = s.check()
    ok = (r == expected)
    model = None
    if r == sat:
        m = s.model()
        model = {str(d): str(m[d]) for d in m.decls()}
    results.append({"name": name, "result": str(r), "expected": str(expected),
                    "ok": ok, "model": model})
    print(f"{'OK ' if ok else 'FAIL'} {name}: {r} (expected {expected}) {model or ''}")

# --- Philosophy cores -------------------------------------------------
function, necessity, obligation, value = Bool('function'), Bool('necessity'), Bool('obligation'), Bool('value')
check("nobility: function+necessity does not imply obligation (counter-model)",
      [function, necessity, Not(obligation)], sat)
bridge = Bool('bridge_premise')
check("nobility: with bridge premise, obligation follows (negation UNSAT)",
      [function, necessity, bridge, Implies(And(function, necessity, bridge), obligation),
       Not(obligation)], unsat)

corr, caus, duty = Bool('correlation'), Bool('causation'), Bool('personal_duty')
check("celibacy: correlation without causation/duty is consistent",
      [corr, Not(caus), Not(duty)], sat)

autonomy, integration = Bool('fragment_autonomy'), Bool('narrative_integration')
check("fragmentarian: autonomy without integration is consistent",
      [autonomy, Not(integration)], sat)

sovereign, dominates = Bool('reflexive_sovereignty'), Bool('dominates_other')
check("manifesto: sovereignty defined as non-domination (counterexample UNSAT)",
      [sovereign, Implies(sovereign, Not(dominates)), dominates], unsat)

benefit, inequality = Bool('benefit'), Bool('inequality')
check("public boys schools: benefit and inequality coexist",
      [benefit, inequality], sat)

# Justice / fairness: incompatibility is an explicit premise, as in Lean table.
crit = [Bool(f'criterion_{i}') for i in range(3)]
check("justice: incompatible criteria cannot all hold (premise -> UNSAT)",
      [Not(And(*crit)), And(*crit)], unsat)
check("justice: any two criteria can hold (model exists)",
      [Not(And(*crit)), crit[0], crit[1], Not(crit[2])], sat)

# Legal risk conditional skeleton
domain, rule, facts, conclusion = Bool('domain'), Bool('applicable_rule'), Bool('facts_checked'), Bool('legal_conclusion')
check("legal risk: conclusion without all premises is not forced",
      [domain, rule, Not(facts), Not(conclusion)], sat)
check("legal risk: all premises + rule of inference force conclusion",
      [domain, rule, facts, Implies(And(domain, rule, facts), conclusion), Not(conclusion)], unsat)

# Sophaxis overlay rules
published, doi, orcid, moderated, retained = (Bool(x) for x in
    ['published','has_doi','has_orcid','moderated','manuscript_retained'])
rules = [Implies(published, And(doi, orcid, moderated)), Implies(published, Not(retained))]
check("sophaxis: published without DOI violates rules (UNSAT)",
      rules + [published, Not(doi)], unsat)
check("sophaxis: compliant publication model exists",
      rules + [published, doi, orcid, moderated, Not(retained)], sat)

# Software spec skeletons
warn, citation_present = Bool('warn'), Bool('citation_present')
check("errata-check: absent citation forces warning",
      [Implies(Not(citation_present), warn), Not(citation_present), Not(warn)], unsat)
a, b = Int('orcid_a'), Int('orcid_b')
check("deposit-check: a!=b and a==b impossible",
      [a != b, a == b], unsat)
pin1, pin2, commit1, commit2 = Int('pin1'), Int('pin2'), Int('commit1'), Int('commit2')
check("verification-hub: equal pins, different commits impossible under rule",
      [pin1 == pin2, Implies(pin1 == pin2, commit1 == commit2), commit1 != commit2], unsat)

# Platonic tuples: enumerate all (p,q,V,E,F) under combinatorial premises.
sols = []
for p in range(3, 12):
    for q in range(3, 12):
        s = Solver()
        V, E, F = Int('V'), Int('E'), Int('F')
        s.add(V > 0, E > 0, F > 0, p * F == 2 * E, q * V == 2 * E, V - E + F == 2)
        if s.check() == sat:
            m = s.model()
            sols.append((p, q, m[V].as_long(), m[E].as_long(), m[F].as_long()))
expected = [(3,3,4,6,4),(3,4,6,12,8),(3,5,12,30,20),(4,3,8,12,6),(5,3,20,30,12)]
ok = sorted(sols) == sorted(expected)
results.append({"name": "platonic tuples enumeration", "result": str(sols),
                "expected": str(expected), "ok": ok, "model": None})
print(f"{'OK ' if ok else 'FAIL'} platonic tuples: {sorted(sols)}")

# Structural balance, small case: triangle sign product.
# Edge signs as booleans (True=positive). Balanced iff even #negative.
e = [Bool(f'e{i}') for i in range(3)]
neg = [Not(x) for x in e]
# exactly one negative -> unbalanced; bipartition exists iff balanced.
check("structural balance: triangle with 1 negative edge has no bipartition",
      [neg[0], e[1], e[2]], sat)  # sign assignment itself consistent
# Encode bipartition variables and show UNSAT for that sign pattern.
side = [Bool(f'side{i}') for i in range(3)]
# positive edge => same side; negative => different side
def edge_constraint(sign_pos, i, j):
    return Implies(sign_pos, side[i] == side[j]), Implies(Not(sign_pos), side[i] != side[j])
cons = []
for (i, j), sgn in zip([(0,1),(1,2),(0,2)], e):
    cons += list(edge_constraint(sgn, i, j))
check("structural balance: 1-negative triangle bipartition UNSAT",
      cons + [neg[0], e[1], e[2]], unsat)
check("structural balance: 2-negative triangle bipartition SAT",
      cons + [neg[0], neg[1], e[2]], sat)

with open('results/smt.json', 'w') as f:
    json.dump(results, f, indent=2, ensure_ascii=False)
failed = [r for r in results if not r['ok']]
print(f"\n{len(results)-len(failed)}/{len(results)} SMT checks as expected")
raise SystemExit(1 if failed else 0)
