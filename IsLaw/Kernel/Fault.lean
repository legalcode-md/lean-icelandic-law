import IsLaw.Kernel.Basic
import IsLaw.Kernel.Index
import IsLaw.Kernel.Words
import IsLaw.Kernel.Epistemic

/-!
# IsLaw.Kernel.Fault — Villuskrá íslenskra laga með óháðum ásum og sönnunum bundnum við fullyrðingar

Sérhver villuskráning ber:
- `families`: eitt eða fleiri flokkunarmerki (fimm almennir flokkar auk íslensku flokkanna `authority`,
  `consolidation`, `temporal`, `eea`).
- `kind`: nákvæma tegund formgerðar-, tilvísana-, texta- eða rökvillu.
- `bindingness` og `outcome`: óháða ása uppruna og niðurstöðu sannprófunar.
- `evidence`: annaðhvort vitni sem kjarninn getur sannreynt og er beinlínis bundið `kind` (`FaultKind.accepts`)
  eða `Attestation` utan kjarna.
- `words`: orðrétt orð úr opinbera textanum (aldrei tómt).
- `icelandicSummary`: samantekt villunnar á íslensku.

Réttmætistryggingar sem `Fault.ok` og `Fault.toProved` framfylgja:
1. Samræmi tegundar og sönnunargagna (`f.kind.accepts f.evidence`): t.d. getur `.contradiction` aldrei
   staðist með `.repealedTarget`-sönnunargögnum, og brottfallsvillur krefjast nákvæmrar `.repealed`-stöðu
   (aldrei `.unknown`).
2. Orðrétt tilvitnun sem er ekki tóm (`f.words != ""`), auk nákvæmrar bindingar við stafi (`f.words == String.ofList cs`)
   fyrir sönnunargögn um sviga.
3. Engin ofmerking: `outcome == .proved` er hafnað nema `evidence.isProved == true`,
   og `Evidence.toClaim` / `Fault.toProved` smíðar raunverulegan `Proved`-lið fyrir sérhvert
   formgerðarvitni þar sem `Fault.ok` gildir.
-/

namespace IsLaw

inductive Family where
  | reference | numbering | wording | logic | outdated
  | authority | consolidation | temporal | eea
  deriving DecidableEq, Repr, Inhabited

inductive FaultKind where
  | danglingAct
  | danglingArticle
  | danglingSubdivision
  | refToRepealedAct
  | refToRepealedProvision
  | refToReissuedAct
  | wrongLevelWord
  | duplicateDesignation
  | designationGap
  | unbalancedParens
  | wordingSlip
  | contradiction
  | circularDefinition
  | conflictingDefinition
  | heimildMissingTarget
  | heimildChangedReferent
  | eeaUnincorporated
  | eeaRepealedEuAct
  | expiredTransitional
  | disappliedByCourt
  deriving DecidableEq, Repr, Inhabited

inductive Evidence where
  /-- Ákvæðaslóðin sem vísað er til er ekki til í gerningnum sem vísað er til. -/
  | missingSub     (target : Act) (path : String)
  /-- Gerningurinn sem vísað er til (`path == ""`) eða ákvæðið er beinlínis `.repealed` í skyndimyndinni. -/
  | repealedTarget (target : Act) (path : String)
  /-- Sannað er að gerningurinn sem vísað er til er ekki í heildstæðri, keðjaðri skrá útgáfunnar. -/
  | notInIndex     (idx : CorpusIndex) (actKey : Nat)
  /-- Gerningurinn sem vísað er til hefur formlega verið endurútgefinn (`endurútgáfa`) undir nýju númeri. -/
  | reissuedAct    (target : Act) (successor : Option String)
  /-- Tvö ákvæði í sama gerningi hafa sömu stöðluðu slóð. -/
  | duplicatePath  (a : Act) (path : String)
  /-- Tvö ákvæði í sama gerningi hafa sömu prentuðu merkingu (t.d. tvær `17. gr.`). -/
  | duplicateLabel (a : Act) (printed : String)
  /-- Svigar standast ekki á samkvæmt `parensUnbalancedIs` á nákvæmum stafalista `cs`. -/
  | parens         (cs : List Char)
  /-- Staðfesting utan kjarna (túlkun, dómsniðurstaða, ritstjórnarathugasemd, túlkun lesin úr texta). Telst aldrei sönnuð. -/
  | attested       (b : Basis) (att : Attestation b)
  deriving Repr

/-- Nákvæm formgerðar-`Claim` sem hver smiður `Evidence`, sannreynanlegur í kjarnanum, styður. -/
def Evidence.toClaim : Evidence → Option Claim
  | .missingSub a p       => some (.missingSub a p)
  | .repealedTarget a p   => some (.repealedAt a p)
  | .notInIndex idx k     => some (.actAbsent idx k)
  | .reissuedAct a s      => some (.reissuedTarget a s)
  | .duplicatePath a p    => some (.duplicatePath a p)
  | .duplicateLabel a l   => some (.duplicateLabel a l)
  | .parens cs            => some (.unbalancedParen (String.ofList cs))
  | .attested _ _         => none

/-- Bindur sérhverja `FaultKind` stranglega við þær tegundir `Evidence` sem geta staðfest hana. -/
def FaultKind.accepts : FaultKind → Evidence → Bool
  | .danglingAct,            .notInIndex _ _      => true
  | .danglingArticle,        .missingSub _ p      => p != ""
  | .danglingSubdivision,    .missingSub _ p      => p != ""
  | .refToRepealedAct,       .repealedTarget _ p  => p == ""
  | .refToRepealedProvision, .repealedTarget _ p  => p != ""
  | .refToReissuedAct,       .reissuedAct _ _     => true
  | .heimildMissingTarget,   .repealedTarget _ _  => true
  | .heimildMissingTarget,   .missingSub _ _      => true
  | .heimildMissingTarget,   .notInIndex _ _      => true
  | .duplicateDesignation,   .duplicatePath _ _   => true
  | .duplicateDesignation,   .duplicateLabel _ _  => true
  | .unbalancedParens,       .parens _            => true
  | _,                       .attested _ _        => true
  | _,                       _                    => false

/-- Athugun á sönnunarvitninu sem kjarninn getur reiknað (þ.m.t. nákvæm binding tilvitnunar fyrir `.parens`). -/
def Evidence.check (words : String) : Evidence → Bool
  | .missingSub a p       => !a.has p
  | .repealedTarget a p   => a.isRepealedAt p
  | .notInIndex idx k     => idx.ok && idx.shards.all (fun s => !s.keys.contains k)
  | .reissuedAct a s      => a.status == .reissued s
  | .duplicatePath a p    => decide (a.countPath p ≥ 2)
  | .duplicateLabel a l   => decide (a.countPrinted l ≥ 2)
  | .parens cs            => words == String.ofList cs && parensUnbalancedIs cs
  | .attested _ att       => att.sourceQuote != "" && att.claimDesc != ""

/-- Satt þá og því aðeins að sönnunargögnin séu formgerðar- eða textasönnun í kjarna Lean (aldrei satt fyrir `attested`). -/
def Evidence.isProved : Evidence → Bool
  | .attested _ _ => false
  | _             => true

structure Fault where
  id               : String
  kind             : FaultKind
  families         : List Family
  bindingness      : Bindingness
  outcome          : Outcome
  site             : Loc
  words            : String
  evidence         : Evidence
  icelandicSummary : String
  deriving Repr

/-- Villuskráning er vel mótuð þá og því aðeins að:
    1. tilvísandi staðsetning hennar sé til (`site.valid`),
    2. orðrétt tilvitnuð orð hennar séu ekki tóm (`words != ""`),
    3. `kind` hennar samrýmist `evidence` (`kind.accepts evidence`),
    4. sönnunarvitni hennar standist athugun (`evidence.check words`), og
    5. `outcome == .proved` sé aðeins leyft þegar `evidence.isProved == true`. -/
def Fault.ok (f : Fault) : Bool :=
  f.site.valid &&
  f.words != "" &&
  f.kind.accepts f.evidence &&
  f.evidence.check f.words &&
  (f.outcome != .proved || f.evidence.isProved)

/-- Leiðir raunverulegan `Proved c`-lið í kjarnanum af sérhverju yfirförnu formgerðarvitni `Evidence`. -/
def Evidence.toProved (words : String) (e : Evidence) (c : Claim)
    (hc : e.toClaim = some c) (hok : e.check words = true) : Proved c :=
  match e, hc, hok with
  | .missingSub a p, hc, hok =>
      by cases hc; simp only [Evidence.check, Bool.not_eq_true'] at hok; exact ⟨.missingSub a p hok⟩
  | .repealedTarget a p, hc, hok =>
      by cases hc; exact ⟨.repealedAt a p hok⟩
  | .notInIndex idx k, hc, hok =>
      by
        cases hc
        simp only [Evidence.check, Bool.and_eq_true] at hok
        exact ⟨.actAbsentAll idx k hok.1 hok.2⟩
  | .reissuedAct a s, hc, hok =>
      by
        cases hc
        simp only [Evidence.check, beq_iff_eq] at hok
        exact ⟨.reissued a s hok⟩
  | .duplicatePath a p, hc, hok =>
      by cases hc; exact ⟨.duplicatePath a p hok⟩
  | .duplicateLabel a l, hc, hok =>
      by cases hc; exact ⟨.duplicateLbl a l hok⟩
  | .parens cs, hc, hok =>
      by
        cases hc
        simp only [Evidence.check, Bool.and_eq_true] at hok
        exact ⟨.parens (String.ofList cs) cs rfl hok.2⟩
  | .attested _ _, hc, _ => by cases hc

end IsLaw
