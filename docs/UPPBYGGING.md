# Uppbygging

Hér er lýst hvernig Lean-kóðinn er skipulagður: kjarnatögin, gagnasneiðarnar, þekkingarfræðilega líkanið (hvað telst sannað) og
villulíkanið. Skipanir og dæmi um fyrirspurnir eru í [NOTKUN.md](NOTKUN.md). Almenn skýring á því hvað felst í að formfæra
lög í Lean, með dæmum og afmörkun á því hvað er sannað og hvað ekki, er í [FORMFAERSLA.md](FORMFAERSLA.md).

## Meginhugmynd

Safnið lýsir **einni fastri útgáfu** íslensks réttar: Lagasafni 158a með viðmiðunardegi 1. október 2026
([`IsLaw/Generated/Manifest.lean`](../IsLaw/Generated/Manifest.lean)), ásamt gildandi reglugerðum. Lagasaga er ekki rakin.
Brottfallin lög og ákvæði eru varðveitt sem stubbar merktir `.repealed`, svo greina megi tilvísun í brottfallinn rétt frá tilvísun í
eitthvað sem aldrei hefur verið til. Hver sönnun í gagnaeiningunum er gerð með `decide +kernel` á Bool-prófurum (`Ref.ok`, `Fault.ok`,
`CoreLawModule.ok`, `CorpusIndex.ok` o.s.frv.), þannig að kjarninn reiknar prófarana á gögnunum sjálfum. Almennar setningar um
kjarnatögin (t.d. `Ref.ok_sound`, `Cert.sound` og `Proved.sound`) eru sannaðar með hefðbundnum sönnunaraðferðum Lean. Safnið notar
eingöngu grunnsöfn Lean 4.36.0 (e. *core*), hvorki Mathlib né aðra Lake-pakka.

## Kjarnatög (`IsLaw/Kernel/`)

### Auðkenni og formgerð ([`Basic.lean`](../IsLaw/Kernel/Basic.lean))

| Tag | Hlutverk |
|---|---|
| `GazetteSeries` | Deild Stjórnartíðinda: `A` (lög), `B` (reglugerðir), `C` (samningar), `dated`, `eu`. Deildin er hluti af auðkenni, svo *lög nr. X/ÁÁÁÁ* og *reglugerð nr. X/ÁÁÁÁ* rekast aldrei á. |
| `ActId` | `series`, `code` (t.d. `IS.A.2010.0160`) og `numKey = ár * 10000 + nr` (t.d. `20100160`). Tölulykillinn heldur reiknikostnaði kjarnans við sannanir um vísinn í lágmarki. |
| `Status` | `live` (í gildi), `repealed` (fallið úr gildi), `reissued (successor)` (endurútgáfa) eða `unknown`. |
| `Provision` | `node` (varanlegt staðbundið auðkenni), `path` (stöðluð slóð, t.d. `G17` eða `G9/M1`), `printed` (prentað heiti, t.d. `"17. gr."`), `markupId`, `trust` (`explicitMarkup` eða `positional`) og `status`. |
| `Act` | `id`, `lawKey`, `numberYear`, `title`, `sourceSha` (SHA-256 frumtextans), `decoder`, `status` og `provisions`. Hjálparföll: `has`, `live`, `countPath`, `countPrinted`, `isRepealedAt`. |
| `Loc` | `(act, path, idx)`, bendir á eitt ákvæði (`idx = none` og `path = ""` merkir lögin í heild). `valid` merkir að ákvæðið sé til á þeim stað; `inForce` að það sé til og að bæði lögin og ákvæðið séu `.live`. Setningarnar `Loc.valid_has` og `Loc.inForce_live` tengja þessar athuganir við `Act.has` og `Act.live`. |
| `Ref` | Tilvísun `src → dst` ásamt tilvitnuðum orðum. `Ref.ok = src.valid && dst.inForce`; réttmæti sannað með `Ref.ok_sound`. |
| `ReleaseManifest` | Auðkenni útgáfunnar: útgáfuauðkenni, útgáfumerki, viðmiðunardagur og fjöldi frumheimilda. |

Slóðir: greinar laga eru `G<n>` (`G84B` er *84. gr. b*), málsgreinar `G<n>/M<k>` (*k. mgr.*) og `""` merkir lögin í heild. Málsgreinar eru teknar eftir auðkennum
Lagasafns (`G7M1`, `G7M2`, …) og standa aftast í ákvæðalista hverra laga, á eftir greinunum. Eldra
reglugerðasafnið notar slóðir á borð við `R0_1.gr.`, sjá [hér að neðan](#tvö-reglugerðasöfn).

### Vísir laga og sönnun á því að lög séu ekki til ([`Index.lean`](../IsLaw/Kernel/Index.lean))

Til að sanna að tiltekin lög séu *ekki* til þarf tvennt: lykillinn er hvergi í vísinum og vísirinn nær yfir alla útgáfuna.
`IndexShard` geymir stranglega raðaðan lista tölulykla með mörkunum `prevMax`/`nextMin`. `IndexShard.matchesActs` tengir lykla
hverrar sneiðar við `Act`-skilgreiningarnar í sömu einingu. `CorpusIndex.ok` sannreynir að deildir samræmist, að fyrsta sneiðin
byrji á 0, að sneiðarnar séu samfelldar og að heildarfjöldinn sé nákvæmur.
[`IsLaw/Generated/Laws/Index.lean`](../IsLaw/Generated/Laws/Index.lean) skilgreinir `lawsIndex` (1.724 lög), sannar `lawsIndex_ok`
og hefur sýnisvottorð um að lög nr. 999/2099 séu ekki til (`sampleAbsent_holds`).

### Textaathuganir ([`Words.lean`](../IsLaw/Kernel/Words.lean))

`occurs` er formgerðarleit að hlutstreng í `List Char`. `parensUnbalancedIs` kannar jafnvægi sviga með tilliti til íslenskra
gæsalappa („…“) og upptalningarmerkja á borð við `1)`, `a)` og `ii)`.

### Reglur og þekja ([`Norm.lean`](../IsLaw/Kernel/Norm.lean))

| Tag | Hlutverk |
|---|---|
| `NKind` | 14 tegundir reglna: skylda, bann, heimild, valdheimild, réttindi, undanþága, skilgreining, viðurlög, réttaráhrif, stofnun eða skipan, fjárveiting, málsmeðferð, markmið og annað. |
| `NSub` | Íslenskar undirtegundir: `reglugerdarheimild`, `gjaldtokuheimild`, `skattlagning`, `stjornvaldsakvordun`, `stjornvaldssekt`, `refsiakvaedi`, `kaeruheimild`, `gildistaka`, `lagaskil`, `logfesting`, `innleidingarakvaedi`, `almennt`. |
| `Norm` | Ein skráð túlkun: `who`, `what`, `cond`, `exc`, `when_`, `scope`, `refs : List Loc`, `quote` (orðrétt tilvitnun) og `basis`. |
| `Disposition` | Afgreiðsla eins ákvæðis: `read rules`, `noNorm reason`, `unread` eða `disputed note`. |
| `NormItem` / `NormItem.ok` | `Loc` ásamt afgreiðslu. `ok` krefst sömu laga, að `loc.valid` standist og, fyrir `read`, að hver tilvitnun sé ekki tóm og að hver `ref` standist `Loc.valid`. |
| `Coverage` | `act`, `items` og `worded` (vísar allra ákvæða með texta). `Coverage.ok` sannreynir öll atriði. `Coverage.complete` sannreynir að hvert ákvæði með texta komi fyrir, í réttri röð, meðal staðsetninga atriðanna. |

`Norm` er **gögn**, ekki sönnun á merkingu. Kjarninn sannreynir hvar reglan er staðsett og á hvað hún vísar, ekki hvað hún segir.

### Tengsl og einingar ([`Hierarchy.lean`](../IsLaw/Kernel/Hierarchy.lean))

| Tag | Hlutverk |
|---|---|
| `ConstAnchor` | Nafngreind stoð stjórnarskrárinnar, fest við `Loc` í gildi í `IS.A.1944.0033`, með tilvitnun sem ekki er tóm. |
| `HierarchyEdgeKind` | `constitutionalMandate`, `constitutionalConstraint`, `internationalBridge`, `statutoryDelegation`, `statutoryCrossLink`. |
| `HierarchyEdge` | Tögð tengsl milli efri (`upper`) og neðri (`lower`) `Loc`, með texta beggja megin (tilvitnun eða tilvísun til ákvæðis), rökstuðningi og `basis`. `ok` merkir að báðir endapunktar standist `inForce` og að hvorugur textinn sé tómur. |
| `CoreLawModule` | `act`, `coverage` og `links`. `ok` merkir að lögin í þekjunni samræmist, að `Coverage.ok` og `Coverage.complete` standist og að öll tengsl standist `ok`. Þetta er sú eining sem hver sneið sannreynir. |

### Frumvarpsgreinir ([`IsLaw/Amend/Lint.lean`](../IsLaw/Amend/Lint.lean))

Frumvarpsgreinirinn beitir breytingarfyrirmælum (`AmendOp`: `replaceText`, `insertProvision`, `deleteProvision`,
`repealProvision`, `renumber`, `retargetRef`) á `LintWorld`, þ.e. útgáfuna. Hann skilar athugasemdum af tegundinni `LintKind`:
`targetNotFound`, `ambiguousTarget`, `quoteNotFound`, `ambiguousQuote`, `duplicatePath`, `danglingRef`, `refToRepealed`,
`changedReferent`, `heimildTargetMissing`, `heimildChangedReferent`. `applyBillStrict` er ströng aðgerð (stöðvast við fyrstu
villu) en `lintBill` heldur áfram og skilar öllum athugasemdum. Greinirinn vinnur á einni útgáfu og rekur ekki lagasögu.

## Þekkingarfræðilegt líkan

Meginreglan: **`Proved`-gildi verður aðeins smíðað úr kjarnavottorði.**
Sjá [`Epistemic.lean`](../IsLaw/Kernel/Epistemic.lean).

- `Claim` er lokað mengi fullyrðinga: `refResolves`, `missingSub`, `repealedAt`, `inactiveTarget`, `reissuedTarget`, `actAbsent`,
  `duplicatePath`, `duplicateLabel`, `unbalancedParen`, `quotePresent`. `Claim.Holds` gefur nákvæma `Prop`-merkingu hverrar
  fullyrðingar.
- `Cert c` er lokað þrepað tag (e. *inductive type*) vottorða. Hver smiður krefst sönnunar á Bool-prófara. **Enginn smiður tekur við `Basis` eða
  `Attestation`.** `Cert.sound : Cert c → c.Holds`.
- `Proved c` hjúpar `Cert c` og `Proved.sound` gefur `c.Holds`.
- `Attestation b` er sérstök skrá, auðkennd með `Basis`: `officialEditorial`, `courtHolding`, `echrRuling`, `ombudsmanOpinion`,
  `corroborated`, `extracted`, `manualOverride`, `ocrTranscript`. Ekkert fall breytir henni í `Proved`; sé hún notuð þar sem `Proved`
  er krafist kemur upp tagvilla.
- Tveir ásar eru óháðir: `Bindingness` (birtur texti Stjórnartíðinda, ritstýrð samantekt, bindandi dómur, leiðbeinandi, óbindandi)
  og `Outcome` (`proved`, `mechanical`, `attested`, `disputed`, `indeterminate`).

Af taginu einu má því ráða hvort fullyrðing sé kjarnasönnuð staðreynd um útgáfuna eða merkt túlkun. Merki á borð við `.extracted`
eða `.corroborated` segja til um stöðu túlkunar en fela ekki í sér sönnun á því að túlkunin sé rétt.

## Villulíkan

Skilgreint í [`Fault.lean`](../IsLaw/Kernel/Fault.lean). `Fault` skráir:

- `kind`: eina af tegundunum í `FaultKind`, t.d. `danglingAct`, `danglingArticle`, `danglingSubdivision`, `refToRepealedAct`,
  `refToRepealedProvision`, `refToReissuedAct`, `duplicateDesignation`, `unbalancedParens`, `heimildMissingTarget`,
  `heimildChangedReferent` og `contradiction`.
- `families`: flokkun (`reference`, `numbering`, `wording`, `logic`, `outdated`, `authority`, `consolidation`, `temporal`, `eea`).
- `bindingness` og `outcome`.
- `site` (tilvísandi `Loc`) og `words` (orðréttur texti).
- `evidence`: kjarnavitni (`missingSub`, `repealedTarget`, `notInIndex`, `reissuedAct`, `duplicatePath`, `duplicateLabel`,
  `parens`) eða `attested b att`.
- Stutt samantekt á íslensku.

`Fault.ok` stenst þegar allt eftirfarandi stenst:

1. `site.valid`.
2. `words` er ekki tómt.
3. `kind.accepts evidence`. Hver tegund leyfir aðeins tiltekin sönnunargögn. Til dæmis krefst `refToRepealedAct` vitnisins
   `repealedTarget` á lögin í heild, og `contradiction` verður aldrei studd með `repealedTarget`.
4. `evidence.check words`. Vitnið er reiknað: slóðin er í raun ekki til, er í raun `.repealed` o.s.frv.
5. `outcome = .proved` aðeins ef sönnunargögnin eru kjarnavitni (`Evidence.isProved`). Þannig er komið í veg fyrir að niðurstöðuflokkun
   sé ýkt.

`Evidence.toProved` breytir sannreyndu formgerðarvitni í raunverulegt `Proved`-gildi. Villuvottorð í
[`IsLaw/Tests/`](../IsLaw/Tests) og [`IsLaw/Generated/Faults/`](../IsLaw/Generated/Faults) eru sönnuð með `decide +kernel` yfir
`Fault.ok`.

Kjarnasönnuð villa vottar **stöðu í útgáfunni**: að ákvæðið sem vísað er til sé ekki til eða sé skráð fellt brott á tilgreindum stað,
eða að sama greinarnúmer komi tvisvar fyrir.
Hún vottar ekki hvað löggjafinn ætlaði sér með tilvísuninni né hvaða réttaráhrif villan hefur.

## Gagnasneiðar

| Einingar | Efni | Í sjálfgefnu markmiði? | Sannreynt með |
|---|---|---|---|
| `Generated/Laws/S00`–`S17` + `Index.lean` | Beinagrind allra 1.724 laga Lagasafns (greinar og málsgreinar, staða, SHA-256), `shard_matches_acts`, `lawsIndex_ok` | já | `lake build`, `tools/audit.sh` |
| `Generated/Refs/R00`–`R08` | 2.236 staðfestar tilvísanir, `refs_all_ok` | já | `lake build`, `tools/audit.sh` |
| `Generated/Faults/F00`–`F02` | 177 formgerðarvillur, `faults_all_ok` | já | `lake build`, `tools/audit.sh` |
| `Generated/Regs/Active.lean` | 292 gildandi reglugerðir (eldra safn) | já | `lake build` |
| `Generated/Norms/Pilot.lean` | Sýnisþekja, valin vottorð og tögð `Attestation`-gildi | já | `lake build`, `tools/audit.sh` |
| `Generated/Statutes/V000`–`V271` | 777 lög sem `CoreLawModule` (um 70 MB) | **nei** | `tools/build-shards.sh` |
| `Generated/Regs/Corpus/R000`–`R027` | Beinagrind 3.303 reglugerða (`acts_count`) | **nei** | `tools/build-reg-shards.sh` (byggt) |
| `Generated/Regulations/RV000`–`RV512` | 3.303 reglugerðir sem `CoreLawModule` (um 111 MB) | **nei** | `tools/build-reg-shards.sh` |

Hver reglusneið (`V*.lean`, `RV*.lean`) flytur inn `IsLaw.Kernel.Hierarchy` og þær beinagrindareiningar sem tengsl hennar vísa til.
Hún inniheldur `items_*`-lista, eitt `mod_*` (`CoreLawModule`) fyrir hver lög eða hverja reglugerð, listann `modules` og eftirfarandi
setningar:

```lean
theorem shard_all_ok         : modules.all CoreLawModule.ok = true := by decide +kernel
theorem shard_act_count      : shardActCount = 1 := by decide +kernel
theorem shard_article_count  : shardArticleCount = 50 := by decide +kernel
theorem shard_norm_count     : shardNormCount = 221 := by decide +kernel
theorem shard_link_count     : shardLinkCount = 9 := by decide +kernel
theorem shard_norm_ref_count : shardNormRefCount = 21 := by decide +kernel
```

(Gildin eru úr `V055`, sem geymir stjórnsýslulög nr. 37/1993.)

Sneiðarnar eru vísvitandi utan sjálfgefna markmiðsins. Samtals eru þær um 181 MB af Lean-kóða og það væri tímafrekt og minnisfrekt að
byggja þær allar í `.olean`-skrár. Skrifturnar senda því hverja sneið í eigið `lake env lean --stdin`-ferli, bæta við
`#print axioms ...shard_all_ok` og hafna hverri frumsendu utan `{propext, Classical.choice, Quot.sound}`. Engin `.olean`-skrá er
skrifuð. Að lokum eru talningar sneiðanna lagðar saman; kjarninn hefur þá þegar sannreynt hverja talningarsetningu við yfirferð sneiðarinnar.

Umfang athugananna:

- `tools/audit.sh` keyrir `#print axioms` á lykilsetningar: réttmætissetningar kjarnataganna, `shard_matches_acts`, `refs_all_ok`,
  `faults_all_ok` og fastan lista setninga úr `Norms`, `Unified`, `Logic` og `Tests`. Hún nær ekki til `Statutes`, `Regulations`
  eða `Regs/Corpus`.
- Sneiðaskrifturnar kanna frumsendur `shard_all_ok`. Talningarsetningarnar eru yfirfarnar um leið og þar með sannreyndar af kjarnanum.
  Setningarnar `acts_count` í `Regs/Corpus` eru sannreyndar þegar einingarnar eru byggðar.
- Leit að bannorðum (`sorry`, `admit`, `native_decide`, `axiom`, `implemented_by`, `@[extern`) nær til allra `.lean`-skráa.

## Tvö reglugerðasöfn

Í safninu eru tvö aðskilin reglugerðasöfn með ólík auðkenni:

| | `Generated/Regs/Active.lean` | `Generated/Regs/Corpus/` + `Generated/Regulations/` |
|---|---|---|
| Stærð | 292 gildandi reglugerðir | 3.303 reglugerðir |
| Kóðar | `IS.B.ÁÁÁÁ.NNNN` | `IS.R.ÁÁÁÁ.NNNN` |
| Slóðir | á forminu `R0_1.gr.` | á forminu `G1` |
| Notað af | kjarnatögum, reglugerðarheimildum atlassins, formgerðarvillum og tengslum lagasneiða | reglugerðasneiðum og villulistum reglugerða |

Bæði söfnin nota `GazetteSeries.B`. Þar sem kóðarnir eru ólíkir er sama reglugerð í hvoru safni um sig sérstakt `Act`-gildi.
Söfnin hafa ekki verið sameinuð.

## Grunnlöggjöf og atlas

- [`IsLaw/Norms/`](../IsLaw/Norms): `CoreLawModule` fyrir stjórnarskrá lýðveldisins Íslands nr. 33/1944 (81 grein, 19 stoðir),
  almennan stjórnsýslurétt (stjórnsýslulög nr. 37/1993, lög nr. 15/2005 um Stjórnartíðindi og Lögbirtingablað, lög nr. 85/1997 um
  umboðsmann Alþingis og upplýsingalög nr. 140/2012), mannréttindi og EES (lög nr. 2/1993 um Evrópska efnahagssvæðið, lög nr. 62/1994
  um mannréttindasáttmála Evrópu og lög nr. 90/2018 um persónuvernd og vinnslu persónuupplýsinga), kjarnalöggjöf (lög nr. 160/2010 um
  mannvirki, almennan hluta almennra hegningarlaga nr. 19/1940 og kjarnaákvæði laga nr. 90/2003 um tekjuskatt, laga nr. 100/2007 um
  almannatryggingar, laga nr. 2/1995 um hlutafélög og laga nr. 161/2002 um fjármálafyrirtæki) og lög nr. 4/1963 um ráðherraábyrgð.
  Túlkun reglna í þessum einingum er einnig gögn en ekki kjarnasönnun á merkingu.
- [`IsLaw/Logic/AdminProcedure.lean`](../IsLaw/Logic/AdminProcedure.lean): keyranlegt líkan af stjórnsýslukæru og endurskoðun
  (endurskoðunarvald dómstóla, kærufrestir, ytri tímamörk síðbúinnar kæru og krafa um tæmingu kæruleiða áður en leitað er til umboðsmanns
  Alþingis), með almennum sönnunum yfir `Loc` í gildi. Sannanirnar fjalla um líkanið, og líkanið felur í sér eina túlkun ákvæðanna.
- [`IsLaw/Unified/Atlas.lean`](../IsLaw/Unified/Atlas.lean): `constAnchors` (19), `icelandCoreAtlas` (15 einingar),
  `regDelegationLinks` og `allHierarchyLinks` (88), ásamt setningum sem tengja þau við vísi laga, villuvottorð, frumvarpsgreininn,
  stjórnsýslulíkanið og greiningu raunverulegra frumvarpa. `atlas_honest_extracted_basis` sannreynir að grundvöllur túlkana sé ekki
  ýktur.
