# lean-icelandic-law

Gildandi íslensk lög og reglugerðir formfærð í Lean 4 og yfirfarin af Lean-kjarnanum.

Safnið byggist á einni fastri útgáfu íslensks réttar, **Lagasafni 158a (1. október 2026)**, ásamt gildandi reglugerðum. Lög og
reglugerðir eru sett fram sem Lean-gögn: lög, greinar, málsgreinar, reglur (e. *norms*), tengsl milli réttarheimilda og
tilvísanir. Lean-kjarninn sannreynir formgerð gagnanna: að hver staðsetning sé til í útgáfunni, að endapunktar tengsla séu í gildi, að tilvísanir og tengsl leysist,
að talningar og þekja séu nákvæmar og að hvert villuvottorð standist. Markmiðið er sannreynanlegt kort af íslenskum rétti sem unnt er
að leita í og sem dregur fram tilvísanir sem leysast ekki og aðra annmarka á gildandi lagatexta.

**Niðurstöðuvefur:** https://lean-icelandic-law.vercel.app/

**Hvað þýðir að formfæra lög í Lean?** Skýringar með dæmum, hvað er sannað og hvað ekki, og til hvers má nota safnið: [docs/FORMFAERSLA.md](docs/FORMFAERSLA.md).

## Helstu tölur

| Atriði | Fjöldi | Heimild |
|---|---|---|
| Lög í Lagasafni 158a (beinagrind og vísir) | **1.724** lög, þar af 953 í gildi og 771 fallin úr gildi | [`results/summary.json`](results/summary.json) |
| Lagasneiðar (e. *shards*) yfirfarnar af kjarnanum | **272 / 272** standast, með ströngum hvítlista frumsendna | [`results/build-log.txt`](results/build-log.txt) |
| Lög með formfærðum reglum (lagasneiðar `V000`–`V271`) | **777** lög, **20.859** greinar, **116.215** reglur | [`results/build-log.txt`](results/build-log.txt) |
| Tengsl og tilvísanir í lögum | **4.392** tengsl (`HierarchyEdge`), **20.318** tilvísanir úr reglum | [`results/build-log.txt`](results/build-log.txt) |
| Reglugerðasneiðar yfirfarnar af kjarnanum | **513 / 513** standast, með ströngum hvítlista frumsendna | [`results/build-log-regs.txt`](results/build-log-regs.txt) |
| Reglugerðir í safninu | **3.303** reglugerðir, **36.429** greinar, **176.067** reglur | [`results/build-log-regs.txt`](results/build-log-regs.txt) |
| Tengsl og tilvísanir í reglugerðum | **9.435** tengsl, **28.323** tilvísanir úr reglum | [`results/build-log-regs.txt`](results/build-log-regs.txt) |
| Staðfestar tilvísanir í gildandi ákvæði | **2.236** | [`results/summary.json`](results/summary.json) |
| Kjarnasannaðar formgerðarvillur | **177** | [`results/faults.jsonl`](results/faults.jsonl), [`results/summary.json`](results/summary.json) |
| Tilvísunarvillur milli laga | **10**, þar af 4 með kjarnavottorði | [`results/cross_law_faults.csv`](results/cross_law_faults.csv) |
| Innri tilvísunarvillur í lögum | **11**, þar af 9 með kjarnavottorði | [`results/internal_faults.csv`](results/internal_faults.csv) |
| Óleystar tilvísanir reglugerða til laga | **1.859** | [`results/reg_law_faults.csv`](results/reg_law_faults.csv) |
| Tilvísanir reglugerða í brottfallnar reglugerðir | **615** | [`results/reg_reg_faults.csv`](results/reg_reg_faults.csv) |
| Innri villur í reglugerðum | **44** | [`results/regs_internal_faults.csv`](results/regs_internal_faults.csv) |
| Frumvörp á 158. löggjafarþingi greind í Lean | **2** frumvörp, **3** athugasemdir frumvarpsgreinis | [`results/real_bills_lint.json`](results/real_bills_lint.json) |
| Skilgreind hugtök í lögum | **2.455** hugtök í 161 lögum | [`results/defined_terms.json`](results/defined_terms.json) |

Nánar er fjallað um niðurstöðurnar í kaflanum [Helstu niðurstöður](#helstu-niðurstöður) hér að neðan og á
[niðurstöðuvefnum](https://lean-icelandic-law.vercel.app/).

## Hvað sannreynir kjarninn?

Allar sannanir í gagnaeiningunum eru gerðar með `decide +kernel` á Bool-prófurum, þannig að kjarninn reiknar prófarana á gögnunum
sjálfum. Almennar setningar, t.d. réttmætissetningar kjarnataganna í `IsLaw/Kernel/` (m.a. `Epistemic.lean` og `Fault.lean`) og
setningar í `Logic/AdminProcedure.lean`, eru sannaðar með hefðbundnum sönnunaraðferðum Lean. Engin `sorry`, ekkert `native_decide`
og engar sérsmíðaðar frumsendur eru notaðar. Hver sannreynd setning má aðeins byggja á frumsendunum `propext`, `Classical.choice`
og `Quot.sound`.

Lean-kjarninn sannreynir eftirfarandi um gögnin:

- **Staðsetningar eru til og endapunktar tengsla í gildi.** Hver staðsetning reglu, hver tilvísun og hver endapunktur tengsla vísar á ákvæði sem er til í
  útgáfunni. Endapunktar tengsla verða auk þess að vera í gildi (bæði lögin og ákvæðið).
- **Tilvísanir og tengsl leysast.** `Ref.ok`, `NormItem.ok` og `HierarchyEdge.ok` standast fyrir hvert atriði.
- **Þekja er tæmandi.** Hver grein með texta hefur skráða afgreiðslu (`read`, `noNorm`, `unread` eða `disputed`) og ekkert er
  hlaupið yfir (`Coverage.complete`).
- **Talningar eru nákvæmar.** Fjöldi laga, greina, reglna, tengsla og tilvísana í hverri sneið er sannaður. Vísir Lagasafns
  (1.724 lög) er raðaður, samfelldur og nákvæmur að fjölda, svo unnt er að sanna að tiltekin lög séu ekki til.
- **Villuvottorð standast.** Tegund hverrar villu samræmist sönnunargögnum hennar og sönnunargögnin standast: ákvæðið sem vísað er til er í
  raun ekki til í útgáfunni eða er þar skráð fellt brott, eða sama greinarnúmer kemur tvisvar fyrir.
- **Þekkingarfræðileg mörk haldast.** Túlkun sem merkt er `Basis` (t.d. `.extracted` eða `.corroborated`) eða `Attestation` getur
  aldrei orðið að `Proved`-gildi. Tilraun til þess veldur tagvillu (e. *type error*).

Kjarninn sannar **ekki** lagalega merkingu. Efnisleg túlkun reglna (hver ber skyldu, hvað er skylt, skilyrði og undantekningar) er
gögn sem fylgja ákvæðunum. Kjarninn sannreynir hvar túlkunin er staðsett og á hvað hún vísar, en ekki að hún sé rétt lögskýring.
Vottorð um villu staðfestir stöðu í útgáfunni (t.d. að grein sé ekki til) en ekki hvaða réttaráhrif villan hefur. Allar niðurstöður
miðast við Lagasafn 158a; síðari lagabreytingar kunna að hafa lagfært einstök atriði.

Nánar er fjallað um þessi mörk í [docs/UPPBYGGING.md](docs/UPPBYGGING.md#þekkingarfræðilegt-líkan).

## Flýtileiðbeiningar

```bash
# 1. Setja upp elan (útgáfustjóra Lean). Skráin lean-toolchain festir leanprover/lean4:v4.36.0.
curl https://elan.lean-lang.org/elan-init.sh -sSf | sh
source "$HOME/.elan/env"

# 2. Sækja safnið og byggja sjálfgefið markmið (kjarnatög, beinagrind laga, tilvísanir, villur,
#    grunnlöggjöf, prófanir og atlas).
git clone https://github.com/legalcode-md/lean-icelandic-law.git
cd lean-icelandic-law
lake build

# 3. Úttekt: bannorð (sorry, native_decide o.fl.) og hvítlisti frumsendna á lykilsetningum.
bash tools/audit.sh

# 4. Full sannprófun allra sneiða (hver sneið í eigin ferli).
bash tools/build-shards.sh 6      # 272 lagasneiðar
bash tools/build-reg-shards.sh 8  # 513 reglugerðasneiðar
```

**Athugið:** Full sannprófun sneiða krefst **a.m.k. 32 GB vinnsluminnis**; stærsta sneiðin þarf um 17 GB. Fækkið samhliða verkum
(talan á eftir skriftunni) ef minni þrýtur. Skrifturnar skrifa yfir `results/build-log.txt` og `results/build-log-regs.txt`;
berið saman við skráðar niðurstöður með `git diff results/`.

Ítarlegri leiðbeiningar, áætlaður keyrslutími og dæmi um fyrirspurnir í Lean eru í [docs/NOTKUN.md](docs/NOTKUN.md).

## Uppbygging safnsins

| Slóð | Efni |
|---|---|
| [`IsLaw.lean`](IsLaw.lean) | Rót sjálfgefna markmiðsins. Flytur inn kjarnatög, frumvarpsgreini, beinagrind, grunnlöggjöf, prófanir og atlas. |
| [`IsLaw/Kernel/`](IsLaw/Kernel) | Kjarnatög: `Act`, `Provision`, `Loc`, `Ref`, vísir laga, `Cert`/`Proved`/`Attestation`, villuskrá (`Fault`), reglur og þekja (`Norm`, `NormItem`, `Coverage`) og tengsl (`HierarchyEdge`, `CoreLawModule`). |
| [`IsLaw/Generated/Laws/`](IsLaw/Generated/Laws) | Beinagrind allra 1.724 laga Lagasafns 158a (`S00`–`S17`), með greinum og málsgreinum (73.529 ákvæði), og samfelldur vísir (`Index.lean`). |
| [`IsLaw/Generated/Statutes/`](IsLaw/Generated/Statutes) | Lagasneiðar `V000`–`V271`: 777 lög sem `CoreLawModule`. Ekki hluti af sjálfgefnu markmiði. |
| [`IsLaw/Generated/Regs/Corpus/`](IsLaw/Generated/Regs/Corpus) | Beinagrind 3.303 reglugerða (`R000`–`R027`). Ekki hluti af sjálfgefnu markmiði. |
| [`IsLaw/Generated/Regulations/`](IsLaw/Generated/Regulations) | Reglugerðasneiðar `RV000`–`RV512`. Ekki hluti af sjálfgefnu markmiði. |
| [`IsLaw/Generated/Regs/Active.lean`](IsLaw/Generated/Regs/Active.lean) | Eldra safn 292 gildandi reglugerða sem kjarninn og atlasinn nota. |
| [`IsLaw/Generated/Refs/`, `Faults/`, `Norms/`](IsLaw/Generated) | 2.236 staðfestar tilvísanir, 177 kjarnasannaðar formgerðarvillur og sýnisvottorð. |
| [`IsLaw/Generated/Manifest.lean`](IsLaw/Generated/Manifest.lean) | Auðkenni útgáfunnar (Lagasafn 158a, viðmiðunardagur 1. október 2026). |
| [`IsLaw/Norms/`](IsLaw/Norms) | Grunnlöggjöf: stjórnarskrá lýðveldisins Íslands nr. 33/1944, almennur stjórnsýsluréttur, mannréttindi og EES, kjarnalöggjöf og lög nr. 4/1963 um ráðherraábyrgð. |
| [`IsLaw/Logic/AdminProcedure.lean`](IsLaw/Logic/AdminProcedure.lean) | Keyranlegt líkan af stjórnsýslukæru og endurskoðun þvert á lög, með almennum sönnunum. |
| [`IsLaw/Amend/Lint.lean`](IsLaw/Amend/Lint.lean) | Frumvarpsgreinir sem beitir breytingarfyrirmælum frumvarps á útgáfuna og greinir annmarka. |
| [`IsLaw/Tests/`](IsLaw/Tests) | Vottorð um tilvísunarvillur milli laga og innan laga, vottorð um tilvísanir til málsgreina sem ekki eru til, greining raunverulegra frumvarpa á Alþingi og sýnidæmi frumvarpsgreinis. |
| [`IsLaw/Unified/Atlas.lean`](IsLaw/Unified/Atlas.lean) | Tengir saman stjórnarskrá, 15 kjarnaeiningar, reglugerðarheimildir og prófanir. |
| [`tools/`](tools) | `audit.sh` (úttekt), `build-shards.sh` og `build-reg-shards.sh` (sannprófun sneiða). |
| [`results/`](results) | Birtar niðurstöður: sannprófunarskrár, villulistar og samantektir. |
| [`site/`](site) | Kyrrstæður niðurstöðuvefur. |
| [`docs/`](docs) | [Formfærsla laga í Lean](docs/FORMFAERSLA.md), [uppbygging](docs/UPPBYGGING.md) og [notkun](docs/NOTKUN.md). |

## Helstu niðurstöður

### Tilvísunarvillur milli laga

Tíu tilvísanir í Lagasafni 158a vísa til ákvæðis annarra laga sem ekki er til eða hefur verið fellt brott í útgáfunni. Allar tíu
hafa kjarnavottorð: fjórar varða heila grein ([`IsLaw/Tests/CrossLawValidation.lean`](IsLaw/Tests/CrossLawValidation.lean)) og
sex varða málsgrein ([`IsLaw/Tests/ParagraphFaultCerts.lean`](IsLaw/Tests/ParagraphFaultCerts.lean)). Listinn er í
[`results/cross_law_faults.csv`](results/cross_law_faults.csv).

| Tilvísandi ákvæði | Tilvísun | Staða í útgáfunni | Kjarnavottorð |
|---|---|---|---|
| 5. gr. laga nr. 151/1996 | 2. mgr. 7. gr. laga nr. 116/2006 um stjórn fiskveiða | málsgrein ekki til | já |
| 6. gr. laga nr. 151/1996 | 2. mgr. 7. gr. laga nr. 116/2006 um stjórn fiskveiða | málsgrein ekki til | já |
| 11. gr. laga nr. 66/1998 | 4. mgr. 11. gr. lyfjalaga nr. 100/2020 | málsgrein ekki til | já |
| 48. gr. laga nr. 90/2003 um tekjuskatt | 5. gr. laga nr. 38/1990 um stjórn fiskveiða | grein ekki til | já |
| 49. gr. laga nr. 90/2003 um tekjuskatt | 84. gr. b laga nr. 161/2002 um fjármálafyrirtæki | grein ekki til | já |
| 15. gr. b laga nr. 116/2006 um stjórn fiskveiða | 1. mgr. 9. gr. jarðalaga nr. 81/2004 | grein felld brott | já |
| 20. gr. laga nr. 17/2013 | 17. gr. laga nr. 161/2002 um fjármálafyrirtæki | grein felld brott | já |
| 48. gr. laga nr. 61/2013 | 4. mgr. 11. gr. laga nr. 7/1998 um hollustuhætti og mengunarvarnir | málsgrein ekki til | já |
| 2. gr. laga nr. 84/2018 | 7. mgr. 7. gr. lyfjalaga nr. 100/2020 | málsgrein ekki til | já |
| 55. gr. laga nr. 14/2022 | 3. mgr. 9. gr. lyfjalaga nr. 100/2020 | málsgrein ekki til | já |

### Innri tilvísunarvillur í lögum

Ellefu tilvísanir innan sömu laga vísa til greinar eða málsgreinar sem ekki er til eða hefur verið felld brott. Allar hafa
kjarnavottorð: níu varða heila grein ([`IsLaw/Tests/InternalFaultCerts.lean`](IsLaw/Tests/InternalFaultCerts.lean)) og tvær
varða málsgrein ([`IsLaw/Tests/ParagraphFaultCerts.lean`](IsLaw/Tests/ParagraphFaultCerts.lean)). Heildarlistinn er
í [`results/internal_faults.csv`](results/internal_faults.csv).

| Lög | Tilvísandi ákvæði | Tilvísun | Staða í útgáfunni | Kjarnavottorð |
|---|---|---|---|---|
| Almenn hegningarlög nr. 19/1940 | 73. gr. og 266. gr. | 47. gr. | grein felld brott | já (2) |
| Orkulög nr. 58/1967 | 31. gr. og 36. gr. | 27. gr. | grein ekki til | já (2) |
| Orkulög nr. 58/1967 | 37. gr. | 28. gr. | grein ekki til | já |
| Siglingalög nr. 34/1985 | 100. gr. | 2. mgr. 169. gr. | málsgrein ekki til | já |
| Lög nr. 97/1993 um Húsnæðisstofnun ríkisins | 51. gr. | 50. gr. og 81. gr. | grein ekki til | já (2) |
| Lög nr. 48/2003 um neytendakaup | 19. gr. | 4. mgr. 23. gr. | málsgrein ekki til | já |
| Lög nr. 33/2005 um fjarsölu á fjármálaþjónustu | 21. gr. | 16. gr. | grein felld brott | já |
| Lög nr. 108/2007 um yfirtökur | 133. gr. | 25. gr. | grein ekki til | já |

### Kjarnasannaðar formgerðarvillur

Í [`IsLaw/Generated/Faults/`](IsLaw/Generated/Faults) eru 177 villur sem allar eru sannaðar með `Fault.ok` (`faults_all_ok`):
140 tilvísanir í brottfallin lög, 30 tilvísanir í heimildarákvæðum reglugerða til laga sem skráð eru fallin úr gildi, 3 tilvísanir
í brottfallin ákvæði,
3 tvítekin greinarnúmer og 1 tilvísun í grein sem ekki er til. Listinn er í [`results/faults.jsonl`](results/faults.jsonl). Í
[`IsLaw/Generated/Norms/Pilot.lean`](IsLaw/Generated/Norms/Pilot.lean) er meðal annars vottorð um tvítekna 17. gr. í reglugerð
nr. 970/2021.

### Reglugerðir

Í [`results/reg_law_faults.csv`](results/reg_law_faults.csv) eru 1.859 tilvísanir reglugerða til laga sem leysast ekki í útgáfunni:
1.228 í brottfallin lög, 396 í brottfallin heimildarlög, 104 í grein sem ekki er til, 43 í brottfallna grein, 38 í málsgrein sem ekki
er til, 36 í endurútgefin lög og 14 í endurútgefin heimildarlög. Þar af eru 455 í heimildarákvæðum reglugerða.
[`results/reg_reg_faults.csv`](results/reg_reg_faults.csv) telur 615 tilvísanir í brottfallnar reglugerðir og
[`results/regs_internal_faults.csv`](results/regs_internal_faults.csv) 37 innri villur (15 tilvísanir í málsgreinar sem ekki eru til, 15
tvítekin greinarnúmer og 7 tilvísanir í greinar sem ekki eru til). Þær 38 tilvísanir reglugerða til málsgreina laga sem ekki eru
til hafa kjarnavottorð í [`IsLaw/Tests/ParagraphFaultCerts.lean`](IsLaw/Tests/ParagraphFaultCerts.lean); önnur atriði þessara
lista eru birt sem niðurstöður án sérstakra kjarnavottorða.

### Frumvarpsgreining

Frumvarpsgreinirinn ([`IsLaw/Amend/Lint.lean`](IsLaw/Amend/Lint.lean)) beitir breytingarfyrirmælum frumvarps á útgáfuna og greinir
m.a. ákvæði sem ekki finnast, tvíræðar tilvitnanir, tilvísanir sem fá nýtt andlag og reglugerðarheimildir sem hliðrast. Í
[`IsLaw/Tests/RealAlthingiBillLint.lean`](IsLaw/Tests/RealAlthingiBillLint.lean) er honum beitt á tvö frumvörp á 158. löggjafarþingi,
miðað við þau ákvæði laganna og þær breytingar frumvarpanna sem skráð eru í Lean-skránni
([`results/real_bills_lint.json`](results/real_bills_lint.json)):

- **158. löggjafarþing, 17. mál** (breyting á lögum nr. 160/2010 um mannvirki). Ný 3. mgr. bætist við 27. gr. og fyrri 3.–5. mgr.
  verða 4.–6. mgr., en tilvísuninni „skv. 3. og 4. mgr.“ í reglugerðarheimild 5. mgr. 27. gr. er ekki breytt. Greinirinn skilar
  tveimur athugasemdum af tegundinni `heimildChangedReferent`.
- **158. löggjafarþing, 46. mál** (breyting á lögum nr. 90/2003 um tekjuskatt). Orðin „16 ára“ koma tvisvar fyrir í 58. gr. án þess
  að fyrirmælin tilgreini „hvarvetna“ eða „tvívegis“; greinirinn skilar einni athugasemd af tegundinni `ambiguousQuote`. Sérstök
  setning sýnir að eftir breytinguna koma orðin „16 ára“ enn fyrir í 81. gr., sem vísar til 6. gr., þótt „18 ára“ komi í þeirra
  stað í 6. gr.

Kjarninn sannar að greinirinn skilar þessum athugasemdum fyrir frumvörpin eins og þau eru sett fram í Lean og að lagfærð útgáfa
hvors frumvarps stenst án athugasemda. Hann sannar ekki réttaráhrif frumvarpanna.

## Tilvitnun

Upplýsingar um tilvitnun eru í [`CITATION.cff`](CITATION.cff).

```bibtex
@software{lean_icelandic_law_2026,
  title   = {lean-icelandic-law: Gildandi íslensk lög og reglugerðir formfærð í Lean 4},
  author  = {{Legalcode}},
  year    = {2026},
  url     = {https://github.com/legalcode-md/lean-icelandic-law},
  note    = {Lagasafn 158a, viðmiðunardagur 1. október 2026. Lean 4.36.0.}
}
```

## Leyfi

Kóði, Lean-einingar, niðurstöður, skriftur og skjölun eru gefin út undir leyfinu **Creative Commons
Attribution-NonCommercial 4.0 International (CC BY-NC 4.0)** (sjá [`LICENSE`](LICENSE) og [`NOTICE`](NOTICE)).

- **Tilvísun er skilyrði:** getið „Legalcode, lean-icelandic-law, CC BY-NC 4.0“ með hlekk á safnið og tilgreinið breytingar.
- **Notkun í viðskiptaskyni er óheimil** án sérstaks leyfis frá Legalcode.
- Afritun, dreifing og aðlögun í öðrum tilgangi er heimil að uppfylltum skilyrðum leyfisins.

Íslenskir lagatextar njóta ekki höfundaréttarverndar samkvæmt 9. gr. höfundalaga nr. 73/1972. Orðréttar tilvitnanir í lög og
reglugerðir í safninu eru birtar á þeim grundvelli.

Safnið er rannsóknarverkefni og **ekki lögfræðiráðgjöf**. Opinberan texta laga og reglugerða er að finna í Stjórnartíðindum og
Lagasafni.

Framlög eru vel þegin; sjá [CONTRIBUTING.md](CONTRIBUTING.md).
