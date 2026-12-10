import IsLaw.Amend.Lint

/-!
# IsLaw.Tests.FrumvarpLintDemo — Sýnidæmi um `FrumvarpLint` í einu skrefi miðað við gildandi lög

Þetta keyranlega sýnidæmi í Lean 4 greinir uppdiktað breytingafrumvarp (sýnidæmi) („Frumvarp til laga um
breytingu á lögum um mannvirki, nr. 160/2010“) gagnvart festum, styttum útdrætti úr gildandi lögum nr. 160/2010
ásamt afleiddri reglugerð þar sem heimildarákvæðið vísar til 8. gr. laga nr. 160/2010.

1. **Upphaflega frumvarpið (`frumvarpOriginal`)** skilar fimm aðgreindum athugasemdum sem sannaðar eru með `decide`:
   - `quoteNotFound`: breytir orðum í 9. gr. sem samsvara ekki texta útdráttarins.
   - `duplicatePath`: bætir við nýrri 54. gr. a, sem þegar er til í útdrættinum.
   - `refToRepealed`: fellir brott 7. gr., en 10. gr. vísar áfram til hennar.
   - `changedReferent`: breytir númeri 8. gr. í 8. gr. a og bætir við alveg nýrri 8. gr.;
     11. gr. vísar enn orðrétt til 8. gr., en andlag tilvísunarinnar hefur skipt um
     efni án þess að það komi fram.
   - `heimildChangedReferent`: heimildarákvæði afleiddu reglugerðarinnar („með stoð í 8. gr.“)
     vísar á sama hátt nú til nýju, óskyldu 8. gr. í stað upphaflega heimildarákvæðisins.

2. **Endurskoðaða frumvarpið (`frumvarpRevised`)** forðast öll þessi atriði (notar orðalag útdráttarins, bætir við
   54. gr. b í stað tvítekinnar 54. gr. a, heldur 8. gr. óbreyttri og bætir við 8. gr. a
   fyrir nýju regluna, og fellir 7. gr. ekki brott): þá gildir `lintBill = []`.
-/

namespace IsLaw.Tests.FrumvarpLintDemo
open IsLaw IsLaw.Amend

/-- Festur útdráttur úr gildandi lögum nr. 160/2010 ásamt heimildarákvæði í afleiddri reglugerð. -/
def baselineWorld : LintWorld :=
  { nextNode := 10
    provs := [
      { node := 1, actCode := "IS.A.2010.0160", path := "G7", printed := "7. gr.",
        text := "Húsnæðis- og mannvirkjastofnun annast stjórnsýslu samkvæmt lögum þessum." },
      { node := 2, actCode := "IS.A.2010.0160", path := "G8", printed := "8. gr.",
        text := "Ráðherra setur byggingarreglugerð um framkvæmd laga þessara." },
      { node := 3, actCode := "IS.A.2010.0160", path := "G9", printed := "9. gr.",
        text := "Byggingarleyfi er skilyrði framkvæmdar skv. 1. og 2. málsl." },
      { node := 4, actCode := "IS.A.2010.0160", path := "G10", printed := "10. gr.",
        text := "Eftirlit skal fara fram í samræmi við 7. gr. laga þessara." },
      { node := 5, actCode := "IS.A.2010.0160", path := "G11", printed := "11. gr.",
        text := "Nánari kröfur mælir ráðherra fyrir um í reglugerð skv. 8. gr." },
      { node := 6, actCode := "IS.A.2010.0160", path := "G54A", printed := "54. gr. a",
        text := "Stjórnvaldssektir skulu renna í ríkissjóð." },
      { node := 7, actCode := "IS.B.2012.0112", path := "G16.1.1", printed := "16.1.1. gr.",
        text := "Reglugerð þessi er sett með stoð í 8. gr. laga um mannvirki, nr. 160/2010." }
    ]
    refs := [
      { citingAct := "IS.A.2010.0160", citingPath := "G10",
        targetAct := "IS.A.2010.0160", targetPath := "G7",
        phrase := "7. gr. laga þessara", isHeimild := false },
      { citingAct := "IS.A.2010.0160", citingPath := "G11",
        targetAct := "IS.A.2010.0160", targetPath := "G8",
        phrase := "8. gr.", isHeimild := false },
      { citingAct := "IS.B.2012.0112", citingPath := "G16.1.1",
        targetAct := "IS.A.2010.0160", targetPath := "G8",
        phrase := "með stoð í 8. gr. laga um mannvirki, nr. 160/2010", isHeimild := true }
    ] }

/-- Gallað frumvarp (sýnidæmi): úrelt tilvitnun, tvítekin 54. gr. a, brottfelld 7. gr.
    og 8. gr. endurtölusett sem 8. gr. a með alveg nýrri 8. gr. í hennar stað. -/
def frumvarpOriginal : Bill :=
  { billId := "158-frumvarp-demo-v1"
    title := "Frumvarp til laga um breytingu á lögum um mannvirki, nr. 160/2010 (upphaflegt)"
    ops := [
      -- 1. Úrelt tilvitnun (vísar í fyrra heiti stofnunar sem er ekki lengur í 9. gr.)
      .replaceText "1. gr. frumvarps" "IS.A.2010.0160" "G9"
        "Mannvirkjastofnun veitir" "Húsnæðis- og mannvirkjastofnun veitir",
      -- 2. Tvítekin merking (54. gr. a er þegar til)
      .insertProvision "2. gr. frumvarps" "IS.A.2010.0160" "G54A" "54. gr. a"
        "Ráðherra getur kveðið á um rafræna málsmeðferð.",
      -- 3. Fellir brott 7. gr., svo að 10. gr. vísar til brottfallins ákvæðis
      .repealProvision "3. gr. frumvarps" "IS.A.2010.0160" "G7",
      -- 4. Endurtölusetur 8. gr. sem 8. gr. a og bætir við óskyldri nýrri 8. gr.
      .renumber "4. gr. frumvarps (a)" "IS.A.2010.0160" "G8" "G8A" "8. gr. a",
      .insertProvision "4. gr. frumvarps (b)" "IS.A.2010.0160" "G8" "8. gr."
        "Sveitarfélög skulu birta ársskýrslu um byggingareftirlit."
    ] }

/-- Endurskoðað frumvarp (sýnidæmi) sem forðast öll atriðin án þess að rjúfa tilvísanir inn á við eða heimildarákvæði reglugerðar. -/
def frumvarpRevised : Bill :=
  { billId := "158-frumvarp-demo-v2"
    title := "Frumvarp til laga um breytingu á lögum um mannvirki, nr. 160/2010 (endurskoðað)"
    ops := [
      .replaceText "1. gr. frumvarps" "IS.A.2010.0160" "G9"
        "Byggingarleyfi er skilyrði framkvæmdar"
        "Útgefið byggingarleyfi er skilyrði framkvæmdar",
      .insertProvision "2. gr. frumvarps" "IS.A.2010.0160" "G54B" "54. gr. b"
        "Ráðherra getur kveðið á um rafræna málsmeðferð.",
      .insertProvision "3. gr. frumvarps" "IS.A.2010.0160" "G8A" "8. gr. a"
        "Sveitarfélög skulu birta ársskýrslu um byggingareftirlit."
    ] }

/-- Athugun sönnuð í kjarnanum: greinirinn skilar nákvæmlega þeim fimm tegundum athugasemda sem við er búist fyrir gallaða frumvarpið. -/
theorem original_bill_findings :
    (lintBill baselineWorld frumvarpOriginal).map (·.kind) =
      [.quoteNotFound, .duplicatePath, .refToRepealed, .changedReferent, .heimildChangedReferent] := by
  decide +kernel

/-- Athugun sönnuð í kjarnanum: ströng keyrsla hafnar gallaða frumvarpinu án þess að skila skyndimynd. -/
theorem original_bill_strict_rejects :
    (match applyBillStrict baselineWorld frumvarpOriginal with | .error _ => true | .ok _ => false) = true := by
  decide +kernel

/-- Athugun sönnuð í kjarnanum: endurskoðaða frumvarpið stenst án athugasemda (`[]`) og er beitt í strangri keyrslu. -/
theorem revised_bill_passes :
    lintBill baselineWorld frumvarpRevised = [] := by
  decide +kernel

theorem revised_bill_strict_ok :
    (match applyBillStrict baselineWorld frumvarpRevised with | .ok _ => true | .error _ => false) = true := by
  decide +kernel

/-- Prófun á aðgreiningu: tveir gerningar sem deila `node := 1` verða að haldast aðskildir þegar
    hnút `node := 1` er eytt úr öðrum þeirra, og tvíteknar slóðir í sama gerningi verða að greinast sem `.ambiguousTarget`. -/
def sharedNodeWorld : LintWorld :=
  { nextNode := 10
    provs := [
      { node := 1, actCode := "IS.A.2010.0160", path := "G1", printed := "1. gr.", text := "Lög A, 1. gr." },
      { node := 1, actCode := "IS.B.2012.0112", path := "G1", printed := "1. gr.", text := "Lög B, 1. gr." },
      { node := 2, actCode := "IS.B.2021.0970", path := "G17", printed := "17. gr.", text := "Tvítekin grein 1" },
      { node := 3, actCode := "IS.B.2021.0970", path := "G17", printed := "17. gr.", text := "Tvítekin grein 2" }
    ]
    refs := [] }

theorem delete_scoped_by_act :
    let (after, errs) := applyOp sharedNodeWorld (.deleteProvision "1. gr." "IS.A.2010.0160" "G1")
    errs == [] && (after.provs.any (fun p => p.actCode == "IS.B.2012.0112" && p.node == 1)) = true := by
  decide +kernel

theorem ambiguous_path_rejected :
    let (_, errs) := applyOp sharedNodeWorld (.repealProvision "1. gr." "IS.B.2021.0970" "G17")
    errs.map (·.kind) = [.ambiguousTarget] := by
  decide +kernel

end IsLaw.Tests.FrumvarpLintDemo
