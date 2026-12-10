import IsLaw.Kernel.Fault
import IsLaw.Generated.Laws.S01
import IsLaw.Generated.Laws.S03
import IsLaw.Generated.Laws.S08
import IsLaw.Generated.Laws.S12

/-!
# IsLaw.Tests.InternalFaultCerts — Tilvísunarvillur innan laga, sannaðar í kjarnanum (Lagasafn 158a)

Gerir þær 9 tilvísanir innan laga á greinastigi sem vísa til ákvæða sem ekki eru til eða eru brottfallin,
og fundust við formgerðarathugun tilvísana, að fullgildum **`Fault`-vottorðum í kjarna Lean 4**
á þeim hlutum Lagasafns 158a sem formfærðir eru í Lean:

- **Almenn hegningarlög, nr. 19/1940** (73. gr. og 266. gr. → 47. gr., sem er ekki til / brottfallin, en
  45.–48. gr. voru felldar brott með 31. gr. laga nr. 48/1988)
- **Orkulög, nr. 58/1967** (31. og 36. gr. → 27. gr., sem er ekki til; 37. gr. → 28. gr., sem er ekki til)
- **Lög nr. 97/1993 um Húsnæðisstofnun ríkisins** (51. gr. → 50. gr. og 81. gr., sem eru ekki til)
- **Lög nr. 33/2005 um fjarsölu á fjármálaþjónustu** (refsiákvæði 21. gr. → brottfallin 16. gr.)
- **Lög nr. 108/2007 um yfirtökur** (eftirlitsákvæði Fjármálaeftirlitsins í 133. gr. → 25. gr., sem er ekki til)

Sérhvert vottorð er sannreynt beint í kjarna Lean (`Fault.ok = true`, engar viðbótarfrumsendur),
og því fylgja skýrir `Proved`-liðir með `Evidence.toProved` og almennar (`∀ p ∈ act.provisions`)
sannanir á fjarveru.
-/

namespace IsLaw.Tests.InternalFaultCerts
open IsLaw

open IsLaw.Generated.Laws.S01 (act_IS_A_1940_0019)
open IsLaw.Generated.Laws.S03 (act_IS_A_1967_0058)
open IsLaw.Generated.Laws.S08 (act_IS_A_1993_0097)
open IsLaw.Generated.Laws.S12 (act_IS_A_2005_0033 act_IS_A_2007_0108)

def f_penal_73_47 : Fault :=
  { id               := "int_1940_0019_G73_G47"
    kind             := .danglingArticle
    families         := [.reference, .outdated]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_A_1940_0019, "G73", some 223⟩
    words            := "viðurlög samkvæmt 47. gr."
    evidence         := .missingSub act_IS_A_1940_0019 "G47"
    icelandicSummary := "73. gr. almennra hegningarlaga, nr. 19/1940, vísar til viðurlaga samkvæmt 47. gr., en 45.–48. gr. voru felldar brott með 31. gr. laga nr. 48/1988." }

def f_penal_266_47 : Fault :=
  { id               := "int_1940_0019_G266_G47"
    kind             := .danglingArticle
    families         := [.reference, .outdated]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_A_1940_0019, "G266", some 816⟩
    words            := "mælt er í 47. gr. um varðhaldsfanga"
    evidence         := .missingSub act_IS_A_1940_0019 "G47"
    icelandicSummary := "266. gr. almennra hegningarlaga, nr. 19/1940, vísar til 47. gr. um varðhaldsfanga, en 45.–48. gr. voru felldar brott með 31. gr. laga nr. 48/1988." }

def f_orkulog_31_27 : Fault :=
  { id               := "int_1967_0058_G31_G27"
    kind             := .danglingArticle
    families         := [.reference, .outdated]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_A_1967_0058, "G31", some 1⟩
    words            := "sem um ræðir í 27. gr."
    evidence         := .missingSub act_IS_A_1967_0058 "G27"
    icelandicSummary := "31. gr. orkulaga nr. 58/1967 vísar til einkaleyfis í 27. gr., en 27. gr. er ekki lengur til í gildandi Lagasafni 158a." }

def f_orkulog_36_27 : Fault :=
  { id               := "int_1967_0058_G36_G27"
    kind             := .danglingArticle
    families         := [.reference, .outdated]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_A_1967_0058, "G36", some 6⟩
    words            := "koma upp hitaveitu samkvæmt 27. gr."
    evidence         := .missingSub act_IS_A_1967_0058 "G27"
    icelandicSummary := "36. gr. orkulaga nr. 58/1967 vísar til hitaveitu samkvæmt 27. gr., sem er ekki til í gildandi Lagasafni 158a." }

def f_orkulog_37_28 : Fault :=
  { id               := "int_1967_0058_G37_G28"
    kind             := .danglingArticle
    families         := [.reference, .outdated]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_A_1967_0058, "G37", some 7⟩
    words            := "samkvæmt 28. gr."
    evidence         := .missingSub act_IS_A_1967_0058 "G28"
    icelandicSummary := "37. gr. orkulaga nr. 58/1967 vísar til leyfis samkvæmt 28. gr., sem er ekki til í gildandi Lagasafni 158a." }

def f_husnaedi_51_50 : Fault :=
  { id               := "int_1993_0097_G51_G50"
    kind             := .danglingArticle
    families         := [.reference, .outdated]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_A_1993_0097, "G51", some 6⟩
    words            := "Auk lána til íbúða skv. 50. gr."
    evidence         := .missingSub act_IS_A_1993_0097 "G50"
    icelandicSummary := "51. gr. laga nr. 97/1993 vísar til lána skv. 50. gr., en 50. gr. er ekki lengur til í Lagasafni 158a." }

def f_husnaedi_51_81 : Fault :=
  { id               := "int_1993_0097_G51_G81"
    kind             := .danglingArticle
    families         := [.reference, .outdated]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_A_1993_0097, "G51", some 6⟩
    words            := "greiddur úr tryggingarsjóði, sbr. 81. gr."
    evidence         := .missingSub act_IS_A_1993_0097 "G81"
    icelandicSummary := "51. gr. laga nr. 97/1993 vísar til tryggingarsjóðs sbr. 81. gr., en 81. gr. er ekki lengur til í Lagasafni 158a." }

def f_fjarsala_21_16 : Fault :=
  { id               := "int_2005_0033_G21_G16"
    kind             := .refToRepealedProvision
    families         := [.reference, .outdated]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_A_2005_0033, "G21", some 24⟩
    words            := "greiðslu með korti skv. 16. gr."
    evidence         := .repealedTarget act_IS_A_2005_0033 "G16"
    icelandicSummary := "21. gr. (Viðurlög) laga nr. 33/2005 leggur viðurlög við brotum gegn 16. gr., en 16. gr. er felld úr gildi í Lagasafni 158a." }

def f_yfirtokur_133_25 : Fault :=
  { id               := "int_2007_0108_G133_G25"
    kind             := .danglingArticle
    families         := [.reference, .outdated]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_A_2007_0108, "G133", some 21⟩
    words            := "opinbera birtingu upplýsinga skv. 25. gr."
    evidence         := .missingSub act_IS_A_2007_0108 "G25"
    icelandicSummary := "133. gr. laga nr. 108/2007 veitir Fjármálaeftirlitinu íhlutunarheimild vegna birtingar skv. 25. gr., en 25. gr. er ekki til í Lagasafni 158a." }

/-- Heildarlisti allra 9 tilvísunarvillna innan laga á greinastigi í Lagasafni 158a, vottaðra í kjarnanum. -/
def internalFaultCerts : List Fault :=
  [ f_penal_73_47,
    f_penal_266_47,
    f_orkulog_31_27,
    f_orkulog_36_27,
    f_orkulog_37_28,
    f_husnaedi_51_50,
    f_husnaedi_51_81,
    f_fjarsala_21_16,
    f_yfirtokur_133_25 ]

theorem internal_fault_certs_count : internalFaultCerts.length = 9 := rfl

theorem internal_fault_certs_ok : internalFaultCerts.all Fault.ok = true := by
  decide +kernel

theorem internal_fault_certs_all_proved :
    internalFaultCerts.all (fun f => f.outcome == .proved && f.evidence.isProved) = true := by
  decide +kernel

/-- Skýrir `Proved`-liðir í kjarnanum fyrir helstu villur innan laga, með `Evidence.toProved`. -/
def proved_penal_G47_missing : Proved (.missingSub act_IS_A_1940_0019 "G47") :=
  Evidence.toProved f_penal_73_47.words f_penal_73_47.evidence
    (.missingSub act_IS_A_1940_0019 "G47") rfl (by decide +kernel)

def proved_fjarsala_G16_repealed : Proved (.repealedAt act_IS_A_2005_0033 "G16") :=
  Evidence.toProved f_fjarsala_21_16.words f_fjarsala_21_16.evidence
    (.repealedAt act_IS_A_2005_0033 "G16") rfl (by decide +kernel)

def proved_yfirtokur_G25_missing : Proved (.missingSub act_IS_A_2007_0108 "G25") :=
  Evidence.toProved f_yfirtokur_133_25.words f_yfirtokur_133_25.evidence
    (.missingSub act_IS_A_2007_0108 "G25") rfl (by decide +kernel)

/-- Almenn kjarnasönnun: ekkert ákvæði í lögum nr. 19/1940 hefur slóðina `"G47"`. -/
theorem penal_code_G47_universally_absent :
    ∀ p ∈ act_IS_A_1940_0019.provisions, p.path ≠ "G47" := by
  have h : act_IS_A_1940_0019.provisions.all (fun p => p.path != "G47") = true := by
    decide +kernel
  intro p hp
  have h1 := (List.all_eq_true.mp h) p hp
  simpa [bne_iff_ne] using h1

end IsLaw.Tests.InternalFaultCerts
