import IsLaw.Kernel.Basic
import IsLaw.Kernel.Epistemic
import IsLaw.Generated.Laws.S01
import IsLaw.Generated.Laws.S07
import IsLaw.Generated.Laws.S09
import IsLaw.Generated.Laws.S13
import IsLaw.Generated.Laws.S14
import IsLaw.Generated.Laws.S15

/-!
# IsLaw.Logic.AdminProcedure — Keyranlegt líkan af kæruleiðum í íslenskum stjórnsýslurétti, þvert á lög

Gengur lengra en formgerðarathugun tengsla og felur í sér **keyranlega rökleiðslu þvert á lög** um sex
íslenska lagabálka í gildi í festu skyndimyndinni af Lagasafni 158a:
1. **Stjórnarskrá lýðveldisins Íslands nr. 33/1944** (60. gr.: dómstólar skera úr ágreiningi um embættistakmörk yfirvalda;
   70. gr.: réttlát málsmeðferð fyrir óháðum dómstóli).
2. **Stjórnsýslulög nr. 37/1993** (*lex generalis*: 26. gr. almenn kæruheimild,
   27. gr. almennur þriggja mánaða (90 daga) kærufrestur, 28. gr. afsakanleg síðbúin kæra með
   ströngu hámarki, einu ári (365 dögum)).
3. **Upplýsingalög nr. 140/2012** (*lex specialis*: 20. gr. kæra til úrskurðarnefndar um
   upplýsingamál, endanleg á stjórnsýslustigi; 22. gr. 30 daga frestur).
4. **Lög nr. 90/2018, um persónuvernd og vinnslu persónuupplýsinga** (*lex specialis*: 38. gr. sjálfstætt stjórnvald, ákvörðunum verður ekki
   skotið til æðra stjórnvalds, beinn aðgangur að dómstólum).
5. **Lög um mannvirki nr. 160/2010 og lög um úrskurðarnefnd umhverfis- og auðlindamála nr. 130/2011**
   (*lex specialis í tveimur skrefum milli laga*: 59. gr. laga nr. 160/2010 vísar til úrskurðarnefndarinnar og um
   frest og málsmeðferð til 4. gr. laga nr. 130/2011 [einn mánuður, 30 dagar] og 6. gr. sömu laga [endanlegt á stjórnsýslustigi]).
6. **Lög um umboðsmann Alþingis nr. 85/1997** (3. gr. undanskilur Alþingi og dómstóla; 6. gr.
   eins árs (365 daga) frestur til að bera fram kvörtun og skylda til að tæma tiltækar kæruleiðir innan stjórnsýslunnar).

Þekkingarfræðileg mörk: kjarni Lean sannar (a) að sérhver `Loc` í lögum sem reglukerfið vísar til sé
`.inForce` í Lagasafni 158a, og (b) að sérhver almenn (`∀`) setning þvert á lög gildi um
formfærða reglukerfið. Hvort líkanið endurspegli íslenskan rétt með réttum hætti sannreynir kjarninn ekki;
reglutaflan er merkt `Basis.extracted` (túlkun lesin úr lagatexta).
-/

namespace IsLaw.Logic.AdminProcedure
open IsLaw

/-! ## Akkeri í gildandi lögum (`Loc`-vitni í Lagasafni 158a) -/

def locStjskr60   : Loc := ⟨IsLaw.Generated.Laws.S01.act_IS_A_1944_0033, "G60", some 143⟩
def locStjskr70   : Loc := ⟨IsLaw.Generated.Laws.S01.act_IS_A_1944_0033, "G70", some 176⟩
def locSsl26      : Loc := ⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0037, "G26", some 83⟩
def locSsl27      : Loc := ⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0037, "G27", some 86⟩
def locSsl28      : Loc := ⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0037, "G28", some 93⟩
def locUmb3       : Loc := ⟨IsLaw.Generated.Laws.S09.act_IS_A_1997_0085, "G3",  some 8⟩
def locUmb6       : Loc := ⟨IsLaw.Generated.Laws.S09.act_IS_A_1997_0085, "G6",  some 19⟩
def locMannv59    : Loc := ⟨IsLaw.Generated.Laws.S13.act_IS_A_2010_0160, "G59", some 214⟩
def locUua4       : Loc := ⟨IsLaw.Generated.Laws.S14.act_IS_A_2011_0130, "G4",  some 3⟩
def locUua6       : Loc := ⟨IsLaw.Generated.Laws.S14.act_IS_A_2011_0130, "G6",  some 5⟩
def locUpp20      : Loc := ⟨IsLaw.Generated.Laws.S14.act_IS_A_2012_0140, "G20", some 80⟩
def locUpp22      : Loc := ⟨IsLaw.Generated.Laws.S14.act_IS_A_2012_0140, "G22", some 88⟩
def locPv38       : Loc := ⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G38", some 133⟩

def allRuleLocs : List Loc :=
  [ locStjskr60, locStjskr70, locSsl26, locSsl27, locSsl28,
    locUmb3, locUmb6, locMannv59, locUua4, locUua6, locUpp20, locUpp22, locPv38 ]

/-- Kjarnasönnun: allar 13 `Loc` í lögum og stjórnarskrá sem þetta reglukerfi byggir á eru `.live`. -/
theorem all_rule_locs_in_force : allRuleLocs.all Loc.inForce = true := by
  decide +kernel

/-! ## Keyranleg tög sviða og ákvörðunarreglur þvert á lög -/

/-- Fjögur svið stjórnvaldsákvarðana sem formfærðu íslensku lögin ná til. -/
inductive AdminDomain where
  | generalAdmin     -- Almenn ákvörðun ríkis eða sveitarfélags samkvæmt stjórnsýslulögum nr. 37/1993
  | infoAccess       -- Synjun um aðgang að gögnum samkvæmt upplýsingalögum nr. 140/2012
  | dataProtection   -- Úrskurður Persónuverndar samkvæmt persónuverndarlögum nr. 90/2018
  | buildingPermit   -- Stjórnvaldsákvörðun samkvæmt mannvirkjalögum nr. 160/2010 -> úrskurðarnefnd umhverfis- og auðlindamála (lög nr. 130/2011)
  deriving DecidableEq, Repr, Inhabited

/-- Flokkur opinberra aðila með tilliti til starfssviðs umboðsmanns Alþingis samkvæmt 3. gr. laga nr. 85/1997. -/
inductive PublicBody where
  | ministryOrAgency
  | municipality
  | althingi
  | court
  deriving DecidableEq, Repr, Inhabited

/-- Vettvangur stjórnsýslukæru eða endurskoðunar dómstóla. -/
inductive Forum where
  | higherAuthority     -- æðra stjórnvald (26. gr. laga nr. 37/1993)
  | infoCommittee       -- úrskurðarnefnd um upplýsingamál (20. gr. laga nr. 140/2012)
  | envResourceBoard    -- úrskurðarnefnd umhverfis- og auðlindamála (59. gr. laga nr. 160/2010 -> lög nr. 130/2011)
  | districtCourt       -- almennir dómstólar (60. og 70. gr. stjórnarskrárinnar)
  deriving DecidableEq, Repr, Inhabited

/-- Lögbundin kæruleið fyrir eitt svið stjórnsýslunnar. -/
structure AppealRule where
  domain          : AdminDomain
  adminAppealTo   : Option Forum   -- `none` þegar ákvörðun er þegar endanleg á stjórnsýslustigi
  deadlineDays    : Option Nat     -- Lögbundinn `kærufrestur` í dögum (30 = 1 mánuður; 90 = 3 mánuðir)
  suspensive      : Bool           -- Frestar kæra/málshöfðun sjálfkrafa réttaráhrifum?
  overridesSsl26  : Bool           -- *Lex specialis* sem víkur frá 26. gr. laga nr. 37/1993
  overridesSsl27  : Bool           -- *Lex specialis* sem víkur frá 27. gr. laga nr. 37/1993 (sjálfgefið 90 dagar)
  authorityLocs   : List Loc
  basis           : Basis := .extracted
  deriving DecidableEq, Repr

/-- Keyranleg reglutafla þvert á lög, byggð beint á lögunum sex í Lagasafni 158a. -/
def appealRule : AdminDomain → AppealRule
  | .generalAdmin =>
      { domain := .generalAdmin
        adminAppealTo := some .higherAuthority
        deadlineDays := some 90              -- 27. gr. laga nr. 37/1993: 3 mánuðir
        suspensive := false
        overridesSsl26 := false
        overridesSsl27 := false
        authorityLocs := [locSsl26, locSsl27, locSsl28, locStjskr60] }
  | .infoAccess =>
      { domain := .infoAccess
        adminAppealTo := some .infoCommittee -- 20. gr. laga nr. 140/2012
        deadlineDays := some 30              -- 22. gr. laga nr. 140/2012: 30 dagar
        suspensive := false
        overridesSsl26 := true
        overridesSsl27 := true
        authorityLocs := [locUpp20, locUpp22, locSsl26, locSsl27, locStjskr60] }
  | .dataProtection =>
      { domain := .dataProtection
        adminAppealTo := none                -- 38. gr. laga nr. 90/2018: endanlegt á stjórnsýslustigi
        deadlineDays := none
        suspensive := false
        overridesSsl26 := true
        overridesSsl27 := true
        authorityLocs := [locPv38, locSsl26, locStjskr60, locStjskr70] }
  | .buildingPermit =>
      { domain := .buildingPermit
        adminAppealTo := some .envResourceBoard -- 59. gr. laga nr. 160/2010 -> 4. og 6. gr. laga nr. 130/2011
        deadlineDays := some 30                 -- 4. gr. laga nr. 130/2011: einn mánuður (30 dagar)
        suspensive := false                     -- 5. gr. laga nr. 130/2011: frestar ekki réttaráhrifum að meginreglu
        overridesSsl26 := true
        overridesSsl27 := true
        authorityLocs := [locMannv59, locUua4, locUua6, locSsl26, locSsl27, locStjskr60] }

/-- Almennur lögbundinn kærufrestur samkvæmt 27. gr. stjórnsýslulaga nr. 37/1993 (3 mánuðir, í líkaninu 90 dagar). -/
def generalDeadlineDays : Nat := 90

/-- Ytra lögbundið hámark síðbúinna kæra (2. mgr. 28. gr. laga nr. 37/1993) og kvartana til umboðsmanns
    Alþingis (2. mgr. 6. gr. laga nr. 85/1997): eitt ár, í líkaninu 365 dagar. -/
def oneYearHardCapDays : Nat := 365

/-- Er kæruleið innan stjórnsýslunnar tiltæk á þessu sviði áður en leitað er til dómstóla? -/
def hasAdminAppeal (d : AdminDomain) : Bool :=
  (appealRule d).adminAppealTo.isSome

/-- Lágmarksréttur til endurskoðunar dómstóla samkvæmt 60. gr. stjórnarskrárinnar — ávallt tiltækur til að
    skera úr um embættistakmörk yfirvalda. -/
def judicialReviewAvailable (_ : AdminDomain) : Bool := true

/-- Röðuð keðja réttarúrræða frá upphaflegri stjórnvaldsákvörðun til dómstóla (`60. gr. stjskr.`). -/
def remedyChain (d : AdminDomain) : List Forum :=
  match (appealRule d).adminAppealTo with
  | some f => [f, .districtCourt]
  | none   => [.districtCourt]

/-- Er stjórnsýslukæra borin fram í tæka tíð á degi `daysSinceNotice` samkvæmt virkum lögbundnum fresti
    (þ.m.t. undantekning 28. gr. laga nr. 37/1993 vegna afsakanlegs dráttar, með ströngu hámarki við 365 daga)? -/
def adminAppealAdmissible (d : AdminDomain) (daysSinceNotice : Nat) (excusableDelay : Bool) : Bool :=
  match (appealRule d).deadlineDays with
  | none => false
  | some lim =>
      if daysSinceNotice ≤ lim then true
      else excusableDelay && decide (daysSinceNotice ≤ oneYearHardCapDays)

/-- Greinir **frestgildru sérlaga (lex specialis)**: kæra borin fram á degi `daysSinceNotice` væri
    innan frests samkvæmt almennu reglunni í 27. gr. stjórnsýslulaga nr. 37/1993 (≤ 90 dagar) en er of seint fram komin
    samkvæmt styttri fresti sérlaga (t.d. 22. gr. laga nr. 140/2012 eða 59. gr. laga nr. 160/2010 → 4. gr. laga nr. 130/2011). -/
def isLexSpecialisDeadlineTrap (d : AdminDomain) (daysSinceNotice : Nat) : Bool :=
  decide (daysSinceNotice ≤ generalDeadlineDays) &&
  !(adminAppealAdmissible d daysSinceNotice false) &&
  hasAdminAppeal d

/-- Fellur `b` undir starfssvið umboðsmanns Alþingis (3. gr. laga nr. 85/1997)? -/
def ombudsmanCoversBody : PublicBody → Bool
  | .ministryOrAgency => true
  | .municipality     => true
  | .althingi         => false  -- a-liður 4. mgr. 3. gr. laga nr. 85/1997
  | .court            => false  -- b-liður 4. mgr. 3. gr. laga nr. 85/1997

/-- Er kvörtun til umboðsmanns Alþingis tæk samkvæmt 6. gr. laga nr. 85/1997?
    Krefst þess (1) að tiltækar kæruleiðir innan stjórnsýslunnar hafi verið tæmdar (3. mgr. 6. gr.) og
    (2) að kvörtun sé borin fram innan eins árs (2. mgr. 6. gr.) frá endanlegri stjórnvaldsákvörðun eða úrskurði. -/
def ombudsmanAdmissible (d : AdminDomain) (adminAppealExhausted : Bool) (daysSinceFinal : Nat) : Bool :=
  let exhaustedOk := if hasAdminAppeal d then adminAppealExhausted else true
  exhaustedOk && decide (daysSinceFinal ≤ oneYearHardCapDays)

/-! ## Almennar setningar þvert á lög, sannaðar í kjarna Lean 4 -/

/-- **Setning 1 (Lágmarksréttur til endurskoðunar dómstóla — 60. gr. stjórnarskrárinnar)**:
    Á sérhverju sviði stjórnsýslunnar, jafnvel þegar sérlög kveða á um að ákvarðanir séu
    endanlegar á stjórnsýslustigi (38. gr. laga nr. 90/2018, 20. gr. laga nr. 140/2012, 6. gr. laga nr. 130/2011),
    stendur endurskoðun almennra dómstóla opin og lýkur keðju réttarúrræða. -/
theorem judicial_review_floor (d : AdminDomain) :
    judicialReviewAvailable d = true ∧ (remedyChain d).getLast? = some .districtCourt := by
  cases d <;> decide +kernel

/-- **Setning 2 (Takmarkaðar keðjur réttarúrræða án hringja)**:
    Sérhver keðja réttarúrræða í stjórnsýslu er af lengd 1 eða 2 (í mesta lagi eitt kærustig innan
    stjórnsýslunnar, síðan almennir dómstólar) — engar hringrásir eða ótakmarkaðar kærulykkjur. -/
theorem remedy_chain_bounded (d : AdminDomain) :
    1 ≤ (remedyChain d).length ∧ (remedyChain d).length ≤ 2 := by
  cases d <;> decide +kernel

/-- **Setning 3 (Frestgildra sérlaga — 27. gr. laga nr. 37/1993 gagnvart 22. gr. laga nr. 140/2012 og 59. gr. laga nr. 160/2010 → 4. gr. laga nr. 130/2011)**:
    Fyrir sérhvern dag `t` þar sem `30 < t ≤ 90` leiðir kæra á sviðinu `infoAccess` eða `buildingPermit`
    til frestgildru sérlaga: kæran er innan frests samkvæmt almennu reglunni í stjórnsýslulögum en of seint
    fram komin samkvæmt sérlögunum. -/
theorem lex_specialis_deadline_trap_window (t : Nat) (h1 : 30 < t) (h2 : t ≤ 90) :
    isLexSpecialisDeadlineTrap .infoAccess t = true ∧
    isLexSpecialisDeadlineTrap .buildingPermit t = true ∧
    isLexSpecialisDeadlineTrap .generalAdmin t = false := by
  have hnotle : ¬ (t ≤ 30) := Nat.not_le_of_gt h1
  simp [isLexSpecialisDeadlineTrap, adminAppealAdmissible, appealRule, hasAdminAppeal,
        generalDeadlineDays, h2, hnotle]

/-- **Setning 4 (Fortakslaust eins árs hámark síðbúinna kæra — 2. mgr. 28. gr. laga nr. 37/1993)**:
    Á sérhverju sviði og fyrir sérhvert `t > 365` er stjórnsýslukæra ótvírætt ótæk, jafnvel þótt
    dráttur væri að öðru leyti afsakanlegur (`excusableDelay = true`). -/
theorem late_appeal_hard_cap (d : AdminDomain) (t : Nat) (h : 365 < t) (exc : Bool) :
    adminAppealAdmissible d t exc = false := by
  have h365 : ¬ (t ≤ 365) := Nat.not_le_of_gt h
  have h90  : ¬ (t ≤ 90)  := by omega
  have h30  : ¬ (t ≤ 30)  := by omega
  cases d <;> simp [adminAppealAdmissible, appealRule, oneYearHardCapDays, h365, h90, h30]

/-- **Setning 5 (Endanleiki ákvarðana Persónuverndar á stjórnsýslustigi og tafarlaus tæming — 38. gr. laga nr. 90/2018 ↔ 6. gr. laga nr. 85/1997)**:
    Þar sem 38. gr. laga nr. 90/2018 útilokar kæru til ráðuneytis getur borgari kvartað til
    umboðsmanns Alþingis þegar í stað (án stjórnsýslukæru) innan 365 daga, en á sviðunum
    `generalAdmin`, `infoAccess` og `buildingPermit` er áskilið í líkaninu að kæruleiðir innan
    stjórnsýslunnar séu fyrst tæmdar (3. mgr. 6. gr. laga nr. 85/1997). -/
theorem ombudsman_exhaustion_split (t : Nat) (ht : t ≤ 365) :
    ombudsmanAdmissible .dataProtection false t = true ∧
    ombudsmanAdmissible .generalAdmin false t = false ∧
    ombudsmanAdmissible .infoAccess false t = false ∧
    ombudsmanAdmissible .buildingPermit false t = false := by
  simp [ombudsmanAdmissible, hasAdminAppeal, appealRule, oneYearHardCapDays, ht]

/-- **Setning 6 (Almennt tæmingarskilyrði — 3. mgr. 6. gr. laga nr. 85/1997)**:
    Á sérhverju sviði þar sem stjórnsýslukæra er tiltæk er kvörtun til umboðsmanns Alþingis,
    án þess að kæruleiðir hafi verið tæmdar, ótæk óháð því hve fljótt hún er borin fram. -/
theorem ombudsman_requires_exhaustion (d : AdminDomain) (t : Nat)
    (h : hasAdminAppeal d = true) :
    ombudsmanAdmissible d false t = false := by
  simp [ombudsmanAdmissible, h]

/-- **Setning 7 (Útilokun á grundvelli þrígreiningar ríkisvaldsins — 3. gr. laga nr. 85/1997)**:
    Umboðsmaður Alþingis hefur eftirlit með stjórnsýslu ríkis og sveitarfélaga, aldrei með Alþingi eða dómstólum. -/
theorem ombudsman_separation_of_powers :
    ombudsmanCoversBody .ministryOrAgency = true ∧
    ombudsmanCoversBody .municipality = true ∧
    ombudsmanCoversBody .althingi = false ∧
    ombudsmanCoversBody .court = false := by
  decide +kernel

/-- **Setning 8 (Sérhver færsla í reglutöflunni vísar aðeins til ákvæða í gildi í Lagasafni 158a)**: -/
theorem all_appeal_rules_live_locs :
    ([AdminDomain.generalAdmin, .infoAccess, .dataProtection, .buildingPermit].all
      (fun d => (appealRule d).authorityLocs.all Loc.inForce)) = true := by
  decide +kernel

end IsLaw.Logic.AdminProcedure
