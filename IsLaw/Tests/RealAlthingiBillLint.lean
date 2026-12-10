import IsLaw.Amend.Lint
import IsLaw.Generated.Laws.S11
import IsLaw.Generated.Laws.S13

/-!
# IsLaw.Tests.RealAlthingiBillLint — Greining tveggja frumvarpa á 158. löggjafarþingi, sönnuð í kjarnanum

Beitir `IsLaw.Amend.lintBill` á **breytingafyrirmæli tveggja frumvarpa sem lögð hafa verið fram á
158. löggjafarþingi (2026–2027)** (texti frumvarpanna er birtur á althingi.is), eins og þau eru sett
fram í Lean, og ber þau saman við styttan útdrátt úr viðkomandi ákvæðum **Lagasafns 158a**. Setningarnar
hér á eftir sanna hvað `lintBill` skilar fyrir þessa framsetningu; þær sanna ekki lögfræðilegt mat á
frumvörpunum sjálfum.

1. **158. þing, 17. mál** (*Frumvarp til laga um breytingu á lögum um mannvirki, nr. 160/2010 —
   byggingarstjórar*, þingskjal 17):
   - 1. gr. bætir nýrri 3. mgr. við á eftir 2. mgr. 27. gr., svo að fyrri 3.–5. mgr. verða 4.–6. mgr.
   - 2. gr. breytir „4. mgr. 27. gr.“ í „5. mgr. 27. gr.“ í 28. gr., 29. gr. og
     6. tölul. ákvæða til bráðabirgða, **en breytir ekki fyrri 5. mgr. 27. gr.** („Ráðherra birtir í
     reglugerð nánari tilgreiningu mannvirkja skv. 3. og 4. mgr.“).
   - Kjarni Lean sannar (`bill158_17_catches_forgotten_heimild_shift`) að greinirinn skilar tveimur athugasemdum
     fyrir frumvarpið eins og það er sett fram í Lean, `[.heimildChangedReferent, .heimildChangedReferent]` á `G27/M5`:
     bæði „3. mgr.“ og „4. mgr.“ vísa eftir breytinguna til annarra málsgreina en áður. Það bendir til
     þess að flokkunin í 1.–3. tölul. falli utan heimildar ráðherra til setningar reglugerðar nema
     tilvísuninni verði breytt. Ef breytingunni á 5. mgr. 27. gr. er bætt við skilar greinirinn engum
     athugasemdum (`lintBill = []`).

2. **158. þing, 46. mál** (*Frumvarp til laga um breytingu á lögum um tekjuskatt, nr. 90/2003 —
   hækkun skattleysisaldurs*, þingskjal 46):
   - 1. gr. mælir fyrir um: „Í stað orðanna ‚16 ára‘ í 6., 58. og 64. gr. laganna kemur: 18 ára.“
   - Kjarni Lean sannar tvennt um frumvarpið eins og það er sett fram í Lean, miðað við útdráttinn úr Lagasafni 158a:
     1. **`ambiguousQuote` í 58. gr.** (`bill158_46_catches_ambiguous_58gr`): `lintBill` skilar einni athugasemd,
        þar sem „16 ára“ kemur **tvisvar** fyrir í 58. gr. útdráttarins (2. og 5. mgr.) og fyrirmælin
        tilgreina hvorki „tvívegis“ né „hvarvetna“.
     2. **81. gr. er óbreytt** (`bill158_46_leaves_81gr_stale`): í 81. gr. segir „Eignir barns, sem er innan
        16 ára aldurs á tekjuárinu, sbr. 6. gr.“, en 6. gr. er breytt í „18 ára“. Eftir að breytingunum hefur
        verið beitt stendur „18 ára“ í 6. gr. en „16 ára“ í 81. gr. Þetta atriði er sannað með sérstakri setningu;
        `lintBill` skilar ekki athugasemd um það.
   - Ef 58. gr. er breytt með ótvíræðum hætti og 81. gr. bætt við skilar greinirinn engum athugasemdum
     (`lintBill = []`) og „16 ára“ stendur hvergi eftir í ákvæðum útdráttarins.
-/

namespace IsLaw.Tests.RealAlthingiBillLint
open IsLaw IsLaw.Amend

/-! ## Akkeri `Loc` í gildi í Lagasafni 158a fyrir bæði frumvörpin -/

def realBillLocs : List Loc :=
  [ ⟨IsLaw.Generated.Laws.S13.act_IS_A_2010_0160, "G27/M1", some 106⟩,
    ⟨IsLaw.Generated.Laws.S13.act_IS_A_2010_0160, "G27/M2", some 107⟩,
    ⟨IsLaw.Generated.Laws.S13.act_IS_A_2010_0160, "G27/M3", some 108⟩,
    ⟨IsLaw.Generated.Laws.S13.act_IS_A_2010_0160, "G27/M4", some 109⟩,
    ⟨IsLaw.Generated.Laws.S13.act_IS_A_2010_0160, "G27/M5", some 110⟩,
    ⟨IsLaw.Generated.Laws.S13.act_IS_A_2010_0160, "G28",    some 111⟩,
    ⟨IsLaw.Generated.Laws.S13.act_IS_A_2010_0160, "G29",    some 118⟩,
    ⟨IsLaw.Generated.Laws.S11.act_IS_A_2003_0090, "G6",     some 22⟩,
    ⟨IsLaw.Generated.Laws.S11.act_IS_A_2003_0090, "G58",    some 240⟩,
    ⟨IsLaw.Generated.Laws.S11.act_IS_A_2003_0090, "G64",    some 264⟩,
    ⟨IsLaw.Generated.Laws.S11.act_IS_A_2003_0090, "G81",    some 339⟩ ]

theorem real_bill_locs_in_force : realBillLocs.all Loc.inForce = true := by
  decide +kernel

/-! ## Frumvarp nr. 1: 158. þing, 17. mál (lög um mannvirki, nr. 160/2010) -/

/-- Styttur útdráttur úr 27.–29. gr. laga nr. 160/2010 í Lagasafni 158a, með hnútavísum skyndimyndarinnar. -/
def mannvirki158aWorld : LintWorld :=
  { nextNode := 900
    provs := [
      { node := 106, actCode := "IS.A.2010.0160", path := "G27/M1", printed := "1. mgr. 27. gr.",
        text := "Við stjórn byggingarframkvæmda hvers leyfisskylds mannvirkis skal á hverjum tíma vera einn byggingarstjóri." },
      { node := 107, actCode := "IS.A.2010.0160", path := "G27/M2", printed := "2. mgr. 27. gr.",
        text := "Byggingarstjóri er faglegur fulltrúi eiganda við mannvirkjagerð og starfar í umboði hans." },
      { node := 108, actCode := "IS.A.2010.0160", path := "G27/M3", printed := "3. mgr. 27. gr.",
        text := "Byggingarstjóra er ekki heimilt að taka að sér ábyrgð á hönnun. Sé um að ræða smærri byggingu til eigin nota getur eigandi falið iðnmeistara byggingarstjórn." },
      { node := 109, actCode := "IS.A.2010.0160", path := "G27/M4", printed := "4. mgr. 27. gr.",
        text := "Heimildir byggingarstjóra takmarkast af gerð mannvirkis og umfangi framkvæmda svo sem hér segir: 1. Nýbygging einfalds atvinnuhúsnæðis... 2. Vatnsaflsvirkjanir... 3. Önnur mannvirki." },
      { node := 110, actCode := "IS.A.2010.0160", path := "G27/M5", printed := "5. mgr. 27. gr.",
        text := "Ráðherra birtir í reglugerð nánari tilgreiningu mannvirkja skv. 3. og 4. mgr." },
      { node := 111, actCode := "IS.A.2010.0160", path := "G28", printed := "28. gr.",
        text := "Meistarar geta öðlast starfsleyfi til þess að hafa umsjón með framkvæmdum sem falla undir 1. tölul. 4. mgr. 27. gr." },
      { node := 118, actCode := "IS.A.2010.0160", path := "G29", printed := "29. gr.",
        text := "Falli mannvirki undir 2. eða 3. tölul. 4. mgr. 27. gr. skal byggingarstjóri sjá til þess að skipulagðir samráðsfundir séu haldnir." }
    ]
    refs := [
      { citingAct := "IS.A.2010.0160", citingPath := "G28",
        targetAct := "IS.A.2010.0160", targetPath := "G27/M4",
        phrase := "4. mgr. 27. gr.", isHeimild := false },
      { citingAct := "IS.A.2010.0160", citingPath := "G29",
        targetAct := "IS.A.2010.0160", targetPath := "G27/M4",
        phrase := "4. mgr. 27. gr.", isHeimild := false },
      { citingAct := "IS.A.2010.0160", citingPath := "G27/M5",
        targetAct := "IS.A.2010.0160", targetPath := "G27/M3",
        phrase := "reglugerð ... skv. 3. og 4. mgr.", isHeimild := true },
      { citingAct := "IS.A.2010.0160", citingPath := "G27/M5",
        targetAct := "IS.A.2010.0160", targetPath := "G27/M4",
        phrase := "reglugerð ... skv. 3. og 4. mgr.", isHeimild := true }
    ] }

/-- **158. þing, 17. mál eins og það var lagt fram**: bætir nýrri 3. mgr. við á eftir 2. mgr., færir 3.–5. mgr.
    í 4.–6. mgr., breytir tilvísunum í 28. og 29. gr. úr 4. mgr. í 5. mgr., en breytir ekki
    tilvísuninni í fyrri 5. mgr. 27. gr. („skv. 3. og 4. mgr.“). -/
def bill158_17_asIntroduced : Bill :=
  { billId := "IS-Althingi-158-17-v1"
    title := "Frumvarp um breytingu á lögum um mannvirki, nr. 160/2010 (158. þing, 17. mál)"
    ops := [
      .renumber "1. gr. (færsla M5->M6)" "IS.A.2010.0160" "G27/M5" "G27/M6" "6. mgr. 27. gr.",
      .renumber "1. gr. (færsla M4->M5)" "IS.A.2010.0160" "G27/M4" "G27/M5" "5. mgr. 27. gr.",
      .renumber "1. gr. (færsla M3->M4)" "IS.A.2010.0160" "G27/M3" "G27/M4" "4. mgr. 27. gr.",
      .insertProvision "1. gr. (ný M3)" "IS.A.2010.0160" "G27/M3" "3. mgr. 27. gr."
        "Þrátt fyrir ákvæði 1. mgr. getur sveitarfélag veitt eiganda fasteignar allt að 600 m2 heimild til að annast framkvæmdir án aðkomu byggingarstjóra.",
      .replaceText "2. gr. (28. gr.)" "IS.A.2010.0160" "G28" "4. mgr. 27. gr." "5. mgr. 27. gr.",
      .retargetRef "2. gr. (tilvísun í 28. gr.)" "IS.A.2010.0160" "G28" "IS.A.2010.0160" "G27/M4" "G27/M5",
      .replaceText "2. gr. (29. gr.)" "IS.A.2010.0160" "G29" "4. mgr. 27. gr." "5. mgr. 27. gr.",
      .retargetRef "2. gr. (tilvísun í 29. gr.)" "IS.A.2010.0160" "G29" "IS.A.2010.0160" "G27/M4" "G27/M5"
    ] }

/-- **158. þing, 17. mál lagfært**: bætir við afleiddu breytingunni á fyrri 5. mgr. (nú 6. mgr.)
    og breytir „skv. 3. og 4. mgr.“ í „skv. 4. og 5. mgr.“. -/
def bill158_17_fixed : Bill :=
  { billId := "IS-Althingi-158-17-fixed"
    title := "158. þing, 17. mál (leiðrétt: 5. mgr. 27. gr. uppfærð í 4. og 5. mgr.)"
    ops := bill158_17_asIntroduced.ops ++ [
      .replaceText "2. gr. b (fyrri M5->M6)" "IS.A.2010.0160" "G27/M6" "3. og 4. mgr." "4. og 5. mgr.",
      .retargetRef "2. gr. b (tilvísun M4->M5)" "IS.A.2010.0160" "G27/M5" "IS.A.2010.0160" "G27/M4" "G27/M5",
      .retargetRef "2. gr. b (tilvísun M3->M4)" "IS.A.2010.0160" "G27/M5" "IS.A.2010.0160" "G27/M3" "G27/M4"
    ] }

/-- Kjarnasönnun: fyrir 17. mál eins og það er sett fram í Lean skilar `lintBill` tveimur athugasemdum um að
    bæði andlög heimildarákvæðisins til setningar reglugerðar í 5. mgr. 27. gr. breytist
    (`[.heimildChangedReferent, .heimildChangedReferent]`). -/
theorem bill158_17_catches_forgotten_heimild_shift :
    (lintBill mannvirki158aWorld bill158_17_asIntroduced).map (·.kind) =
      [.heimildChangedReferent, .heimildChangedReferent] := by
  decide +kernel

/-- Kjarnasönnun: ef breytingunni á 5. mgr. 27. gr. er bætt við skilar `lintBill` engum athugasemdum (`[]`). -/
theorem bill158_17_fixed_passes :
    lintBill mannvirki158aWorld bill158_17_fixed = [] := by
  decide +kernel

/-! ## Frumvarp nr. 2: 158. þing, 46. mál (lög um tekjuskatt, nr. 90/2003) -/

/-- Styttur útdráttur úr 6., 58., 64. og 81. gr. laga nr. 90/2003 í Lagasafni 158a. -/
def tekjuskatt158aWorld : LintWorld :=
  { nextNode := 950
    provs := [
      { node := 22, actCode := "IS.A.2003.0090", path := "G6", printed := "6. gr.",
        text := "6. gr. Barn, sem er innan 16 ára aldurs á tekjuárinu, er ekki sjálfstæður skattaðili sé það á framfæri foreldra sinna." },
      { node := 240, actCode := "IS.A.2003.0090", path := "G58", printed := "58. gr.",
        text := "Sama gildir um endurgjald fyrir starf maka manns, barns hans innan 16 ára aldurs á tekjuárinu, venslamanns hans eða nákomins ættingja. ... endurgjald fyrir starf maka manns eða barns hans innan 16 ára aldurs á tekjuárinu, sbr. 2. mgr. 1. tölul. A-liðar 7. gr., sé hærra." },
      { node := 264, actCode := "IS.A.2003.0090", path := "G64", printed := "64. gr.",
        text := "64. gr. Tekjur barns, sem er innan 16 ára aldurs á tekjuárinu, sbr. 6. gr., skulu teljast með tekjum þess foreldris sem hærri hefur hreinar tekjur." },
      { node := 339, actCode := "IS.A.2003.0090", path := "G81", printed := "81. gr.",
        text := "81. gr. Eignir barns, sem er innan 16 ára aldurs á tekjuárinu, sbr. 6. gr., teljast með eignum foreldra." }
    ]
    refs := [
      { citingAct := "IS.A.2003.0090", citingPath := "G64",
        targetAct := "IS.A.2003.0090", targetPath := "G6",
        phrase := "innan 16 ára aldurs á tekjuárinu, sbr. 6. gr.", isHeimild := false },
      { citingAct := "IS.A.2003.0090", citingPath := "G81",
        targetAct := "IS.A.2003.0090", targetPath := "G6",
        phrase := "innan 16 ára aldurs á tekjuárinu, sbr. 6. gr.", isHeimild := false }
    ] }

/-- **158. þing, 46. mál eins og það var lagt fram**: setur „18 ára“ í stað „16 ára“ í 6., 58. og 64. gr.
    án þess að tilgreina „tvívegis“ í 58. gr. og án þess að hreyfa við 81. gr. („sbr. 6. gr.“). -/
def bill158_46_asIntroduced : Bill :=
  { billId := "IS-Althingi-158-46-v1"
    title := "Frumvarp um breytingu á lögum um tekjuskatt, nr. 90/2003 (158. þing, 46. mál)"
    ops := [
      .replaceText "1. gr. (6. gr.)"  "IS.A.2003.0090" "G6"  "16 ára" "18 ára",
      .replaceText "1. gr. (58. gr.)" "IS.A.2003.0090" "G58" "16 ára" "18 ára",
      .replaceText "1. gr. (64. gr.)" "IS.A.2003.0090" "G64" "16 ára" "18 ára"
    ] }

/-- **158. þing, 46. mál lagfært**: gerir bæði tilvikin í 58. gr. ótvíræð og uppfærir 81. gr. -/
def bill158_46_fixed : Bill :=
  { billId := "IS-Althingi-158-46-fixed"
    title := "158. þing, 46. mál (leiðrétt: 58. gr. tvívegis og 81. gr.)"
    ops := [
      .replaceText "1. gr. (6. gr.)" "IS.A.2003.0090" "G6" "16 ára" "18 ára",
      .replaceText "1. gr. (58. gr. 1. skipti)" "IS.A.2003.0090" "G58"
        "barns hans innan 16 ára aldurs á tekjuárinu, venslamanns"
        "barns hans innan 18 ára aldurs á tekjuárinu, venslamanns",
      .replaceText "1. gr. (58. gr. 2. skipti)" "IS.A.2003.0090" "G58"
        "eða barns hans innan 16 ára aldurs á tekjuárinu, sbr."
        "eða barns hans innan 18 ára aldurs á tekjuárinu, sbr.",
      .replaceText "1. gr. (64. gr.)" "IS.A.2003.0090" "G64" "16 ára" "18 ára",
      .replaceText "1. gr. (81. gr.)" "IS.A.2003.0090" "G81" "16 ára" "18 ára"
    ] }

/-- Kjarnasönnun: fyrir 46. mál eins og það er sett fram í Lean skilar `lintBill` `.ambiguousQuote` í 58. gr. (tvær samsvaranir við „16 ára“). -/
theorem bill158_46_catches_ambiguous_58gr :
    (lintBill tekjuskatt158aWorld bill158_46_asIntroduced).map (·.kind) = [.ambiguousQuote] := by
  decide +kernel

/-- Kjarnasönnun: eftir að breytingum 46. máls hefur verið beitt á útdráttinn stendur „18 ára“ í 6. gr. en
    „16 ára“ áfram í 81. gr., sem vísar til 6. gr. („sbr. 6. gr.“). -/
theorem bill158_46_leaves_81gr_stale :
    let (after, _) := bill158_46_asIntroduced.ops.foldl (fun (st, errs) op =>
      let (st', e) := applyOp st op
      (st', errs ++ e)) (tekjuskatt158aWorld, [])
    let g6Has18 := match findUniqueProv after "IS.A.2003.0090" "G6" with
      | .unique p => countOccurs "18 ára" p.text == 1 | _ => false
    let g81Still16 := match findUniqueProv after "IS.A.2003.0090" "G81" with
      | .unique p => countOccurs "16 ára" p.text == 1 | _ => false
    (g6Has18 && g81Still16) = true := by
  decide +kernel

/-- Kjarnasönnun: fyrir lagfærða útgáfu 46. máls skilar `lintBill` engum athugasemdum (`[]`) og „16 ára“
    stendur hvergi eftir í 6., 58., 64. og 81. gr. útdráttarins. -/
theorem bill158_46_fixed_passes :
    lintBill tekjuskatt158aWorld bill158_46_fixed = [] ∧
    (match applyBillStrict tekjuskatt158aWorld bill158_46_fixed with
     | .ok after => after.provs.all (fun p => countOccurs "16 ára" p.text == 0)
     | .error _  => false) = true := by
  decide +kernel

end IsLaw.Tests.RealAlthingiBillLint
