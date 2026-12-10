import IsLaw.Kernel.Basic
import IsLaw.Kernel.Index
import IsLaw.Kernel.Words

/-!
# IsLaw.Kernel.Epistemic — Kyrrstæð aðgreining sannana og staðfestinga í tagkerfinu

Þessi eining framfylgir ströngum þekkingarfræðilegum mörkum:
1. `Proved c` er aðeins hægt að smíða úr lokuðu þrepuðu tagi `Cert c`
   (festir gerningar, keðjaðir vísar, nákvæmir listar Unicode-stafa).
2. `Attestation b` skráir heimildir utan kjarna (ritstjórnarneðanmálsgreinar Lagasafns, dóma Hæstaréttar /
   MDE, álit umboðsmanns Alþingis, túlkanir lesnar úr texta, handvirkar leiðréttingar, ljóslesinn texta).
3. **Engin umbreyting** er til frá `Attestation` yfir í `Proved` eða `Cert`. Ef `Attestation` er notuð
   þar sem krafist er `Proved` veldur það tagvillu í Lean.
4. `Proved.sound` sannar að sérhvert yfirfarið vottorð leiðir af sér nákvæma formlega merkingu sína, `Claim.Holds`.
-/

namespace IsLaw

/-- Grundvellir sönnunargagna utan kjarna. Gildi merkt með `Basis` geta aldrei smíðað `Cert` eða `Proved`. -/
inductive Basis where
  | officialEditorial   -- Neðanmálsgreinar Lagasafns `[...]`, leiðrétting í Stjórnartíðindum, forsetaúrskurður
  | courtHolding        -- Bindandi forsendur dóma Hæstaréttar / Landsréttar (ákvæði vikið til hliðar í tilteknu máli)
  | echrRuling          -- Dómur MDE (leiðbeinandi en ekki bindandi að landsrétti, sbr. lög nr. 62/1994)
  | ombudsmanOpinion    -- Álit umboðsmanns Alþingis / ábending um meinbugi (ekki bindandi)
  | corroborated    -- Staðfest túlkun
  | extracted             -- Túlkun lesin úr texta ákvæðis
  | manualOverride      -- Handvirk leiðrétting
  | ocrTranscript       -- Ljóslesinn texti (OCR) án sérstakrar staðfestingar gegn mynd
  deriving DecidableEq, Repr, Inhabited

/-- Bindandi áhrif að lögum; óháð niðurstöðu sannprófunar. -/
inductive Bindingness where
  | authenticGazette    -- Stjórnartíðindi, A-, B- og C-deild
  | editorialComp       -- Lagasafn / Reglugerðasafn
  | bindingJudicial     -- Hæstiréttur / Landsréttur
  | persuasive          -- MDE / EFTA-dómstóllinn
  | nonBinding          -- Umboðsmaður Alþingis, leiðbeiningar, túlkanir
  deriving DecidableEq, Repr, Inhabited

/-- Ás niðurstöðu sannprófunar; óháður gerð fullyrðingar, uppruna og bindandi áhrifum. -/
inductive Outcome where
  | proved              -- studd `Proved`-lið sem sannaður er í kjarna Lean
  | mechanical          -- samsvörun reiknuð utan kjarnans, ekki sönnuð í honum
  | attested            -- staðfest með tilvitnaðri opinberri heimild eða dómsúrlausn
  | disputed            -- tvær tilgreindar, bindandi heimildir stangast beinlínis á
  | indeterminate       -- ófullkomið yfirákvæði, óljós framsetning eða þekju vantar
  deriving DecidableEq, Repr, Inhabited

/-- Lokað mál formlegra fullyrðinga sem kjarni Lean 4 getur sett fram og sannreynt. -/
inductive Claim where
  | refResolves     (r : Ref)
  | missingSub      (target : Act) (path : String)
  | repealedAt      (target : Act) (path : String)
  | inactiveTarget  (target : Act) (path : String)
  | reissuedTarget  (target : Act) (successor : Option String)
  | actAbsent       (idx : CorpusIndex) (actKey : Nat)
  | duplicatePath   (a : Act) (path : String)
  | duplicateLabel  (a : Act) (printed : String)
  | unbalancedParen (words : String)
  | quotePresent    (needle haystack : String)
  deriving Repr

/-- Nákvæm formleg merking hverrar `Claim` (án duldra forsendna eða staðgengla). -/
def Claim.Holds : Claim → Prop
  | .refResolves r       => r.src.act.has r.src.path = true ∧ r.dst.act.live r.dst.path = true
  | .missingSub a p      => a.has p = false
  | .repealedAt a p      => a.isRepealedAt p = true
  | .inactiveTarget a p  => a.has p = true ∧ a.live p = false
  | .reissuedTarget a s  => a.status = .reissued s
  | .actAbsent idx k     => idx.ok = true ∧ ∀ s ∈ idx.shards, !s.keys.contains k = true
  | .duplicatePath a p   => a.countPath p ≥ 2
  | .duplicateLabel a l  => a.countPrinted l ≥ 2
  | .unbalancedParen w   => parensUnbalancedIs w.toList = true
  | .quotePresent n h    => occurs n.toList h.toList = true

/-- Lokað þrepað tag (e. *inductive type*) vottorða sem kjarninn getur sannreynt.
    Athugið: enginn smiður tekur við `Basis` eða `Attestation`. -/
inductive Cert : Claim → Type where
  | refOk         (r : Ref) (h : r.ok = true) : Cert (.refResolves r)
  | missingSub    (a : Act) (p : String) (h : a.has p = false) : Cert (.missingSub a p)
  | repealedAt    (a : Act) (p : String) (h : a.isRepealedAt p = true) : Cert (.repealedAt a p)
  | inactive      (a : Act) (p : String) (h1 : a.has p = true) (h2 : a.live p = false) :
      Cert (.inactiveTarget a p)
  | reissued      (a : Act) (s : Option String) (h : a.status = .reissued s) :
      Cert (.reissuedTarget a s)
  | actAbsentAll  (idx : CorpusIndex) (actKey : Nat)
      (hok : idx.ok = true)
      (hnone : idx.shards.all (fun s => !s.keys.contains actKey) = true) :
      Cert (.actAbsent idx actKey)
  | duplicatePath (a : Act) (p : String) (h : decide (a.countPath p ≥ 2) = true) :
      Cert (.duplicatePath a p)
  | duplicateLbl  (a : Act) (l : String) (h : decide (a.countPrinted l ≥ 2) = true) :
      Cert (.duplicateLabel a l)
  | parens        (w : String) (cs : List Char)
      (hbind : w = String.ofList cs) (hbad : parensUnbalancedIs cs = true) :
      Cert (.unbalancedParen w)
  | quote         (n h : String) (ncs hcs : List Char)
      (hn : n = String.ofList ncs) (hh : h = String.ofList hcs)
      (hocc : occurs ncs hcs = true) :
      Cert (.quotePresent n h)

/-- Sérhvert vottorð sannar nákvæma `Claim.Holds`-staðhæfingu sína í kjarna Lean. -/
theorem Cert.sound {c : Claim} (cert : Cert c) : c.Holds := by
  cases cert with
  | refOk r h => exact Ref.ok_sound h
  | missingSub a p h => exact h
  | repealedAt a p h => exact h
  | inactive a p h1 h2 => exact ⟨h1, h2⟩
  | reissued a s h => exact h
  | actAbsentAll idx code hok hnone =>
      refine ⟨hok, ?_⟩
      intro s hs
      simp only [List.all_eq_true] at hnone
      exact hnone s hs
  | duplicatePath a p h =>
      unfold Claim.Holds
      exact of_decide_eq_true h
  | duplicateLbl a l h =>
      unfold Claim.Holds
      exact of_decide_eq_true h
  | parens w cs hbind hbad =>
      subst hbind
      simp only [Claim.Holds, String.toList_ofList]
      exact hbad
  | quote n h ncs hcs hn hh hocc =>
      subst hn; subst hh
      simp only [Claim.Holds, String.toList_ofList]
      exact hocc

/-- Opinber niðurstaða sem sönnuð er í kjarnanum. Er ekki hægt að smíða úr neinni `Attestation`. -/
structure Proved (c : Claim) where
  cert : Cert c

theorem Proved.sound {c : Claim} (p : Proved c) : c.Holds :=
  Cert.sound p.cert

/-- Staðfesting utan kjarna (túlkun, dómsniðurstaða, ritstjórnarathugasemd, túlkun lesin úr texta, leiðrétting, OCR).
    Tagið er stranglega aðskilið frá `Proved`; ekkert umbreytingarfall er til. -/
structure Attestation (b : Basis) where
  bindingness : Bindingness
  claimDesc   : String
  sourceQuote : String
  sourceRef   : String
  note        : String
  deriving DecidableEq, Repr, Inhabited

end IsLaw
