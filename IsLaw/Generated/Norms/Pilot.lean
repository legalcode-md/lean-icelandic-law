import IsLaw.Kernel.Norm
import IsLaw.Kernel.Epistemic
import IsLaw.Generated.Laws.S01
import IsLaw.Generated.Laws.S13
import IsLaw.Generated.Laws.S11
import IsLaw.Generated.Laws.S11
import IsLaw.Generated.Regs.Active

/-!
# Tilraunareglur, sönnun á þekju, valin kjarnavottorð og flokkaðar staðfestingar utan kjarna

Sýnir:
1. Valin `Proved`-vottorð, sönnuð í kjarnanum, fyrir tilvísun í ákvæði sem ekki er til
   (49. gr. laga nr. 90/2003, um tekjuskatt, vísar til 84. gr. b laga nr. 161/2002, sem er ekki til í skyndimyndinni)
   og tvítekna greinarmerkingu í reglugerð nr. 970/2021 (tvær greinar merktar 17. gr.).
2. `Norm` ásamt íslenskum `NSub`-merkjum, `Coverage.ok` og `Coverage.complete` á 1.–2. gr. stjórnarskrár nr. 33/1944.
3. Stranglega aðgreind `Attestation`-gildi utan kjarna (tilgreining lagastoðar í reglugerð nr. 970/2021
   og athugunaratriði um tilfærslu málsliða í 1. mgr. 9. gr. laga nr. 160/2010), sem
   ekki er hægt að breyta í `Proved`.
-/

namespace IsLaw.Generated.Norms.Pilot
open IsLaw

/-- Valin kjarnasönnun nr. 1: 84. gr. b (`G84B`) er ekki til í lögum nr. 161/2002 (Lagasafn 158a),
    þótt 49. gr. laga nr. 90/2003, um tekjuskatt, vísi orðrétt til hennar. -/
def tekjuskatt_missing_84b_cert : Proved (.missingSub IsLaw.Generated.Laws.S11.act_IS_A_2002_0161 "G84B") :=
  ⟨.missingSub IsLaw.Generated.Laws.S11.act_IS_A_2002_0161 "G84B" (by decide +kernel)⟩

theorem tekjuskatt_missing_84b_holds :
    (Claim.missingSub IsLaw.Generated.Laws.S11.act_IS_A_2002_0161 "G84B").Holds :=
  Proved.sound tekjuskatt_missing_84b_cert

/-- Valin kjarnasönnun nr. 2: reglugerð nr. 970/2021 hefur tvær aðgreindar greinar merktar 17. gr. -/
def reg970_dup_17gr_cert : Proved (.duplicateLabel IsLaw.Generated.Regs.Active.act_IS_B_2021_0970 "17. gr.") :=
  ⟨.duplicateLbl IsLaw.Generated.Regs.Active.act_IS_B_2021_0970 "17. gr." (by decide +kernel)⟩

theorem reg970_dup_17gr_holds :
    (Claim.duplicateLabel IsLaw.Generated.Regs.Active.act_IS_B_2021_0970 "17. gr.").Holds :=
  Proved.sound reg970_dup_17gr_cert

/-- Tilraunatúlkun reglna í skilningi Hohfelds, með íslenskum `NSub`-merkjum, á 1. og 2. gr. stjórnarskrár nr. 33/1944. -/
def stjskr_sample_coverage : Coverage :=
  { act := IsLaw.Generated.Laws.S01.act_IS_A_1944_0033,
     worded := [some 0, some 2],
     items := [
       ⟨⟨IsLaw.Generated.Laws.S01.act_IS_A_1944_0033, "G1", some 0⟩, .read [
         { kind := .establishment, subs := [.almennt],
            who := "Ísland", what := "er lýðveldi með þingbundinni stjórn",
            quote := "Ísland er lýðveldi með þingbundinni stjórn." }
       ]⟩,
       ⟨⟨IsLaw.Generated.Laws.S01.act_IS_A_1944_0033, "G2", some 2⟩, .read [
         { kind := .power, subs := [.almennt],
            who := "Alþingi og forseti Íslands", what := "fara saman með löggjafarvaldið",
            quote := "Alþingi og forseti Íslands fara saman með löggjafarvaldið." },
         { kind := .power, subs := [.stjornvaldsakvordun],
            who := "Forseti og önnur stjórnarvöld", what := "fara með framkvæmdarvaldið samkvæmt stjórnarskrá og lögum",
            quote := "Forseti og önnur stjórnarvöld samkvæmt stjórnarskrá þessari og öðrum landslögum fara með framkvæmdarvaldið." }
       ]⟩
     ] }

theorem stjskr_sample_ok : stjskr_sample_coverage.ok = true := by decide +kernel
theorem stjskr_sample_complete : stjskr_sample_coverage.complete = true := by decide +kernel

/-- `Attestation` utan kjarna: tilgreining lagastoðar í reglugerð nr. 970/2021.
    Tagið er stranglega aðskilið frá `Proved` og getur ekki gengið inn í neina kjarnasönnun. -/
def att_reg970_reattribution : Attestation .officialEditorial :=
  { bindingness := .nonBinding,
     claimDesc := "Stjórnvald telur eldri reglugerð nr. 983/2013 setta með stoð í yngri lögum nr. 116/2021",
     sourceQuote := "sett með stoð í 9. mgr. 59. gr. laga nr. 116/2021",
     sourceRef := "IS.B.2021.0970",
     note := "Reglugerð nr. 983/2013 er eldri en lög nr. 116/2021; staðhæfingin er stjórnvalds, ekki löggjafans." }

/-- `Attestation` utan kjarna: athugunaratriði um tilfærslu málsliða í 1. mgr. 9. gr. laga nr. 160/2010. -/
def att_160_2010_sentence_drift : Attestation .corroborated :=
  { bindingness := .nonBinding,
     claimDesc := "Hugsanleg tilfærsla málsliða eftir að nýjum 2. málsl. var skotið inn með lögum nr. 134/2020",
     sourceQuote := "fer skv. 1. og 2. málsl.",
     sourceRef := "IS.A.2010.0160/G9/M1",
     note := "Málsliðaskil eru ekki merkt í Lagasafni; kjarninn sker ekki úr um þetta." }

end IsLaw.Generated.Norms.Pilot
