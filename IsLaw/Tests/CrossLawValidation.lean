import IsLaw.Kernel.Fault
import IsLaw.Kernel.Hierarchy
import IsLaw.Generated.Laws.S01
import IsLaw.Generated.Laws.S06
import IsLaw.Generated.Laws.S07
import IsLaw.Generated.Laws.S11
import IsLaw.Generated.Laws.S12
import IsLaw.Generated.Laws.S13
import IsLaw.Generated.Laws.S14
import IsLaw.Generated.Laws.S15
import IsLaw.Generated.Laws.S16

/-!
# IsLaw.Tests.CrossLawValidation — Vottorð um tilvísanir milli laga

Gerir sannreyndar tilvísunarvillur milli laga á greinastigi og helstu tengsl milli lagabálka
sem greind hafa verið í safninu að fullgildum **kjarnasönnunum
í Lean 4** á þeim hlutum Lagasafns 158a sem formfærðir eru í Lean:

1. **Fjórar tilvísunarvillur milli laga, til greina sem ekki eru til eða eru brottfallnar, vottaðar í kjarnanum (`Fault.ok = true` + `Evidence.toProved`)**:
   - **49. gr. laga nr. 90/2003 um tekjuskatt → 84. gr. b laga nr. 161/2002 um fjármálafyrirtæki, sem er ekki til**
   - **48. gr. laga nr. 90/2003 um tekjuskatt → 5. gr. laga nr. 38/1990 um stjórn fiskveiða, sem er ekki til** (lögin voru endurútgefin sem lög nr. 116/2006)
   - **15. gr. b laga nr. 116/2006 um stjórn fiskveiða → brottfallin 9. gr. jarðalaga, nr. 81/2004**
   - **20. gr. laga nr. 17/2013 um útgáfu og meðferð rafeyris → brottfallin 17. gr. laga nr. 161/2002 um fjármálafyrirtæki**
2. **Fimm tengsl við miðlæg lög, sannreynd í kjarnanum (`HierarchyEdge.ok = true`)**, sem tengja
   stjórnarskrána og helstu miðlægu lagabálka Íslands (nr. 33/1944, 19/1940, 37/1993, 90/2018 og 21/1991) við
   gildandi lög sem á þeim byggja (nr. 112/2021, 80/2016, 138/2011, 101/2010 og 50/1988).
3. **Almennar setningar um fjarveru og brottfall (`∀ p ∈ act.provisions`)**, sannaðar beint í kjarna Lean.
-/

namespace IsLaw.Tests.CrossLawValidation
open IsLaw

open IsLaw.Generated.Laws.S01 (act_IS_A_1940_0019 act_IS_A_1944_0033)
open IsLaw.Generated.Laws.S06 (act_IS_A_1988_0050 act_IS_A_1990_0038)
open IsLaw.Generated.Laws.S07 (act_IS_A_1991_0021 act_IS_A_1993_0037)
open IsLaw.Generated.Laws.S11 (act_IS_A_2002_0161 act_IS_A_2003_0090 act_IS_A_2004_0081)
open IsLaw.Generated.Laws.S12 (act_IS_A_2006_0116)
open IsLaw.Generated.Laws.S13 (act_IS_A_2010_0101)
open IsLaw.Generated.Laws.S14 (act_IS_A_2011_0138 act_IS_A_2013_0017)
open IsLaw.Generated.Laws.S15 (act_IS_A_2016_0080 act_IS_A_2018_0090)
open IsLaw.Generated.Laws.S16 (act_IS_A_2021_0112)

/-! ## 1. Tilvísunarvillur milli laga, vottaðar í kjarnanum -/

def f_cross_90_2003_G49_161_2002_G84B : Fault :=
  { id               := "xlaw_2003_0090_G49_2002_0161_G84B"
    kind             := .danglingArticle
    families         := [.reference, .outdated]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_A_2003_0090, "G49", some 165⟩
    words            := "skv. 84. gr. b laga um fjármálafyrirtæki, nr. 161/2002"
    evidence         := .missingSub act_IS_A_2002_0161 "G84B"
    icelandicSummary := "49. gr. laga nr. 90/2003 um tekjuskatt vísar til 84. gr. b laga nr. 161/2002 um fjármálafyrirtæki, en 84. gr. b er ekki til í Lagasafni 158a." }

def f_cross_90_2003_G48_38_1990_G5 : Fault :=
  { id               := "xlaw_2003_0090_G48_1990_0038_G5"
    kind             := .danglingArticle
    families         := [.reference, .outdated]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_A_2003_0090, "G48", some 161⟩
    words            := "skv. 5. gr. laga nr. 38/1990"
    evidence         := .missingSub act_IS_A_1990_0038 "G5"
    icelandicSummary := "48. gr. laga nr. 90/2003 um tekjuskatt vísar til 5. gr. laga nr. 38/1990 um stjórn fiskveiða, sem endurútgefin voru sem lög nr. 116/2006; 5. gr. er ekki til í lögum nr. 38/1990 í Lagasafni 158a." }

def f_cross_116_2006_G15B_81_2004_G9 : Fault :=
  { id               := "xlaw_2006_0116_G15B_2004_0081_G9"
    kind             := .refToRepealedProvision
    families         := [.reference, .outdated]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_A_2006_0116, "G15B", some 20⟩
    words            := "skv. 1. mgr. 9. gr. jarðalaga, nr. 81/2004"
    evidence         := .repealedTarget act_IS_A_2004_0081 "G9"
    icelandicSummary := "15. gr. b laga nr. 116/2006 um stjórn fiskveiða vísar til 1. mgr. 9. gr. jarðalaga, nr. 81/2004, en 9. gr. jarðalaga er felld úr gildi í Lagasafni 158a." }

def f_cross_17_2013_G20_161_2002_G17 : Fault :=
  { id               := "xlaw_2013_0017_G20_2002_0161_G17"
    kind             := .refToRepealedProvision
    families         := [.reference, .outdated]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_A_2013_0017, "G20", some 19⟩
    words            := "ákvæði 17. gr. laga um fjármálafyrirtæki, nr. 161/2002"
    evidence         := .repealedTarget act_IS_A_2002_0161 "G17"
    icelandicSummary := "20. gr. laga nr. 17/2013 um útgáfu og meðferð rafeyris vísar til 17. gr. laga nr. 161/2002 um fjármálafyrirtæki, en 17. gr. er felld úr gildi í Lagasafni 158a." }

def crossLawFaultCerts : List Fault :=
  [ f_cross_90_2003_G49_161_2002_G84B,
    f_cross_90_2003_G48_38_1990_G5,
    f_cross_116_2006_G15B_81_2004_G9,
    f_cross_17_2013_G20_161_2002_G17 ]

theorem cross_law_fault_certs_count : crossLawFaultCerts.length = 4 := rfl

theorem cross_law_fault_certs_ok : crossLawFaultCerts.all Fault.ok = true := by
  decide +kernel

theorem cross_law_fault_certs_all_proved :
    crossLawFaultCerts.all (fun f => f.outcome == .proved && f.evidence.isProved) = true := by
  decide +kernel

def proved_jarðalög_G9_repealed : Proved (.repealedAt act_IS_A_2004_0081 "G9") :=
  Evidence.toProved f_cross_116_2006_G15B_81_2004_G9.words f_cross_116_2006_G15B_81_2004_G9.evidence
    (.repealedAt act_IS_A_2004_0081 "G9") rfl (by decide +kernel)

def proved_fjarmala_G17_repealed : Proved (.repealedAt act_IS_A_2002_0161 "G17") :=
  Evidence.toProved f_cross_17_2013_G20_161_2002_G17.words f_cross_17_2013_G20_161_2002_G17.evidence
    (.repealedAt act_IS_A_2002_0161 "G17") rfl (by decide +kernel)

theorem fisheries_1990_G5_universally_absent :
    ∀ p ∈ act_IS_A_1990_0038.provisions, p.path ≠ "G5" := by
  have h : act_IS_A_1990_0038.provisions.all (fun p => p.path != "G5") = true := by
    decide +kernel
  intro p hp
  have h1 := (List.all_eq_true.mp h) p hp
  simpa [bne_iff_ne] using h1

/-! ## 2. Tengsl við miðlæg lög, sannreynd í kjarnanum (stjórnarskráin og fjórir miðlægir lagabálkar) -/

def hubValidationLinks : List HierarchyEdge :=
  [ { id         := "hub-33-1944-G26-to-112-2021-G2"
      kind       := .constitutionalMandate
      upper      := ⟨act_IS_A_1944_0033, "G26", some 62⟩
      lower      := ⟨act_IS_A_2021_0112, "G2", some 1⟩
      upperQuote := "Stjórnarskrá lýðveldisins Íslands (33/1944) 26. gr."
      lowerQuote := "Lög þessi gilda einnig um framkvæmd þjóðaratkvæðagreiðslu sem fer fram skv. 3. mgr. 11. gr., 26. gr. og 2. mgr. 79. gr. stjórnarskrárinnar."
      rationale  := "Kosningalög, nr. 112/2021, gilda skv. 2. gr. þeirra einnig um framkvæmd þjóðaratkvæðagreiðslu sem fer fram skv. 26. gr. stjórnarskrárinnar."
      basis      := .officialEditorial },
    { id         := "hub-19-1940-G232A-to-80-2016-G69"
      kind       := .statutoryCrossLink
      upper      := ⟨act_IS_A_1940_0019, "G232A", some 717⟩
      lower      := ⟨act_IS_A_2016_0080, "G69", some 71⟩
      upperQuote := "Almenn hegningarlög (19/1940) 232. gr. a"
      lowerQuote := "Hið sama gildir þegar um brot er að ræða gegn 232. gr., 232. gr. a og 233. gr. b almennra hegningarlaga."
      rationale  := "69. gr. laga nr. 80/2016 um útlendinga tengir synjun dvalarleyfis við brot gegn m.a. 232. gr. a almennra hegningarlaga, nr. 19/1940."
      basis      := .officialEditorial },
    { id         := "hub-37-1993-G1-to-138-2011-G20"
      kind       := .statutoryCrossLink
      upper      := ⟨act_IS_A_1993_0037, "G1", some 0⟩
      lower      := ⟨act_IS_A_2011_0138, "G20", some 20⟩
      upperQuote := "Stjórnsýslulög (37/1993) 1. gr."
      lowerQuote := "taka stjórnvaldsákvörðun skv. 2. mgr. 1. gr. stjórnsýslulaga, nr. 37/1993, gilda ákvæði stjórnsýslulaga"
      rationale  := "20. gr. sveitarstjórnarlaga, nr. 138/2011, kveður á um að hæfisreglur stjórnsýslulaga, nr. 37/1993, gildi þegar tekin er stjórnvaldsákvörðun skv. 2. mgr. 1. gr. þeirra laga."
      basis      := .officialEditorial },
    { id         := "hub-90-2018-G17-to-101-2010-G5"
      kind       := .statutoryCrossLink
      upper      := ⟨act_IS_A_2018_0090, "G17", some 59⟩
      lower      := ⟨act_IS_A_2010_0101, "G5", some 4⟩
      upperQuote := "Lög um persónuvernd og vinnslu persónuupplýsinga (90/2018) 17. gr."
      lowerQuote := "Umboðsmanni skuldara ber að upplýsa skuldara um fyrirhugaða upplýsingaöflun í samræmi við 2. mgr. 17. gr. laga um persónuvernd og vinnslu persónuupplýsinga, nr. 90/2018"
      rationale  := "5. gr. laga nr. 101/2010 um greiðsluaðlögun einstaklinga vísar til upplýsingaskyldu gagnvart hinum skráða skv. 2. mgr. 17. gr. laga nr. 90/2018 um persónuvernd og vinnslu persónuupplýsinga."
      basis      := .officialEditorial },
    { id         := "hub-21-1991-G100-to-50-1988-G25"
      kind       := .statutoryCrossLink
      upper      := ⟨act_IS_A_1991_0021, "G100", some 105⟩
      lower      := ⟨act_IS_A_1988_0050, "G25", some 28⟩
      upperQuote := "Lög um gjaldþrotaskipti o.fl. (21/1991) 100. gr."
      lowerQuote := "þrátt fyrir ákvæði 1. mgr. 100. gr. og 136. gr. laga nr. 21/1991, um gjaldþrotaskipti o.fl."
      rationale  := "25. gr. laga nr. 50/1988 um virðisaukaskatt mælir fyrir um skuldajöfnuð skatts þrátt fyrir ákvæði 1. mgr. 100. gr. laga nr. 21/1991 um gjaldþrotaskipti o.fl."
      basis      := .officialEditorial } ]

theorem hub_validation_links_count : hubValidationLinks.length = 5 := rfl

theorem hub_validation_links_ok : hubValidationLinks.all HierarchyEdge.ok = true := by
  decide +kernel

end IsLaw.Tests.CrossLawValidation
