# Notkun

Hér er lýst hvernig safnið er byggt og sannreynt og hvernig leita má í lögum og reglugerðum úr Lean. Lýsing á tögum og einingum er í
[UPPBYGGING.md](UPPBYGGING.md).

## Forkröfur

- [elan](https://github.com/leanprover/elan), útgáfustjóri Lean. Hann les skrána `lean-toolchain` og sækir
  `leanprover/lean4:v4.36.0` sjálfkrafa.
- `bash`, GNU coreutils og `python3` (staðalsafn). Skrifturnar í `tools/` nota `python3` til að lesa úttak Lean.
  `tools/audit.sh` notar `mktemp --suffix`, sem BSD/macOS-útgáfa `mktemp` styður ekki endilega; á macOS þarf að setja upp GNU
  coreutils eða keyra úttektina á Linux.
- Nægt vinnsluminni fyrir samhliða athugun sneiða. Full sannprófun sneiða krefst **a.m.k. 32 GB vinnsluminnis**; stærsta sneiðin þarf
  um 17 GB. Fækkið samhliða verkum ef minni þrýtur.

Safnið er ekki háð neinum Lake-pökkum (ekki Mathlib). Byggingin sækir ekkert af netinu, að frátöldu því að elan sækir Lean einu sinni.

```bash
curl https://elan.lean-lang.org/elan-init.sh -sSf | sh
source "$HOME/.elan/env"
```

## Skipanir og keyrslutími

Skráður tími er úr sannprófunarskránum í `results/`. Tíminn fer eftir vélbúnaði.

| Skipun | Hvað er sannreynt | Tími |
|---|---|---|
| `lake build` | Sjálfgefið markmið `IsLaw`: réttmætissetningar kjarnataganna, beinagrind 1.724 laga og `lawsIndex_ok`, 2.236 tilvísanir, 177 formgerðarvillur, grunnlöggjöf, stjórnsýslulíkan, prófanir og atlas | nokkrar mínútur í fyrsta sinn, sekúndur eftir það |
| `bash tools/audit.sh` | Leit að bannorðum í öllum `.lean`-skrám og `#print axioms` á lykilsetningar miðað við hvítlistann `{propext, Classical.choice, Quot.sound}` | um 1 sekúnda eftir `lake build` |
| `bash tools/build-shards.sh 6` | 272 lagasneiðar (`Statutes/V*.lean`), hver í eigin ferli, með frumsendukönnun á `shard_all_ok` | 1.548 s (um 26 mín.) með 6 samhliða verkum; 4–187 s á hverja sneið |
| `bash tools/build-reg-shards.sh 8` | Byggir 28 einingar `Regs/Corpus` og kannar síðan 513 reglugerðasneiðar (`Regulations/RV*.lean`) | 1.902 s (um 32 mín.) með 8 samhliða verkum; 3–149 s á hverja sneið |

Talan á eftir sneiðaskriftunum er fjöldi samhliða verka (sjálfgefið 4). Skrifturnar **skrifa yfir** `results/build-log.txt` og
`results/build-log-regs.txt`. Berið saman við skráðar niðurstöður með `git diff results/` eða endurheimtið þær með
`git checkout results/`.

Í lok vel heppnaðrar keyrslu er samantektarlína, á eftir henni lína sem staðfestir að allar sneiðar hafi staðist, og skriftan
skilar stöðukóðanum 0. Samantektarlínan fyrir lagasneiðar er:

```
SAMANTEKT: standast=272 falla=0 sneiðar=272 gerðir=777 greinar=20859 reglur=116215 tengsl=4392 tilvísanir=20318 heildartími=...
```

og fyrir reglugerðasneiðar:

```
SAMANTEKT: standast=513 falla=0 sneiðar=513 gerðir=3303 greinar=36429 reglur=176067 tengsl=9435 tilvísanir=28323 heildartími=...
```

### Athugun valinna sneiða

Báðar sneiðaskrifturnar styðja umhverfisbreytuna `SHARD_SAMPLE`, sem takmarkar athugunina við tilteknar sneiðar. Þegar sneiðar eru valdar með þessum hætti er skráin
skrifuð í `build/` í stað `results/`, svo að birtar niðurstöður haldist óbreyttar (`LOG_FILE` breytir staðsetningunni):

```bash
SHARD_SAMPLE="V000 V135 V271" bash tools/build-shards.sh 2
SHARD_SAMPLE="RV000 RV256 RV512" bash tools/build-reg-shards.sh 2
```

### Athugun á einni sneið

Til að athuga eina sneið án skriftanna:

```bash
{ cat IsLaw/Generated/Statutes/V055.lean; echo; echo '#print axioms IsLaw.Generated.Statutes.V055.shard_all_ok'; } \
  | lake env lean --stdin
```

Fyrst þarf að keyra `lake build`, því sneiðin flytur inn `IsLaw.Kernel.Hierarchy` og `Laws/S*`. Reglugerðasneiðar flytja einnig inn
`Regs/Corpus/R*`; þær einingar þarf að byggja fyrst (t.d. `lake build IsLaw.Generated.Regs.Corpus.R000`).

## Fyrirspurnir í Lean

### Hvar eru lögin?

Lög og reglugerðir eru nefnd eftir kóða sínum, `act_IS_<deild>_<ár>_<nr>` í beinagrindinni og `mod_IS_<deild>_<ár>_<nr>` í sneiðunum:

```bash
grep -l "def act_IS_A_1993_0037 " IsLaw/Generated/Laws/S*.lean              # beinagrind laga   -> S07
grep -l "def mod_IS_A_1993_0037 " IsLaw/Generated/Statutes/V*.lean          # lagasneið        -> V055
grep -l "def act_IS_R_1912_0118 " IsLaw/Generated/Regs/Corpus/R*.lean       # beinagrind reglugerða -> R000
grep -l "def mod_IS_R_1912_0118 " IsLaw/Generated/Regulations/RV*.lean      # reglugerðasneið  -> RV000
```

### Dæmi 1: stjórnsýslulög nr. 37/1993

Sneiðar eru ekki hluti af sjálfgefnu markmiði og eru ekki fluttar inn með `import IsLaw`. Byggið þær sneiðar sem á að nota sem einingar:

```bash
lake build
lake build IsLaw.Generated.Statutes.V055
```

Vistið eftirfarandi sem vinnuskrá **utan safnsins** (t.d. `/tmp/Fyrirspurn.lean`) og keyrið `lake env lean /tmp/Fyrirspurn.lean`
úr rót safnsins:

```lean
import IsLaw
import IsLaw.Generated.Statutes.V055

open IsLaw

-- Stjórnsýslulög nr. 37/1993 í beinagrind Lagasafns 158a.
abbrev ssl := IsLaw.Generated.Laws.S07.act_IS_A_1993_0037

#eval ssl.title
#eval ssl.numberYear
#eval ssl.status
#eval ssl.provisions.find? (·.path == "G27")

-- Kjarnasannað: 27. gr. er til og í gildi; 999. gr. er ekki til.
example : ssl.live "G27" = true := by decide +kernel
example : ssl.has "G999" = false := by decide +kernel

-- Vottorð: 84. gr. b er ekki til í lögum nr. 161/2002 um fjármálafyrirtæki.
def ekki84b : Proved (.missingSub IsLaw.Generated.Laws.S11.act_IS_A_2002_0161 "G84B") :=
  ⟨.missingSub _ _ (by decide +kernel)⟩

example : (Claim.missingSub IsLaw.Generated.Laws.S11.act_IS_A_2002_0161 "G84B").Holds :=
  Proved.sound ekki84b

-- Reglur sem skráðar eru við 27. gr. stjórnsýslulaga (sneið V055).
open IsLaw.Generated.Statutes.V055 in
#eval (mod_IS_A_1993_0037.coverage.items.filter (·.loc.path == "G27")).flatMap fun it =>
  match it.disp with
  | .read rs => rs.map fun n => (n.kind, n.subs, n.basis, n.quote)
  | _ => []

-- Talningar: greinar, reglur og tengsl.
open IsLaw.Generated.Statutes.V055 in
#eval (mod_IS_A_1993_0037.accountedCount, mod_IS_A_1993_0037.normCount,
       mod_IS_A_1993_0037.links.length)

#check IsLaw.Generated.Statutes.V055.shard_all_ok
#print axioms IsLaw.Generated.Statutes.V055.shard_all_ok
```

Úttak (stytt):

```
"Stjórnsýslulög"
"37/1993"
IsLaw.Status.live
some { node := 86, path := "G27", printed := "27. gr.", markupId := "G27",
  trust := IsLaw.TrustKind.explicitMarkup, status := IsLaw.Status.live }
[(IsLaw.NKind.duty,
  [IsLaw.NSub.kaeruheimild],
  IsLaw.Basis.extracted,
  "Kæra skal borin fram innan þriggja mánaða frá því að aðila máls var tilkynnt um stjórnvaldsákvörðun, nema lög mæli á annan veg."),
 ... 7 reglur alls ...]
(50, 221, 9)
IsLaw.Generated.Statutes.V055.shard_all_ok : Generated.Statutes.V055.modules.all CoreLawModule.ok = true
'IsLaw.Generated.Statutes.V055.shard_all_ok' depends on axioms: [propext, Classical.choice, Quot.sound]
```

`example`-setningarnar og `ekki84b` eru kjarnasannanir um útgáfuna. Ef `"G84B"` er breytt í `"G84"`, eða `"G999"` í `"G1"`,
stenst skráin ekki lengur tögun. Reglurnar sjálfar (tegund, undirtegund og tilvitnun) eru gögn með grundvellinum `.extracted`;
kjarninn sannreynir staðsetningu þeirra og tilvísanir, ekki lagalega merkingu.

### Dæmi 2: reglugerðasneið

```bash
lake build IsLaw.Generated.Regulations.RV000
```

```lean
import IsLaw.Generated.Regulations.RV000

open IsLaw

-- Kóði, heiti, fjöldi greina og fjöldi reglna hverrar reglugerðar í sneiðinni.
open IsLaw.Generated.Regulations.RV000 in
#eval modules.map fun m => (m.act.id.code, m.act.title, m.accountedCount, m.normCount)

#check IsLaw.Generated.Regulations.RV000.shard_norm_count
```

Úttak:

```
[("IS.R.1912.0118", "Reglugjörð um vita, sjómerki o. fl.", 13, 54),
 ("IS.R.1916.0005", "Reglugerð um Þjóðskjalasafnið í Reykjavík.", 10, 53),
 ("IS.R.1934.0083", "Auglýsing um staðfesting kirkjumálaráðuneytisins á reglugerð um kirkjugarða.", 30, 105),
 ("IS.R.1935.0039", "Reglugerð um sölu áfengis til iðnaðar o. fl.", 16, 58)]
IsLaw.Generated.Regulations.RV000.shard_norm_count : Generated.Regulations.RV000.shardNormCount = 270
```

Þegar sneiðar eru byggðar með `lake build` eru `.olean`-skrár skrifaðar í `.lake/`. Hver sneið tekur 3–187 s og stærsta sneiðin þarf um
17 GB vinnsluminnis, svo byggið aðeins þær sneiðar sem þörf er á. Sannprófunarskrifturnar skrifa engar `.olean`-skrár, þar sem þær nota
`lake env lean --stdin`.

### Slóðir og kóðar

| Ákvæði | Ritháttur |
|---|---|
| *27. gr.* | `"G27"` |
| *84. gr. b* | `"G84B"` |
| *2. mgr. 7. gr.* | `"G7/M2"` |
| lögin í heild | `""` (með `idx := none` í `Loc`) |
| lög nr. 160/2010 | kóði `IS.A.2010.0160`, `numKey` `20100160`, skilgreining `act_IS_A_2010_0160` |
| reglugerð nr. 118/1912 (safn 3.303 reglugerða) | kóði `IS.R.1912.0118`, skilgreining `act_IS_R_1912_0118` |
| reglugerð í eldra safni 292 reglugerða | kóði `IS.B.ÁÁÁÁ.NNNN` í `IsLaw.Generated.Regs.Active`, t.d. reglugerð nr. 970/2021: `act_IS_B_2021_0970` |
