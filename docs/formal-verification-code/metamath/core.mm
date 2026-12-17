$[ set.mm $]

$( Core re-formalised in Metamath (free), on top of set.mm.
   Place set.mm (official metamath/set.mm) next to this file,
   read this file, then "verify proof nobility-noent" etc.
   Philosophy / software-specification skeletons only: definitions and
   premises to implications, counter-models and consistency.
   No normative, empirical or historical claim itself is proved.
   Propositional variables stand for the named propositions, e.g.
   ph = function, ps = necessity, ch = bridge, th = obligation
   in the nobility items; the fixed-point item abstracts
   ph = (x = y) and ps = (d (f x) (f y) < d x y), whose negation
   is the premise that the two distances agree. $)

  $( 1. Nobility: function + necessity do not, without a bridge
     premise, entail an obligation.  Counter-model valuation
     T., T., F.: the conjunction holds, the obligation fails. $)
  nobility-noent $p |- -. ( ( T. /\ T. ) -> F. ) $=
    wtru wtru wa wfal wi wfal fal wtru wtru wa wtru wtru wa wfal wi wfal wi wtru wtru tru tru pm3.2i wtru wtru wa wfal pm2.27 ax-mp mto $.

  ${
    nobility-bridge.1 $e |- ph $.
    nobility-bridge.2 $e |- ps $.
    nobility-bridge.3 $e |- ch $.
    nobility-bridge.4 $e |- ( ( ph /\ ps /\ ch ) -> th ) $.
    $( 2. With an explicit bridge premise the implication goes
       through: function, necessity and bridge yield obligation. $)
    nobility-bridge $p |- th $=
      wph wps wch wth nobility-bridge.1 nobility-bridge.2 nobility-bridge.3 nobility-bridge.4 mp3an $.
  $}

  $( 3. Fragmentarian: autonomy without narrative integration is
     consistent (witnesses T. and F.). $)
  fragmentarian-consistent $p |- ( T. /\ -. F. ) $=
    wtru wfal wn tru fal pm3.2i $.

  $( 4. Sovereignty defined as non-domination: -. ph implies -. ph,
     where -. ph is the definition of sovereign. $)
  sovereign-not-dominating $p |- ( -. ph -> -. ph ) $=
    wph wn id $.

  ${
    special-case-transitive.1 $e |- ( ph -> ps ) $.
    special-case-transitive.2 $e |- ( ps -> ch ) $.
    $( 5. Special-case relation is transitive, in implication form:
       ph = special case of the middle item, etc. $)
    special-case-transitive $p |- ( ph -> ch ) $=
      wph wps wch special-case-transitive.1 special-case-transitive.2 syl $.
  $}

  ${
    incompatible-criteria.1 $e |- ( ph -> -. ps ) $.
    $( 6. Incompatible fairness criteria cannot all be satisfied:
       if ph excludes ps, the conjunction of all three fails. $)
    incompatible-criteria $p |- -. ( ph /\ ps /\ ch ) $=
      wph wps wch w3a wps wn wi wph wps wch w3a wn wph wps wch w3a wph wps wn wph wps wch w3a wph wps wa wph wph wps wch 3simpa wph wps simpl syl incompatible-criteria.1 syl wph wps wch w3a wps wi wph wps wch w3a wps wn wi wph wps wch w3a wn wi wph wps wch w3a wph wps wa wps wph wps wch 3simpa wph wps simpr syl wph wps wch w3a wps pm2.65 ax-mp ax-mp $.
  $}

  ${
    fixed-point-unique-core.1 $e |- -. ps $.
    fixed-point-unique-core.2 $e |- ( -. ph -> ps ) $.
    $( 7. Contraction fixed-point uniqueness, logical core:
       ph = (x = y), ps = separation inequality.  If x /= y forced
       the inequality, and the inequality fails (distances agree
       at fixed points), then x = y. $)
    fixed-point-unique-core $p |- ph $=
      wph wps fixed-point-unique-core.1 fixed-point-unique-core.2 mt3 $.
  $}

  $( 8. Errata audit: warning defined as -. present; the warning
     condition contraposes exactly: ( -. ph -> ps ) -> ( -. ps -> ph )
     with ph = present, ps = no-warning-needed form, and present is
     equivalent to double-negated present. $)
  errata-warn-iff-absent $p |- ( ( -. ph -> ps ) -> ( -. ps -> ph ) ) $=
    wph wps con1 $.

  errata-no-warn-iff-present $p |- ( ph <-> -. -. ph ) $=
    wph notnotb $.

  $( 9. Identifier match is exactly identifier equality, here its
     symmetry: A = B iff B = A. $)
  identifier-match-iff-equal $p |- ( A = B <-> B = A ) $=
    cA cB eqcom $.

  $( 10. Pin determinism: equal pins A = B resolve under any
     operation F with fixed argument C to equal results. $)
  pin-determinism $p |- ( A = B -> ( A F C ) = ( B F C ) ) $=
    cA cB cC cF oveq1 $.

  ${
    sophaxis-published.1 $e |- ph $.
    sophaxis-published.2 $e |- ( -. ph \/ ( ps /\ ch /\ th ) ) $.
    $( 11. Sophaxis overlay: ph = published, ps = DOI, ch = ORCID,
       th = moderated.  A compliant (second premise) published
       record has DOI, ORCID and moderation. $)
    sophaxis-published $p |- ( ps /\ ch /\ th ) $=
      wph wn wps wch wth w3a wo wps wch wth w3a sophaxis-published.2 wph wn wn wph wn wps wch wth w3a wo wps wch wth w3a wi wph wph wn wn sophaxis-published.1 wph notnot ax-mp wph wn wps wch wth w3a orel1 ax-mp ax-mp $.
  $}
