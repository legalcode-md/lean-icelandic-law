import IsLaw.Kernel.Hierarchy
import IsLaw.Generated
import IsLaw.Norms.Stjornarskra
import IsLaw.Norms.PublicLaw
import IsLaw.Norms.RightsAndEea
import IsLaw.Norms.CoreSubstantive
import IsLaw.Norms.Radherraabyrgd
import IsLaw.Logic.AdminProcedure
import IsLaw.Tests.FrumvarpLintDemo
import IsLaw.Tests.RealAlthingiBillLint

/-!
# IsLaw.Unified.Atlas — Sameinað net stjórnarskrár, laga og reglugerða í íslenskum rétti

Tengir saman öll stig `lean-icelandic-law` í festu skyndimyndinni af gildandi rétti
(**Lagasafn 158a og Reglugerðasafn**):

1. **Stig 1 — Stjórnarskrá lýðveldisins Íslands nr. 33/1944**:
   - Gerð er grein fyrir öllum **81 grein** (80 með reglum og brottfallinni 80. gr. sem `.noNorm`),
     **163 reglum**, **19 nefndum `ConstAnchor`** og **10 innri tengslum stjórnarskrárinnar**.
2. **Stig 2 — 14 meginlög**:
   - **Allsherjarréttur (`IsLaw.Norms.PublicLaw`)**: lög nr. 37/1993 (50/50), nr. 15/2005 (10/10),
     nr. 85/1997 (19/19) og nr. 140/2012 (38/38) — 117 greinar, 237 reglur, 20 tengsl.
   - **Réttindi og EES (`IsLaw.Norms.RightsAndEea`)**: lög nr. 2/1993 (5/5), nr. 62/1994 (3/3) og
     nr. 90/2018 (54/54) — 62 greinar, 128 reglur, 19 tengsl.
   - **Kjarnalöggjöf (`IsLaw.Norms.CoreSubstantive`)**: lög nr. 160/2010 (57/57),
     nr. 19/1940, almennur hluti (32), nr. 90/2003 (20), nr. 100/2007 (15), nr. 2/1995 (15) og
     nr. 161/2002 (15) — 154 greinar, 195 reglur, 31 tengsl.
   - **Ráðherraábyrgð (`IsLaw.Norms.Radherraabyrgd`)**: lög nr. 4/1963 (14/14) — 14 greinar,
     32 reglur, 3 tengsl.
3. **Stig 3 — Framsal valds til setningar gildandi reglugerða (B-deild Stjórnartíðinda)**:
   - **5 `statutoryDelegation`-tengsl, með tilvitnunum sem eru ekki tómar og endapunktum í gildi**, sem
     tengja heimildarákvæði í gildi (57., 92. og 121. gr. laga nr. 90/2003, 63. gr. laga nr. 100/2007 og
     68. gr. laga nr. 116/2021) við gildandi reglugerðir nr. 1180/2014, 1520/2025, 1517/2025,
     1494/2025 og 970/2021.
4. **Formgerðarsannanir yfir allt safnið og greining breytingafrumvarpa**:
   - Sannað er að sérhver gerningur í einingunum 15 sé í gildi og í heildarskránni yfir **1.724 lög**,
     `lawsIndex` (Lagasafn 158a).
   - Beinar tengingar frá Atlas við formgerðarvillur sem sannaðar eru í kjarnanum (49. gr. laga
     nr. 90/2003 → 84. gr. b laga nr. 161/2002, sem er ekki til; tvítekin 17. gr. í reglugerð nr. 970/2021)
     og við sannanir `FrumvarpLint` í einu skrefi á lögum nr. 160/2010.

Samtals: 15 einingar, 428 greinar, 755 reglur og 88 stigveldistengsl (83 í einingunum og 5 framsalstengsl).

Þekkingarfræðileg mörk: kjarni Lean sannar að endapunktar formgerðar séu til og í gildi, að tilvitnanir
séu ekki tómar, að yfirlýst þekja sé heildstæð, að gerningar séu í skrá safnsins og að sérhver regla í
einingunum 15 og sérhver hinna 88 stigveldistengsla séu merkt `Basis.extracted`. Kjarninn ber tilvitnanir
ekki saman við lagatextann. Lögfræðilegar túlkanir eru áfram túlkanir, beinlínis merktar `Basis.extracted`.
-/

namespace IsLaw.Unified.Atlas
open IsLaw

/-- Öll 19 nefndu stjórnarskrárakkerin í stjórnarskrá nr. 33/1944. -/
def constAnchors : List ConstAnchor :=
  IsLaw.Norms.Stjornarskra.constAnchors

/-- Allar 15 einingarnar (stjórnarskráin og 14 meginlög), í staðlaðri röð frá stjórnarskrá til efnisréttar. -/
def icelandCoreAtlas : List CoreLawModule :=
  [IsLaw.Norms.Stjornarskra.stjornarskraModule]
    ++ IsLaw.Norms.PublicLaw.publicLawModules
    ++ IsLaw.Norms.RightsAndEea.rightsAndEeaModules
    ++ IsLaw.Norms.CoreSubstantive.coreSubstantiveModules
    ++ [IsLaw.Norms.Radherraabyrgd.radherraabyrgdModule]

/-- Fimm lóðrétt `statutoryDelegation`-tengsl frá heimildarákvæðum laga í gildi (reglugerðarheimildum)
    til gildandi reglugerða í `Regs.Active`; kjarninn kannar að endapunktar séu í gildi og tilvitnanir ekki tómar. -/
def regDelegationLinks : List HierarchyEdge :=
  [ { id := "reg-del-90-2003-g57-to-1180-2014"
      kind := .statutoryDelegation
      upper := ⟨IsLaw.Generated.Laws.S11.act_IS_A_2003_0090, "G57", some 214⟩
      lower := ⟨IsLaw.Generated.Regs.Active.act_IS_B_2014_1180, "R15_16.gr.", some 15⟩
      upperQuote := "Ráðherra setur með reglugerð nánari ákvæði um framkvæmd þessarar greinar, meðal annars um kröfur varðandi skjölun á ákvörðun milliverðlagningar."
      lowerQuote := "Reglugerð þessi, sem sett er með stoð í 6. mgr. 57. gr. laga nr. 90/2003, um tekjuskatt, tekur gildi 1. janúar 2015."
      rationale := "Heimild 6. mgr. 57. gr. laga nr. 90/2003, um tekjuskatt, til að setja reglur um milliverðlagningu, nýtt með reglugerð nr. 1180/2014."
      basis := .extracted },
    { id := "reg-del-90-2003-g92-to-1520-2025"
      kind := .statutoryDelegation
      upper := ⟨IsLaw.Generated.Laws.S11.act_IS_A_2003_0090, "G92", some 375⟩
      lower := ⟨IsLaw.Generated.Regs.Active.act_IS_B_2025_1520, "R17_18.gr.", some 17⟩
      upperQuote := "Ráðherra skal setja reglugerð um framkvæmd upplýsingaöflunar á grundvelli þessarar málsgreinar."
      lowerQuote := "Reglugerð þessi er sett með stoð í 4. og 9. mgr. 92. gr. laga um tekjuskatt, nr. 90/2003."
      rationale := "Heimild 4. og 9. mgr. 92. gr. laga nr. 90/2003, um tekjuskatt, til að setja reglur um upplýsingagjöf, nýtt með reglugerð nr. 1520/2025 um upplýsingagjöf vegna sýndareigna."
      basis := .extracted },
    { id := "reg-del-90-2003-g121-to-1517-2025"
      kind := .statutoryDelegation
      upper := ⟨IsLaw.Generated.Laws.S11.act_IS_A_2003_0090, "G121", some 515⟩
      lower := ⟨IsLaw.Generated.Regs.Active.act_IS_B_2025_1517, "R1_2.gr.", some 1⟩
      upperQuote := "Ráðherra getur í reglugerð kveðið á um hvaða lögsagnarumdæmi teljist vera ósamvinnuþýð í skattalegu tilliti."
      lowerQuote := "Reglugerð þessi, sem sett er með stoð í 4. mgr. 121. gr. laga um tekjuskatt, nr. 90/2003, öðlast þegar gildi."
      rationale := "Heimild 4. mgr. 121. gr. laga nr. 90/2003, um tekjuskatt, til að tilgreina lögsagnarumdæmi sem teljast ósamvinnuþýð í skattalegu tilliti, nýtt með reglugerð nr. 1517/2025."
      basis := .extracted },
    { id := "reg-del-100-2007-g63-to-1494-2025"
      kind := .statutoryDelegation
      upper := ⟨IsLaw.Generated.Laws.S12.act_IS_A_2007_0100, "G63", some 248⟩
      lower := ⟨IsLaw.Generated.Regs.Active.act_IS_B_2025_1494, "R2_3.gr.", some 2⟩
      upperQuote := "Ráðherra er heimilt að kveða á um nánari framkvæmd laga þessara í reglugerðum."
      lowerQuote := "Reglugerð þessi, sem sett er samkvæmt heimild í 63. gr. laga nr. 100/2007, um almannatryggingar, og 14. gr. laga nr. 99/2007, um félagslega aðstoð, öðlast þegar gildi."
      rationale := "Heimild 63. gr. laga nr. 100/2007, um almannatryggingar (ásamt 14. gr. laga nr. 99/2007, um félagslega aðstoð), nýtt með reglugerð nr. 1494/2025 um uppbætur til lífeyrisþega."
      basis := .extracted },
    { id := "reg-del-116-2021-g68-to-970-2021"
      kind := .statutoryDelegation
      upper := ⟨IsLaw.Generated.Laws.S16.act_IS_A_2021_0116, "G68", some 313⟩
      lower := ⟨IsLaw.Generated.Regs.Active.act_IS_B_2021_0970, "R14_15.gr.", some 14⟩
      upperQuote := "Vísitalan skal hafa fullnægjandi áhættudreifingu, vera birt opinberlega og endurspegla nægjanlega viðkomandi markað."
      lowerQuote := "Vísitala endurspeglar nægjanlega viðkomandi markað samkvæmt 68. gr. laga nr. 116/2021"
      rationale := "Reglur 68. gr. laga nr. 116/2021, um verðbréfasjóði, um vísitölur sem vísitölusjóðir fylgja, útfærðar í 15. gr. reglugerðar nr. 970/2021 (sömu reglugerðar og kjarninn sannar að hafi tvær greinar merktar 17. gr.)."
      basis := .extracted }
  ]

/-- Öll tengsl við stjórnarskrá, við þjóðarétt, milli laga og við reglugerðir í sameinuðum Atlas. -/
def allHierarchyLinks : List HierarchyEdge :=
  (icelandCoreAtlas.map (·.links)).flatten ++ regDelegationLinks

/-! ## Samsettar setningar um Atlas, sannreyndar í kjarnanum -/

/-- Öll 19 stjórnarskrárakkerin í stjórnarskrá nr. 33/1944 eru í gildi og tilvitnanir þeirra ekki tómar. -/
theorem atlas_const_anchors_ok : constAnchors.all ConstAnchor.ok = true :=
  IsLaw.Norms.Stjornarskra.constAnchors_ok

/-- Allar 15 einingarnar standast `CoreLawModule.ok` (gildar `Loc`, heildstæð yfirlýst þekja greina,
    endapunktar `HierarchyEdge` í gildi og tilvitnanir ekki tómar). Sannað með samsetningu
    út frá fimm stoðareiningunum, sem hver um sig er sannreynd í kjarnanum. -/
theorem atlas_all_ok : icelandCoreAtlas.all CoreLawModule.ok = true := by
  simp only [icelandCoreAtlas, List.all_append, List.all_cons, List.all_nil, Bool.and_true]
  rw [IsLaw.Norms.Stjornarskra.stjornarskra_ok,
      IsLaw.Norms.PublicLaw.publicLaw_all_ok,
      IsLaw.Norms.RightsAndEea.rightsAndEea_all_ok,
      IsLaw.Norms.CoreSubstantive.coreSubstantive_all_ok,
      IsLaw.Norms.Radherraabyrgd.radherraabyrgd_ok]
  rfl

/-- Öll 5 framsalstengsl frá lögum til gildandi reglugerða tengja ákvæði í gildi með tilvitnunum sem eru ekki tómar. -/
theorem atlas_reg_delegations_ok : regDelegationLinks.all HierarchyEdge.ok = true := by
  decide +kernel

/-- Nákvæmar talningar í sameinuðum Atlas, sannaðar í kjarna Lean. -/
theorem atlas_module_count : icelandCoreAtlas.length = 15 := by decide +kernel

theorem atlas_const_anchor_count : constAnchors.length = 19 :=
  IsLaw.Norms.Stjornarskra.constAnchors_length

theorem atlas_article_count :
    icelandCoreAtlas.foldl (fun acc m => acc + m.accountedCount) 0 = 428 := by
  decide +kernel

theorem atlas_norm_count :
    icelandCoreAtlas.foldl (fun acc m => acc + m.normCount) 0 = 755 := by
  decide +kernel

theorem atlas_link_count : allHierarchyLinks.length = 88 := by
  decide +kernel

/-- Gerningar eininganna 15 eru innbyrðis ólíkir og `.live` í festu skyndimyndinni af Lagasafni 158a. -/
theorem atlas_all_modules_distinct :
    (icelandCoreAtlas.map (fun m => m.act.id.code)).eraseDups.length = 15 := by
  decide +kernel

theorem atlas_all_acts_live :
    icelandCoreAtlas.all (fun m => m.act.status == .live) = true := by
  decide +kernel

/-- Sérhver gerningur eininganna 15 í Atlas er í heildarskránni
    `CorpusIndex` yfir 1.724 lög í Lagasafni 158a (`lawsIndex`). -/
theorem atlas_all_acts_in_corpus_index :
    icelandCoreAtlas.all (fun m =>
      IsLaw.Generated.Laws.lawsIndex.shards.any (fun s => s.keys.contains m.act.id.numKey)) = true := by
  decide +kernel

/-- Sérhver eining í Atlas, önnur en stjórnarskráin, hefur a.m.k. ein tengsl (`HierarchyEdge`), sannreynd í kjarnanum,
    með efri endapunkt í stjórnarskrá nr. 33/1944 (`IS.A.1944.0033`). -/
theorem atlas_every_pillar_anchored_to_constitution :
    (icelandCoreAtlas.drop 1).all (fun m =>
      m.links.any (fun e => e.upper.act.id.code == "IS.A.1944.0033")) = true := by
  decide +kernel

/-- Heilleiki upprunamerkinga: sérhver regla (755) og sérhver stigveldistengsl (88) í
    Atlas eru merkt `Basis.extracted`; ekkert þeirra er merkt með sterkari grundvelli. -/
theorem atlas_honest_extracted_basis :
    icelandCoreAtlas.all (fun m =>
      m.coverage.items.all (fun it =>
        match it.disp with
        | .read rs => rs.all (fun n => n.basis == .extracted)
        | _ => true)) = true ∧
    allHierarchyLinks.all (fun e => e.basis == .extracted) = true := by
  constructor <;> decide +kernel

/-! ## Tengingar við skrá safnsins, sannaðar formgerðarvillur og `FrumvarpLint` í einu skrefi -/

/-- Tengir reglur Atlas við sannreyndu `CorpusIndex`-skrána yfir 1.724 lög í Lagasafni 158a. -/
theorem atlas_connects_corpus_index :
    IsLaw.Generated.Laws.lawsIndex.ok = true ∧
    IsLaw.Generated.Laws.lawsIndex.count = 1724 :=
  ⟨IsLaw.Generated.Laws.lawsIndex_ok, by decide +kernel⟩

/-- Lóðrétt tenging (skattlagning): 40. og 77. gr. stjórnarskrárinnar → lög nr. 90/2003, um tekjuskatt →
    tilvísun, sönnuð í kjarnanum, frá 49. gr. laga nr. 90/2003 til 84. gr. b laga nr. 161/2002, sem er ekki til. -/
theorem atlas_connects_tekjuskatt_fault :
    (Claim.missingSub IsLaw.Generated.Laws.S11.act_IS_A_2002_0161 "G84B").Holds :=
  IsLaw.Generated.Norms.Pilot.tekjuskatt_missing_84b_holds

/-- Lóðrétt tenging (reglugerðir): 68. gr. laga nr. 116/2021 → reglugerð nr. 970/2021 (`regDelegationLinks`) →
    tvítekin greinarmerking (17. gr. prentuð tvisvar) í reglugerð nr. 970/2021, sönnuð í kjarnanum. -/
theorem atlas_connects_reg970_dup_fault :
    (Claim.duplicateLabel IsLaw.Generated.Regs.Active.act_IS_B_2021_0970 "17. gr.").Holds :=
  IsLaw.Generated.Norms.Pilot.reg970_dup_17gr_holds

/-- Tenging í framkvæmd (`FrumvarpLint`): tengir fulla 57/57 þekju laga um mannvirki nr. 160/2010
    við frumvarpsgreininn í einu skrefi; kjarninn sannar að greinirinn skilar 5 athugasemdum fyrir
    uppdiktuðu drögin í sýnidæminu og `[]` fyrir endurskoðuðu drögin. -/
theorem atlas_connects_frumvarp_lint :
    (IsLaw.Amend.lintBill IsLaw.Tests.FrumvarpLintDemo.baselineWorld
      IsLaw.Tests.FrumvarpLintDemo.frumvarpOriginal).map (·.kind) =
      [.quoteNotFound, .duplicatePath, .refToRepealed, .changedReferent, .heimildChangedReferent] ∧
    IsLaw.Amend.lintBill IsLaw.Tests.FrumvarpLintDemo.baselineWorld
      IsLaw.Tests.FrumvarpLintDemo.frumvarpRevised = [] :=
  ⟨IsLaw.Tests.FrumvarpLintDemo.original_bill_findings,
   IsLaw.Tests.FrumvarpLintDemo.revised_bill_passes⟩

/-- Keyranleg tenging þvert á lög: tengir Atlas við almennar sannanir um stjórnarskrá nr. 33/1944
    og lög nr. 37/1993, 85/1997, 160/2010, 130/2011, 140/2012 og 90/2018. -/
theorem atlas_connects_admin_logic :
    IsLaw.Logic.AdminProcedure.allRuleLocs.all Loc.inForce = true ∧
    (∀ d : IsLaw.Logic.AdminProcedure.AdminDomain,
      IsLaw.Logic.AdminProcedure.judicialReviewAvailable d = true) :=
  ⟨IsLaw.Logic.AdminProcedure.all_rule_locs_in_force,
   fun d => (IsLaw.Logic.AdminProcedure.judicial_review_floor d).1⟩

/-- Tenging við greiningu frumvarpa á 158. löggjafarþingi: tengir Atlas við frumvörpin í 17. máli
    (lög nr. 160/2010) og 46. máli (lög nr. 90/2003), eins og þau eru sett fram í Lean og greind gagnvart
    útdrætti úr Lagasafni 158a. -/
theorem atlas_connects_real_althingi_bills :
    (IsLaw.Amend.lintBill IsLaw.Tests.RealAlthingiBillLint.mannvirki158aWorld
      IsLaw.Tests.RealAlthingiBillLint.bill158_17_asIntroduced).map (·.kind) =
      [.heimildChangedReferent, .heimildChangedReferent] ∧
    (IsLaw.Amend.lintBill IsLaw.Tests.RealAlthingiBillLint.tekjuskatt158aWorld
      IsLaw.Tests.RealAlthingiBillLint.bill158_46_asIntroduced).map (·.kind) =
      [.ambiguousQuote] :=
  ⟨IsLaw.Tests.RealAlthingiBillLint.bill158_17_catches_forgotten_heimild_shift,
   IsLaw.Tests.RealAlthingiBillLint.bill158_46_catches_ambiguous_58gr⟩

end IsLaw.Unified.Atlas
