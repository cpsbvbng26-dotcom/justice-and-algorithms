; Core re-formalised in ACL2 (free, Univ. of Texas at Austin).
; Philosophy / software-specification skeletons only: definitions and
; premises to implications, counter-models and consistency.
; No normative, empirical or historical claim itself is proved.
(in-package "ACL2")

; 1. Nobility: function + necessity do not, without a bridge premise,
;    entail an obligation.  Counter-model valuation t, t, nil:
;    the antecedent holds and the consequent fails.
(defthm nobility-no-entailment
  (and (equal (and t t) t)
       (not (implies (and t t) nil)))
  :rule-classes nil)

; 2. With an explicit bridge premise the implication goes through.
(defthm nobility-with-bridge
  (implies (and (booleanp f) (booleanp n) (booleanp b) (booleanp o)
                (implies (and f n b) o)
                f n b)
           o)
  :rule-classes nil)

; 3. Fragmentarian: autonomy without narrative integration is
;    consistent (witnesses t and nil).
(defthm fragmentarian-consistent
  (and t (not nil))
  :rule-classes nil)

; 4. Sovereignty defined as non-domination.
(defun sovereign (dominates) (not dominates))
(defthm sovereign-not-dominating
  (implies (sovereign d) (not d))
  :rule-classes nil)

; 5. Special-case relation is transitive.  The relation is an
;    uninterpreted predicate; transitivity is an explicit premise
;    instantiated at a, b, c.
(encapsulate
  (((special-case * *) => *))
  (local (defun special-case (x y) (declare (ignore x y)) nil)))

(defthm special-case-transitive
  (implies (and (special-case a b)
                (special-case b c)
                (implies (and (special-case a b) (special-case b c))
                         (special-case a c)))
           (special-case a c))
  :rule-classes nil)

; 6. Incompatible fairness criteria cannot all be satisfied:
;    if c0 excludes c1, the conjunction of all three fails.
(defthm incompatible-criteria
  (implies (and (booleanp c0) (booleanp c1) (booleanp c2)
                (implies c0 (not c1)))
           (not (and c0 c1 c2)))
  :rule-classes nil)

; 7. Contraction fixed-point uniqueness, logical core: two fixed
;    points of a map with the stated separation property agree.
(encapsulate
  (((fmap *) => *)
   ((dist * *) => *))
  (local (defun fmap (x) x))
  (local (defun dist (x y) (declare (ignore x y)) 0))
  (defthm fmap-natp (implies (natp x) (natp (fmap x)))
  :rule-classes nil)
  (defthm dist-natp (implies (and (natp x) (natp y)) (natp (dist x y)))
  :rule-classes nil))

(defthm fixed-point-unique-core
  (implies (and (natp x) (natp y)
                (equal (fmap x) x)
                (equal (fmap y) y)
                (implies (not (equal x y))
                         (< (dist (fmap x) (fmap y)) (dist x y))))
           (equal x y))
  :rule-classes nil)

; 8. Errata audit: warning iff a cited item is absent.
(defun errata-warn (present) (not present))
(defthm errata-warn-iff-absent
  (iff (errata-warn present) (not present))
  :rule-classes nil)
(defthm errata-no-warn-iff-present
  (implies (booleanp present)
           (iff (not (errata-warn present)) present))
  :rule-classes nil)

; 9. Identifier match is exactly identifier equality.
(defun same-id (a b) (equal a b))
(defthm identifier-match-iff-equal
  (iff (same-id a b) (equal a b))
  :rule-classes nil)

; 10. Pin determinism: equal pins resolve to equal commits.
(defun resolve-pin (pin) (* pin 7919))
(defthm pin-determinism
  (implies (equal p1 p2)
           (equal (resolve-pin p1) (resolve-pin p2)))
  :rule-classes nil)

; 11. Sophaxis overlay: a compliant published record has
;     DOI, ORCID and moderation.
(defthm sophaxis-published
  (implies (and (booleanp published) (booleanp doi)
                (booleanp orcid) (booleanp moderated)
                (or (not published) (and doi orcid moderated))
                published)
           (and doi orcid moderated))
  :rule-classes nil)
