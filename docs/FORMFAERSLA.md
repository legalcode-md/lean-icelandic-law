# Hvað felst í því að formfæra lög í Lean?

Þetta skjal er ætlað lögfræðingum, starfsfólki stjórnsýslunnar og tæknifólki. Hér er útskýrt hvað átt er við þegar sagt er
að íslensk lög séu *formfærð í Lean*, hvernig ein grein stjórnsýslulaga nr. 37/1993 lítur út sem Lean-gögn, hvað Lean-kjarninn
sannar í raun og hvað hann sannar ekki, og til hvers má nota niðurstöðurnar. Allur kóði í skjalinu er annaðhvort tekinn orðrétt úr
safninu, með tilvísun í skrá og línu, eða er stutt fyrirspurn sem keyrð hefur verið gegn safninu; úttak er birt eins og Lean skilar
því.

Nánari lýsing á tögum og einingum er í [UPPBYGGING.md](UPPBYGGING.md) og leiðbeiningar um keyrslu í [NOTKUN.md](NOTKUN.md).

## Efni

1. [Hugmyndin í hnotskurn](#1-hugmyndin-í-hnotskurn)
2. [Frá lagatexta til Lean, skref fyrir skref](#2-frá-lagatexta-til-lean-skref-fyrir-skref)
3. [Hvað er sannað?](#3-hvað-er-sannað)
4. [Hvað er ekki sannað?](#4-hvað-er-ekki-sannað)
5. [Til hvers má nota þetta?](#5-til-hvers-má-nota-þetta)
6. [Hvernig á að prófa sjálf(ur)](#6-hvernig-á-að-prófa-sjálfur)

## 1. Hugmyndin í hnotskurn

**Lög sem nákvæm gögn.** Að formfæra lög í Lean merkir hér að setja lagasafnið fram sem nákvæm, tölvutæk gögn í
forritunarmálinu Lean 4. Hver lög eru gildi af taginu `Act` með föstu auðkenni (t.d. `IS.A.1993.0037` fyrir stjórnsýslulög
nr. 37/1993), heiti og stöðu (í gildi eða fallin úr gildi). Hver grein og málsgrein er gildi af taginu `Provision` með staðlaðri
slóð (t.d. `G27` fyrir 27. gr. og `G27/M1` fyrir 1. mgr. 27. gr.) og stöðu. Tilvísun milli ákvæða er gildi sem bendir frá einni
nákvæmri staðsetningu á aðra. Ekki þarf að lesa og túlka frjálsan texta til að vita hvert er vísað; staðsetningarnar eru gögn sem
tölva getur borið saman.

**Fullyrðingar sem vél sannreynir.** Ofan á gögnin eru settar fram fullyrðingar á formlegu máli, t.d.:

- „27. gr. stjórnsýslulaga nr. 37/1993 er til og í gildi í Lagasafni 158a“;
- „84. gr. b laga nr. 161/2002 um fjármálafyrirtæki er ekki til í Lagasafni 158a“;
- „sérhver grein stjórnsýslulaga sem hefur texta hefur skráða afgreiðslu, og öll tengsl laganna við önnur lög vísa á ákvæði
  í gildi“.

Fullyrðing telst sönnuð þegar henni fylgir sönnun sem Lean samþykkir. Fullyrðingin er þá *setning* (e. *theorem*).

**Sönnunaraðstoð og kjarni.** Lean er bæði forritunarmál og sönnunaraðstoð (e. *proof assistant*): hugbúnaður þar sem
stærðfræðilegar fullyrðingar og sannanir á þeim eru skrifaðar sem kóði. Í hjarta Lean er *kjarninn* (e. *kernel*), lítið og
vandlega afmarkað forrit sem fer yfir hverja sönnun skref fyrir skref samkvæmt reglum þeirrar tagfræði sem Lean byggir á.
Kjarninn samþykkir aðeins sannanir sem standast þessar reglur. Traustið hvílir því á kjarnanum og þeim fáu frumsendum
(e. *axioms*) sem leyfðar eru, en ekki á þeim sem skrifaði sönnunina.

**Hvers vegna skiptir þetta máli?** Í lagasafni með 1.724 lögum og tugþúsundum tilvísana er óraunhæft að fara handvirkt yfir
hverja tilvísun í hvert sinn sem lögum er breytt. Þegar gögnin og fullyrðingarnar eru í Lean:

- getur hver sem er endurtekið athugunina á eigin vél og fengið sömu niðurstöðu;
- stenst byggingin ekki ef gögnin breytast þannig að fullyrðing verður ósönn, t.d. ef grein sem vísað er til hverfur;
- er nákvæmlega afmarkað hvað er sannað, því að fullyrðingin sjálf er formleg og hægt er að lesa hana.

Allar niðurstöður miðast við eina fasta útgáfu: **Lagasafn 158a, viðmiðunardagur 1. október 2026**, ásamt gildandi
reglugerðum.

## 2. Frá lagatexta til Lean, skref fyrir skref

Dæmið er 27. gr. stjórnsýslulaga nr. 37/1993 um kærufrest. Í 1. mgr. greinarinnar segir:

> Kæra skal borin fram innan þriggja mánaða frá því að aðila máls var tilkynnt um stjórnvaldsákvörðun, nema lög mæli á annan
> veg.

Hér á eftir er sýnt hvernig þessi grein birtist í Lean, lag fyrir lag.

### 2.1 Lögin og ákvæðin: `Act` og `Provision`

Stjórnsýslulög eru skilgreind í beinagrind Lagasafns,
[`IsLaw/Generated/Laws/S07.lean`, l. 2184–2186](../IsLaw/Generated/Laws/S07.lean#L2184-L2186):

```lean
def act_IS_A_1993_0037 : Act :=
  ⟨⟨.A, "IS.A.1993.0037", 19930037⟩, "37/1993", "37/1993", "Stjórnsýslulög", "737b155c9f1fbcfa9180ef0e70df7ba5c25a65a8825a1f82f260a84e428e3afc", "windows-1252", .live,
  List.flatten [act_IS_A_1993_0037_c0, act_IS_A_1993_0037_c1, act_IS_A_1993_0037_c2, act_IS_A_1993_0037_c3]⟩
```

Svið `Act` eru skilgreind í [`IsLaw/Kernel/Basic.lean`, l. 75–84](../IsLaw/Kernel/Basic.lean#L75-L84):

| Svið | Gildi | Merking |
|---|---|---|
| `id` | `⟨.A, "IS.A.1993.0037", 19930037⟩` | Deild Stjórnartíðinda (`A` = lög), kóði og tölulykill (ár × 10.000 + númer). Deildin er hluti auðkennisins, svo að *lög nr. 37/1993* og *reglugerð nr. 37/1993* geta aldrei ruglast saman. |
| `lawKey`, `numberYear` | `"37/1993"` | Númer og ár eins og þau eru rituð í tilvitnunum. |
| `title` | `"Stjórnsýslulög"` | Heiti laganna. |
| `sourceSha` | `"737b…3afc"` | SHA-256-tætigildi þess frumtexta Lagasafns sem gögnin miðast við. |
| `decoder` | `"windows-1252"` | Stafakóðun frumtextans. |
| `status` | `.live` | Lögin eru í gildi í útgáfunni (`.repealed` = fallin úr gildi). |
| `provisions` | listi | Öll ákvæði laganna í réttri röð. |

Í ákvæðalistanum eru 27. gr. og málsgreinar hennar,
[`S07.lean`, l. 2092–2098](../IsLaw/Generated/Laws/S07.lean#L2092-L2098):

```lean
    ⟨86, "G27", "27. gr.", "G27", .explicitMarkup, .live⟩,
    ⟨87, "G27/M1", "1. mgr. 27. gr.", "G27M1", .explicitMarkup, .live⟩,
    ⟨88, "G27/M2", "2. mgr. 27. gr.", "G27M2", .explicitMarkup, .live⟩,
    ⟨89, "G27/M3", "3. mgr. 27. gr.", "G27M3", .explicitMarkup, .live⟩,
    ⟨90, "G27/M4", "4. mgr. 27. gr.", "G27M4", .explicitMarkup, .live⟩,
    ⟨91, "G27/M5", "5. mgr. 27. gr.", "G27M5", .explicitMarkup, .live⟩,
    ⟨92, "G27/M6", "6. mgr. 27. gr.", "G27M6", .explicitMarkup, .live⟩,
```

Hver lína er eitt `Provision` ([`Basic.lean`, l. 57–64](../IsLaw/Kernel/Basic.lean#L57-L64)):

| Svið | Dæmi | Merking |
|---|---|---|
| `node` | `86` | Varanlegt númer ákvæðisins innan laganna, óháð prentuðu greinarnúmeri. Þannig má greina á milli tveggja greina sem bera sama númer. |
| `path` | `"G27"`, `"G27/M1"` | Stöðluð slóð: `G27` er 27. gr., `G27/M1` er 1. mgr. 27. gr. og `G84B` væri 84. gr. b. |
| `printed` | `"27. gr."` | Greinarmerking eins og hún er prentuð í lögunum. |
| `markupId` | `"G27"` | Auðkenni ákvæðisins í frumtexta Lagasafns. |
| `trust` | `.explicitMarkup` | Slóðin er beinlínis merkt í frumtextanum (`.positional` merkir að hún ráðist af stöðu í texta). |
| `status` | `.live` | Ákvæðið er í gildi (`.repealed` merkir brottfallið ákvæði sem varðveitt er sem stubbur). |

### 2.2 Staðsetning: `Loc`

Staðsetning er þrennd: lögin, slóðin og sæti ákvæðisins í ákvæðalistanum,
[`Basic.lean`, l. 140–144](../IsLaw/Kernel/Basic.lean#L140-L144):

```lean
structure Loc where
  act  : Act
  path : String
  idx  : Option Nat
  deriving DecidableEq, Repr, Inhabited
```

Staðsetning 27. gr. stjórnsýslulaga er t.d. skilgreind svona í
[`IsLaw/Logic/AdminProcedure.lean`, l. 44](../IsLaw/Logic/AdminProcedure.lean#L44):

```lean
def locSsl27      : Loc := ⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0037, "G27", some 86⟩
```

`some 86` merkir að ákvæðið sé í sæti 86 í ákvæðalistanum (talið frá 0). Tvær athuganir eru skilgreindar á staðsetningum. Önnur
þeirra er [`Basic.lean`, l. 157–165](../IsLaw/Kernel/Basic.lean#L157-L165):

```lean
/-- Staðsetningin er til og er `.live` í gerningi sem er `.live`. -/
def inForce (l : Loc) : Bool :=
  l.act.status == .live &&
  match l.idx with
  | none => l.path == ""
  | some i =>
    match nthProv l.act.provisions i with
    | some p => p.path == l.path && p.status == .live
    | none => false
```

- `Loc.valid`: í sætinu `idx` er ákvæði með nákvæmlega slóðina `path`.
- `Loc.inForce`: auk þess eru bæði lögin og ákvæðið `.live`.

Þetta eru venjuleg föll sem skila `true` eða `false`. Setningarnar `Loc.valid_has` og `Loc.inForce_live` í sömu skrá sanna að
þau samræmist einfaldari skilgreiningunum `Act.has` og `Act.live`.

### 2.3 Regla: `NormItem` og `Norm`

Efni ákvæðis er skráð sem ein eða fleiri *reglur* (`Norm`),
[`IsLaw/Kernel/Norm.lean`, l. 40–52](../IsLaw/Kernel/Norm.lean#L40-L52):

```lean
structure Norm where
  kind   : NKind
  subs   : List NSub := [.almennt]
  who    : String
  what   : String
  cond   : List String := []
  exc    : List String := []
  when_  : String := ""
  scope  : String := ""
  refs   : List Loc := []
  quote  : String
  basis  : Basis := .extracted
  deriving DecidableEq, Repr, Inhabited
```

Fyrsta reglan sem skráð er við 27. gr. stjórnsýslulaga er í lagasneiðinni
[`IsLaw/Generated/Statutes/V055.lean`, l. 173–174](../IsLaw/Generated/Statutes/V055.lean#L173-L174) (línan er löng og er
birt óbreytt):

```lean
  ⟨⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0037, "G27", some 86⟩, .read [
    { kind := .duty, subs := [.kaeruheimild], who := "ótilgreindur aðili", what := "bera fram kæru innan þriggja mánaða frá því að tilkynnt var um stjórnvaldsákvörðun", cond := [], exc := ["lög mæli á annan veg"], when_ := "innan þriggja mánaða frá því að aðila máls var tilkynnt um stjórnvaldsákvörðun", scope := "stjórnvaldsákvörðun", quote := "Kæra skal borin fram innan þriggja mánaða frá því að aðila máls var tilkynnt um stjórnvaldsákvörðun, nema lög mæli á annan veg.", basis := .extracted },
```

Fyrsta línan er upphaf `NormItem`: staðsetning (`Loc` 27. gr.) og afgreiðsla (`.read [...]`, þ.e. listi reglna). Sviðin í
`Norm`:

| Svið | Gildi í dæminu | Merking |
|---|---|---|
| `kind` | `.duty` | Tegund reglu: skylda. Aðrar tegundir eru m.a. bann (`.prohibition`), heimild (`.permission`), valdheimild (`.power`), réttaráhrif (`.effect`) og viðurlög (`.penalty`); 14 alls. |
| `subs` | `[.kaeruheimild]` | Íslensk undirtegund: ákvæði um kæruleið eða kærufrest. Aðrar eru m.a. `reglugerdarheimild`, `refsiakvaedi` og `gildistaka`. |
| `who` | `"ótilgreindur aðili"` | Að hverjum reglan beinist. Ákvæðið tilgreinir það ekki berum orðum. |
| `what` | `"bera fram kæru innan þriggja mánaða …"` | Hvað er skylt, bannað eða heimilt. |
| `cond` | `[]` | Skilyrði. Engin eru skráð hér. |
| `exc` | `["lög mæli á annan veg"]` | Undantekningar. |
| `when_` | `"innan þriggja mánaða …"` | Tímamörk. |
| `scope` | `"stjórnvaldsákvörðun"` | Gildissvið. |
| `refs` | (sjálfgefið `[]`) | Tilvísanir reglunnar sem `Loc`. Þriðja reglan við 27. gr. hefur t.d. `refs := [⟨…, "G21", some 65⟩]`, þ.e. tilvísun í 21. gr. stjórnsýslulaga. |
| `quote` | `"Kæra skal borin fram …"` | Orðrétt tilvitnun í lagatextann sem reglan byggir á. |
| `basis` | `.extracted` | Merking: þetta er *túlkun lesin úr texta ákvæðis*, ekki sönnuð staðreynd. |

Um þessa reglu athugar kjarninn aðeins það sem fram kemur í `NormItem.ok`,
[`Norm.lean`, l. 78–83](../IsLaw/Kernel/Norm.lean#L78-L83):

```lean
def NormItem.ok (a : Act) (it : NormItem) : Bool :=
  it.loc.act.id == a.id &&
  it.loc.valid &&
  match it.disp with
  | .read rules => rules.all (fun n => n.quote != "" && n.refs.all Loc.valid)
  | _ => true
```

Reglan verður að vera skráð við ákvæði í sömu lögum, staðsetningin verður að vera til, tilvitnunin má ekki vera tóm og hver
tilvísun reglunnar verður að vísa á ákvæði sem er til. Kjarninn athugar **ekki** hvort `.duty` sé rétt flokkun, hvort
„ótilgreindur aðili“ sé rétt lýsing né hvort tilvitnunin sé rétt tekin upp úr lögunum.

Ákvæði sem ekki hafa efnisreglu eru einnig skráð, t.d. brottfallin 50. gr.,
[`V055.lean`, l. 334](../IsLaw/Generated/Statutes/V055.lean#L334):

```lean
  ⟨⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0037, "G50", some 169⟩, .noNorm "Brottfallin grein („…“)"⟩
```

### 2.4 Tengsl við önnur lög: `HierarchyEdge`

Tengsl milli ákvæða í ólíkum lögum eru skráð sem `HierarchyEdge`,
[`IsLaw/Kernel/Hierarchy.lean`, l. 47–62](../IsLaw/Kernel/Hierarchy.lean#L47-L62):

```lean
structure HierarchyEdge where
  id          : String
  kind        : HierarchyEdgeKind
  upper       : Loc
  lower       : Loc
  upperQuote  : String
  lowerQuote  : String
  rationale   : String
  basis       : Basis := .extracted
  deriving DecidableEq, Repr, Inhabited

def HierarchyEdge.ok (e : HierarchyEdge) : Bool :=
  e.upper.inForce &&
  e.lower.inForce &&
  e.upperQuote != "" &&
  e.lowerQuote != ""
```

Ein af níu tengslum stjórnsýslulaga, [`V055.lean`, l. 338](../IsLaw/Generated/Statutes/V055.lean#L338):

```lean
  { id := "link-IS.A.1993.0037-G42-to-IS.A.1940.0019-G136", kind := .statutoryCrossLink, upper := ⟨IsLaw.Generated.Laws.S01.act_IS_A_1940_0019, "G136", some 416⟩, lower := ⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0037, "G42", some 137⟩, upperQuote := "136. gr. laga nr. 19/1940", lowerQuote := "136. gr. almennra hegningarlaga", rationale := "42. gr. laga nr. 37/1993 vísar til 136. gr. laga nr. 19/1940", basis := .extracted },
```

- `kind := .statutoryCrossLink`: lárétt tengsl milli laga. Aðrar tegundir eru `constitutionalMandate`,
  `constitutionalConstraint`, `internationalBridge` og `statutoryDelegation` (heimild í lögum til setningar reglugerðar).
- `upper`: 136. gr. almennra hegningarlaga nr. 19/1940; `lower`: 42. gr. stjórnsýslulaga.
- `upperQuote`, `lowerQuote`: texti hvorum megin, þ.e. tilvísunin eins og hún birtist í 42. gr. („136. gr. almennra
  hegningarlaga“).
- `rationale`: stutt lýsing á tengslunum á íslensku; `basis`: grundvöllur flokkunarinnar.

`HierarchyEdge.ok` krefst þess að **báðir endapunktar séu í gildi** og að hvorugur textinn sé tómur. Ef 136. gr. almennra
hegningarlaga yrði felld brott stæðust tengslin ekki lengur.

Síðustu tengsl stjórnsýslulaga ([`V055.lean`, l. 346](../IsLaw/Generated/Statutes/V055.lean#L346)) eru af tegundinni
`statutoryDelegation` og tengja lögin við 22. gr. reglugerðar nr. 1095/2026, sem vísar til stjórnsýslulaga.

### 2.5 Ein eining: `CoreLawModule.ok`

Lögin, afgreiðsla allra ákvæða og tengslin mynda eina einingu (`CoreLawModule`). Skilyrði hennar eru í
[`Hierarchy.lean`, l. 72–76](../IsLaw/Kernel/Hierarchy.lean#L72-L76):

```lean
def CoreLawModule.ok (m : CoreLawModule) : Bool :=
  m.coverage.act.id == m.act.id &&
  m.coverage.ok &&
  m.coverage.complete &&
  m.links.all HierarchyEdge.ok
```

1. Þekjan (`coverage`) á við sömu lög og einingin.
2. `coverage.ok`: hvert `NormItem` stenst `NormItem.ok`.
3. `coverage.complete`: hvert ákvæði með texta hefur skráða afgreiðslu, í réttri röð; ekkert er hlaupið yfir.
4. Öll tengsl standast `HierarchyEdge.ok`.

### 2.6 Setning sneiðarinnar: `shard_all_ok`

Stjórnsýslulög eru í lagasneið `V055`. Neðst í skránni eru setningar hennar,
[`V055.lean`, l. 362–367](../IsLaw/Generated/Statutes/V055.lean#L362-L367):

```lean
theorem shard_all_ok : modules.all CoreLawModule.ok = true := by decide +kernel
theorem shard_act_count : shardActCount = 1 := by decide +kernel
theorem shard_article_count : shardArticleCount = 50 := by decide +kernel
theorem shard_norm_count : shardNormCount = 221 := by decide +kernel
theorem shard_link_count : shardLinkCount = 9 := by decide +kernel
theorem shard_norm_ref_count : shardNormRefCount = 21 := by decide +kernel
```

`shard_all_ok` segir að `CoreLawModule.ok` skili `true` fyrir stjórnsýslulög. Sönnunin `by decide +kernel` felur kjarnanum að
reikna fallið á gögnunum sjálfum (sjá [kafla 3.7](#37-hvað-þýða-decide-kernel-og-hvítlisti-frumsendna)). Talningarsetningarnar
sanna að í einingunni séu nákvæmlega 50 greinar með skráða afgreiðslu, 221 regla, 9 tengsl og 21 tilvísun úr reglum.

Með `#print axioms` má sjá á hvaða frumsendum setningin hvílir. Úttak Lean:

```
'IsLaw.Generated.Statutes.V055.shard_all_ok' depends on axioms: [propext, Classical.choice, Quot.sound]
```

Sama formgerð er í öllum 272 lagasneiðum (777 lög) og 513 reglugerðasneiðum (3.303 reglugerðir).

## 3. Hvað er sannað?

Hér eru dæmi um setningar sem kjarninn sannreynir, hvert með kóða og nákvæmri lýsingu á því hvað fullyrðingin segir.

### 3.1 Ákvæði er til og í gildi

`Act.live` er skilgreint í [`Basic.lean`, l. 92–95](../IsLaw/Kernel/Basic.lean#L92-L95):

```lean
/-- Ákvæðaslóðin `path` er til í `a` og bæði gerningurinn og ákvæðið eru `.live`. -/
def live (a : Act) (path : String) : Bool :=
  a.status == .live &&
    (path == "" || a.provisions.any (fun p => p.path == path && p.status == .live))
```

Fyrirspurn sem keyrð hefur verið gegn safninu (`lake env lean`, sjá [kafla 6](#6-hvernig-á-að-prófa-sjálfur)):

```lean
import IsLaw
import IsLaw.Generated.Statutes.V055

open IsLaw

-- Stjórnsýslulög nr. 37/1993 í beinagrind Lagasafns 158a.
abbrev ssl := IsLaw.Generated.Laws.S07.act_IS_A_1993_0037

-- 27. gr. er til og í gildi; 999. gr. er ekki til.
example : ssl.live "G27" = true := by decide +kernel
example : ssl.has "G999" = false := by decide +kernel

-- Staðsetning 27. gr. (sæti 86) er í gildi.
example : (⟨ssl, "G27", some 86⟩ : Loc).inForce = true := by decide +kernel
```

Skráin stenst tögun án villu. Ef `"G999"` er breytt í `"G27"` í annarri setningunni, eða `some 86` í `some 85`, hafnar Lean
skránni. **Sannað er:** í gögnum Lagasafns 158a er ákvæði með slóðina `G27` í stjórnsýslulögum, bæði lögin og ákvæðið eru merkt
í gildi, og ekkert ákvæði hefur slóðina `G999`.

### 3.2 Tilvísun leysist

Tilvísun (`Ref`) er gild ef tilvísandi ákvæðið er til og markákvæðið er í gildi,
[`Basic.lean`, l. 228–236](../IsLaw/Kernel/Basic.lean#L228-L236):

```lean
/-- Tilvísun stenst í skyndimyndinni þá og því aðeins að tilvísandi staðsetning sé til og markið sé í gildi. -/
def Ref.ok (r : Ref) : Bool :=
  r.src.valid && r.dst.inForce

theorem Ref.ok_sound {r : Ref} (h : r.ok = true) :
    r.src.act.has r.src.path = true ∧ r.dst.act.live r.dst.path = true := by
  unfold Ref.ok at h
  simp only [Bool.and_eq_true] at h
  exact ⟨Loc.valid_has h.1, Loc.inForce_live h.2⟩
```

`Ref.ok_sound` er almenn setning, sönnuð í eitt skipti fyrir öll: hvenær sem `Ref.ok` skilar `true` gildir merkingin hægra
megin. Í safninu eru 2.236 slíkar tilvísanir, og setningin `refs_all_ok` í hverri skránna `IsLaw/Generated/Refs/R00.lean`–`R08.lean`
sannar að þær standist allar. Dæmi um eina þeirra, 35. gr. laga nr. 54/2006 um atvinnuleysistryggingar sem vísar til 10. gr.
stjórnsýslulaga (fyrirspurn, keyrð gegn safninu í framhaldi af fyrirspurninni í kafla 3.1):

```lean
def tilvisun : Ref :=
  ⟨⟨IsLaw.Generated.Laws.S12.act_IS_A_2006_0054, "G35", some 37⟩,
   ⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0037, "G10", some 31⟩,
   "10. gr. stjórnsýslulaga, nr. 37/1993", true⟩

def tilvisunLeysist : Proved (.refResolves tilvisun) :=
  ⟨.refOk tilvisun (by decide +kernel)⟩
```

`Proved (.refResolves tilvisun)` er tag sem aðeins verður smíðað úr kjarnavottorði; sjá [kafla 4](#4-hvað-er-ekki-sannað).

### 3.3 Talningar og þekja eru nákvæmar

Talningarsetningarnar í kafla 2.6 eru dæmi. Önnur mikilvæg setning varðar vísi alls Lagasafns,
[`IsLaw/Generated/Laws/Index.lean`, l. 30–37](../IsLaw/Generated/Laws/Index.lean#L30-L37):

```lean
theorem lawsIndex_ok : lawsIndex.ok = true := by decide +kernel

/-- Dæmi um vottorð um fjarveru, sannað gagnvart heildarvísi útgáfunnar með 1.724 lögum (999/2099 = 20990999). -/
def sampleAbsentCert : Proved (.actAbsent lawsIndex 20990999) :=
  ⟨.actAbsentAll lawsIndex 20990999 lawsIndex_ok (by decide +kernel)⟩

theorem sampleAbsent_holds : (Claim.actAbsent lawsIndex 20990999).Holds :=
  Proved.sound sampleAbsentCert
```

Til að sanna að lög séu *ekki* til nægir ekki að leita og finna ekkert; einnig þarf að vita að leitað hafi verið í öllu safninu.
`lawsIndex_ok` sannar að vísirinn sé raðaður, samfelldur og nái nákvæmlega til 1.724 laga. Þá fyrst er unnt að sanna að lög nr.
999/2099 séu ekki í útgáfunni.

### 3.4 Villuvottorð: 49. gr. laga nr. 90/2003 vísar til 84. gr. b laga nr. 161/2002

Í 49. gr. laga nr. 90/2003 um tekjuskatt er vísað til „84. gr. b laga um fjármálafyrirtæki, nr. 161/2002“. Í Lagasafni 158a
er engin 84. gr. b í lögum nr. 161/2002. Villan er skráð í
[`IsLaw/Tests/CrossLawValidation.lean`, l. 46–55](../IsLaw/Tests/CrossLawValidation.lean#L46-L55):

```lean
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
```

- `site`: tilvísandi ákvæði, 49. gr. laga nr. 90/2003.
- `words`: orðrétt tilvísunin.
- `kind := .danglingArticle`: tilvísun í grein sem ekki er til.
- `evidence := .missingSub act_IS_A_2002_0161 "G84B"`: sönnunargagnið, þ.e. fullyrðingin um að slóðin `G84B` sé ekki til í
  lögum nr. 161/2002.

Villan er sönnuð með `Fault.ok` ([`IsLaw/Kernel/Fault.lean`, l. 141–146](../IsLaw/Kernel/Fault.lean#L141-L146)), sem krefst
þess að tilvísandi ákvæðið sé til, að orðalagið sé ekki tómt, að tegund villunnar samræmist sönnunargagninu, að sönnunargagnið
standist og að niðurstaðan sé ekki merkt sönnuð nema sönnunargagnið sé kjarnavitni. Setningin í
[`CrossLawValidation.lean`, l. 98–99](../IsLaw/Tests/CrossLawValidation.lean#L98-L99):

```lean
theorem cross_law_fault_certs_ok : crossLawFaultCerts.all Fault.ok = true := by
  decide +kernel
```

Sama staðreynd er einnig sett fram sem sjálfstætt `Proved`-vottorð í
[`IsLaw/Generated/Norms/Pilot.lean`, l. 27–32](../IsLaw/Generated/Norms/Pilot.lean#L27-L32):

```lean
def tekjuskatt_missing_84b_cert : Proved (.missingSub IsLaw.Generated.Laws.S11.act_IS_A_2002_0161 "G84B") :=
  ⟨.missingSub IsLaw.Generated.Laws.S11.act_IS_A_2002_0161 "G84B" (by decide +kernel)⟩

theorem tekjuskatt_missing_84b_holds :
    (Claim.missingSub IsLaw.Generated.Laws.S11.act_IS_A_2002_0161 "G84B").Holds :=
  Proved.sound tekjuskatt_missing_84b_cert
```

Úttak `#print axioms` fyrir báðar setningarnar:

```
'IsLaw.Tests.CrossLawValidation.cross_law_fault_certs_ok' depends on axioms: [propext, Classical.choice, Quot.sound]
'IsLaw.Generated.Norms.Pilot.tekjuskatt_missing_84b_holds' depends on axioms: [propext, Classical.choice, Quot.sound]
```

**Sannað er:** `act_IS_A_2002_0161.has "G84B" = false`, þ.e. í gögnum Lagasafns 158a fyrir lög nr. 161/2002 er ekkert ákvæði
með slóðina `G84B`, og 49. gr. laga nr. 90/2003 er til í útgáfunni. **Ekki er sannað** hvaða ákvæði löggjafinn ætlaði að vísa
til, hvort tilvísunin eigi nú að skiljast sem tilvísun í annað ákvæði né hvaða réttaráhrif villan hefur.

**Málsgreinar.** Málsgreinar allra laga eru formfærðar eftir auðkennum Lagasafns 158a (`G7M1`, `G7M2`, …), svo að sama aðferð
nær til tilvísana í málsgreinar. Í 5. gr. laga nr. 151/1996 er vísað til „2. mgr. 7. gr. laga um stjórn fiskveiða“, en 7. gr.
laga nr. 116/2006 hefur aðeins eina málsgrein. Í
[`IsLaw/Tests/ParagraphFaultCerts.lean`](../IsLaw/Tests/ParagraphFaultCerts.lean) fylgir hverju slíku vottorði
(`.danglingSubdivision` með `.missingSub act_IS_A_2006_0116 "G7/M2"`) samhengi af taginu `ParagraphGap`:

```lean
def g_xlaw_1996_0151_G5_2006_0116_G7M2 : ParagraphGap :=
  ⟨act_IS_A_2006_0116, "G7", ["G7/M1"],
   ["G7/M2"]⟩
```

`ParagraphGap.ok` krefst þess að greinin sé í gildi, að allar málsgreinar í fyrri listanum séu til og engin í þeim síðari.
Fjarvera 2. mgr. stafar því ekki af því að málsgreinar 7. gr. vanti í líkanið. Í skránni eru 46 slík vottorð: 6 milli laga,
2 innan laga og 38 úr reglugerðum til laga, sönnuð með `paragraph_fault_certs_ok`, `paragraph_gaps_ok` og
`paragraph_gaps_match`.

### 3.5 Frumvarpsgreining: 17. og 46. mál á 158. löggjafarþingi

Frumvarpsgreinirinn ([`IsLaw/Amend/Lint.lean`](../IsLaw/Amend/Lint.lean)) beitir breytingarfyrirmælum frumvarps á útdrátt úr
útgáfunni og skilar athugasemdum. 17. mál á 158. löggjafarþingi (breyting á lögum nr. 160/2010 um mannvirki) bætir nýrri 3. mgr.
við 27. gr. laganna, svo að fyrri 3.–5. mgr. verða 4.–6. mgr. Frumvarpið breytir tilvísunum í 28. og 29. gr. en ekki
tilvísuninni „skv. 3. og 4. mgr.“ í reglugerðarheimild fyrri 5. mgr. 27. gr.,
[`IsLaw/Tests/RealAlthingiBillLint.lean`, l. 131–139](../IsLaw/Tests/RealAlthingiBillLint.lean#L131-L139):

```lean
theorem bill158_17_catches_forgotten_heimild_shift :
    (lintBill mannvirki158aWorld bill158_17_asIntroduced).map (·.kind) =
      [.heimildChangedReferent, .heimildChangedReferent] := by
  decide +kernel

/-- Kjarnasönnun: ef breytingunni á 5. mgr. 27. gr. er bætt við skilar `lintBill` engum athugasemdum (`[]`). -/
theorem bill158_17_fixed_passes :
    lintBill mannvirki158aWorld bill158_17_fixed = [] := by
  decide +kernel
```

Athugasemdirnar sjálfar (fyrirspurn, keyrð gegn safninu):

```lean
open IsLaw.Amend IsLaw.Tests.RealAlthingiBillLint in
#eval (lintBill mannvirki158aWorld bill158_17_asIntroduced).map (fun f => f.detail)
```

```
["Andlag tilvísunar í IS.A.2010.0160/G27/M3 hefur breyst (fyrri texti fluttur í IS.A.2010.0160/G27/M4) („reglugerð ... skv. 3. og 4. mgr.“)",
 "Andlag tilvísunar í IS.A.2010.0160/G27/M4 hefur breyst (fyrri texti fluttur í IS.A.2010.0160/G27/M5) („reglugerð ... skv. 3. og 4. mgr.“)"]
```

46. mál (breyting á lögum nr. 90/2003 um tekjuskatt) setur „18 ára“ í stað „16 ára“ í 6., 58. og 64. gr. Orðin „16 ára“ koma
tvisvar fyrir í 58. gr. án þess að fyrirmælin tilgreini „tvívegis“ eða „hvarvetna“,
[`RealAlthingiBillLint.lean`, l. 193–195](../IsLaw/Tests/RealAlthingiBillLint.lean#L193-L195):

```lean
theorem bill158_46_catches_ambiguous_58gr :
    (lintBill tekjuskatt158aWorld bill158_46_asIntroduced).map (·.kind) = [.ambiguousQuote] := by
  decide +kernel
```

**Sannað er:** fyrir frumvörpin *eins og breytingarfyrirmæli þeirra eru sett fram í Lean* og fyrir þann útdrátt úr lögunum sem
skráður er í skránni (`mannvirki158aWorld`, `tekjuskatt158aWorld`) skilar greinirinn nákvæmlega þessum athugasemdum, og lagfærð
útgáfa hvors frumvarps stenst án athugasemda. **Ekki er sannað** að framsetningin í Lean sé rétt þýðing á texta frumvarpanna,
né hvaða réttaráhrif athugasemdirnar hafa eða hvernig bregðast ætti við þeim.

### 3.6 Keyranleg rökfræði: kærufrestir og lágmarksréttur til endurskoðunar dómstóla

[`IsLaw/Logic/AdminProcedure.lean`](../IsLaw/Logic/AdminProcedure.lean) er keyranlegt líkan af kæruleiðum samkvæmt 26.–28. gr.
stjórnsýslulaga nr. 37/1993, 20. og 22. gr. upplýsingalaga nr. 140/2012, 38. gr. laga nr. 90/2018, 59. gr. laga nr. 160/2010,
4. og 6. gr. laga nr. 130/2011, 3. og 6. gr. laga nr. 85/1997 og 60. og 70. gr. stjórnarskrárinnar. Hvort kæra sé tæk er
reiknað svona, [l. 159–164](../IsLaw/Logic/AdminProcedure.lean#L159-L164):

```lean
def adminAppealAdmissible (d : AdminDomain) (daysSinceNotice : Nat) (excusableDelay : Bool) : Bool :=
  match (appealRule d).deadlineDays with
  | none => false
  | some lim =>
      if daysSinceNotice ≤ lim then true
      else excusableDelay && decide (daysSinceNotice ≤ oneYearHardCapDays)
```

Kæra sem borin er fram 45 dögum eftir tilkynningu (fyrirspurn, keyrð gegn safninu):

```lean
open IsLaw.Logic.AdminProcedure in
#eval (adminAppealAdmissible .generalAdmin 45 false, adminAppealAdmissible .infoAccess 45 false)
```

```
(true, false)
```

Í líkaninu er kæran því tæk samkvæmt almennu reglunni (90 dagar) en ekki samkvæmt 30 daga fresti upplýsingalaga. Þetta er
ekki aðeins reiknað fyrir einn dag heldur sannað almennt, [l. 194–196 og 209–215](../IsLaw/Logic/AdminProcedure.lean#L194-L215):

```lean
theorem judicial_review_floor (d : AdminDomain) :
    judicialReviewAvailable d = true ∧ (remedyChain d).getLast? = some .districtCourt := by
  cases d <;> decide +kernel
```

```lean
theorem lex_specialis_deadline_trap_window (t : Nat) (h1 : 30 < t) (h2 : t ≤ 90) :
    isLexSpecialisDeadlineTrap .infoAccess t = true ∧
    isLexSpecialisDeadlineTrap .buildingPermit t = true ∧
    isLexSpecialisDeadlineTrap .generalAdmin t = false := by
  have hnotle : ¬ (t ≤ 30) := Nat.not_le_of_gt h1
  simp [isLexSpecialisDeadlineTrap, adminAppealAdmissible, appealRule, hasAdminAppeal,
        generalDeadlineDays, h2, hnotle]
```

`judicial_review_floor` segir að á öllum fjórum sviðum líkansins ljúki keðju réttarúrræða hjá almennum dómstólum.
`lex_specialis_deadline_trap_window` segir að fyrir **sérhvern** dag `t` þar sem `30 < t ≤ 90` sé kæra innan almenna frestsins en
of seint fram komin samkvæmt sérlögunum. Úttak `#print axioms`:

```
'IsLaw.Logic.AdminProcedure.judicial_review_floor' does not depend on any axioms
'IsLaw.Logic.AdminProcedure.lex_specialis_deadline_trap_window' depends on axioms: [propext]
```

Setningin `all_rule_locs_in_force` í sömu skrá sannar einnig að öll 13 ákvæðin sem líkanið byggir á séu í gildi í Lagasafni 158a.
**Sannað er** það sem líkanið segir. **Ekki er sannað** að líkanið lýsi gildandi rétti rétt, t.d. að „þrír mánuðir“ jafngildi 90
dögum, að skipting í fjögur svið sé tæmandi eða að engar aðrar sérreglur eigi við. Reglutaflan er merkt `Basis.extracted`.

### 3.7 Hvað þýða `decide +kernel` og hvítlisti frumsendna?

**`decide +kernel`.** Flestar athuganir í safninu eru föll sem skila `Bool` (`Ref.ok`, `Fault.ok`, `CoreLawModule.ok` o.s.frv.).
Fullyrðingin `f gögn = true` er ákvarðanleg: hægt er að reikna hana. `decide` breytir slíkum útreikningi í sönnun, og
`+kernel` merkir að **kjarninn sjálfur** framkvæmir útreikninginn á gögnunum, án flýtileiða. Ef fallið skilar `false` er engin
sönnun til og skráin stenst ekki tögun. Bannað er að nota `native_decide`, sem myndi treysta þýddum vélarkóða í stað kjarnans.

**Almennar setningar.** Setningar á borð við `Ref.ok_sound`, `Cert.sound` og `late_appeal_hard_cap` gilda um *öll* gildi af
tilteknu tagi, ekki aðeins um tiltekin gögn. Þær eru sannaðar með hefðbundnum sönnunaraðferðum Lean (`cases`, `simp`,
`omega` o.fl.) og kjarninn fer yfir sönnunina á sama hátt.

**Hvítlisti frumsendna.** Frumsenda er fullyrðing sem er samþykkt án sönnunar. Í safninu má hver setning aðeins byggja á
þremur stöðluðum frumsendum Lean: `propext` (jafngildar fullyrðingar eru jafnar), `Quot.sound` (um kvótatög) og
`Classical.choice` (valfrumsendan). `#print axioms` sýnir hvaða frumsendur setning notar; `tools/audit.sh` og sneiðaskrifturnar
hafna hverri setningu sem notar aðrar frumsendur, auk þess sem leitað er að `sorry`, `admit`, `native_decide`, `axiom`,
`implemented_by` og `@[extern` í öllum `.lean`-skrám.

## 4. Hvað er ekki sannað?

Kjarninn sannar formlegar fullyrðingar um gögnin. Hann sannar ekki eftirfarandi:

- **Lagalega merkingu.** Reglur (`Norm`) eru skráður skilningur á ákvæðum. Kjarninn athugar formgerð þeirra (staðsetningu, að
  tilvitnun sé ekki tóm og að tilvísanir vísi á ákvæði sem eru til) en ekki hvort tegund, aðili, skilyrði eða undantekning sé rétt
  greind.
- **Rétta lögskýringu.** Engin setning í safninu segir hvernig dómstóll eða stjórnvald myndi skýra ákvæði. Merkingin
  `basis := .extracted` segir einmitt að um túlkun lesna úr texta sé að ræða.
- **Réttaráhrif villna.** Vottorð um að 84. gr. b laga nr. 161/2002 sé ekki til í útgáfunni segir ekkert um hvort tilvísunin í
  49. gr. laga nr. 90/2003 sé óvirk, hvort hana eigi að skýra með hliðsjón af lögskýringargögnum eða hvort bráðabirgða- eða
  lagaskilaákvæði breyti niðurstöðunni.
- **Atburði eftir viðmiðunardag.** Allt miðast við Lagasafn 158a (1. október 2026). Síðari lög kunna að hafa lagfært villur eða
  valdið nýjum.
- **Samræmi við Stjórnartíðindi.** Gögnin miðast við Lagasafn, sem er ritstýrð samantekt (`Bindingness.editorialComp`).
  Birtur texti í Stjórnartíðindum er hinn bindandi texti. Kjarninn ber gögnin hvorki saman við Stjórnartíðindi né við frumtexta
  Lagasafns: hann sannar að gögnin séu innbyrðis samræmd, ekki að þau séu rétt afrit. Tilvitnanir í reglum og tengslum eru ekki
  bornar saman við texta ákvæðanna.
- **Líkön og útdrætti.** Setningar um stjórnsýslulíkanið og frumvarpsgreininn gilda um líkanið og framsetninguna í Lean. Hvort
  líkanið eða framsetningin sé rétt er ekki sannað.

Þessi mörk eru byggð inn í tagkerfið. `Proved c` verður aðeins smíðað úr kjarnavottorði (`Cert c`), og ekkert fall breytir
túlkun (`Attestation`) í `Proved`. Eftirfarandi fyrirspurn reynir að nota túlkun sem sönnun:

```lean
import IsLaw
open IsLaw

-- Túlkun sem merkt er `.extracted` er `Attestation`, ekki `Proved`.
def tulkun : Attestation .extracted :=
  { bindingness := .nonBinding
    claimDesc   := "27. gr. laga nr. 37/1993 mælir fyrir um þriggja mánaða kærufrest"
    sourceQuote := "Kæra skal borin fram innan þriggja mánaða"
    sourceRef   := "IS.A.1993.0037/G27"
    note        := "" }

-- Tilraun til að nota túlkunina sem sönnun: tagvilla.
def tilraun : Proved (.missingSub IsLaw.Generated.Laws.S07.act_IS_A_1993_0037 "G999") := tulkun
```

Lean hafnar skránni (slóð skrárinnar og línunúmer eru felld brott úr úttakinu):

```
error: Type mismatch
  tulkun
has type
  Attestation Basis.extracted
but is expected to have type
  Proved (Claim.missingSub Generated.Laws.S07.act_IS_A_1993_0037 "G999")
```

Af taginu einu má því ráða hvort niðurstaða sé kjarnasönnuð staðreynd um útgáfuna eða merkt túlkun.

## 5. Til hvers má nota þetta?

Í töflunni er greint á milli þess sem **sýnt er í safninu**, þess sem er sýnt **að hluta** og þess sem er **möguleg útvíkkun**.

| Notkun | Staða |
|---|---|
| [Tilvísanir í brottfallin eða óþekkt ákvæði](#51-tilvísanir-í-brottfallin-eða-óþekkt-ákvæði) | Sýnt í safninu |
| [Greining frumvarpa fyrir samþykkt](#52-greining-frumvarpa-fyrir-samþykkt) | Sýnt á tveimur frumvörpum |
| [Áhrifagreining við breytingu eða brottfall ákvæðis](#53-áhrifagreining-við-breytingu-eða-brottfall-ákvæðis) | Að hluta |
| [Lagastoð reglugerða](#54-lagastoð-reglugerða) | Sýnt í safninu |
| [Lagaleit og tengslanet](#55-lagaleit-og-tengslanet) | Að hluta |
| [Samræmi við endurútgáfu eða endurskoðun lagasafns](#56-samræmi-við-endurútgáfu-eða-endurskoðun-lagasafns) | Möguleg útvíkkun |
| [Kennsla og rannsóknir](#57-kennsla-og-rannsóknir) | Möguleg notkun |
| [Grunnur fyrir lagatækni](#58-grunnur-fyrir-lagatækni) | Möguleg notkun |

### 5.1 Tilvísanir í brottfallin eða óþekkt ákvæði

*Sýnt í safninu.* Tilvísun er borin saman við ákvæðalista þeirra laga sem vísað er til. Ef slóðin er ekki til eða ákvæðið er merkt
brottfallið er villan skráð og, þar sem hún varðar heila grein, sönnuð með `Fault.ok`. Niðurstöður: 10 tilvísunarvillur milli laga
([`results/cross_law_faults.csv`](../results/cross_law_faults.csv), þar af 4 með kjarnavottorði), 11 innri tilvísunarvillur
([`results/internal_faults.csv`](../results/internal_faults.csv), þar af 9 með kjarnavottorði) og 177 kjarnasannaðar
formgerðarvillur í [`IsLaw/Generated/Faults/`](../IsLaw/Generated/Faults). Dæmi er villan í 49. gr. laga nr. 90/2003 í kafla 3.4.

### 5.2 Greining frumvarpa fyrir samþykkt

*Sýnt á tveimur frumvörpum á 158. löggjafarþingi.* Breytingarfyrirmæli frumvarps (`AmendOp`: að skipta út orðum, bæta við ákvæði,
fella brott, endurtölusetja o.s.frv.) eru sett fram í Lean og þeim beitt á útdrátt úr gildandi lögum. Greinirinn skilar
athugasemdum á borð við:

- `heimildChangedReferent`: tilvísun í reglugerðarheimild fær nýtt andlag þegar málsgreinar færast (17. mál);
- `ambiguousQuote`: orðin sem skipta á út koma oftar en einu sinni fyrir (46. mál);
- `targetNotFound`, `quoteNotFound`, `danglingRef`, `refToRepealed`, `changedReferent`.

Til þess að beita greininum á öll frumvörp þyrfti að setja breytingarfyrirmæli hvers frumvarps fram í Lean og nota fulla útgáfu
laganna í stað útdráttar; það er útvíkkun.

### 5.3 Áhrifagreining við breytingu eða brottfall ákvæðis

*Að hluta.* Þar sem tilvísanir og tengsl eru gögn með nákvæmum endapunktum má spyrja hvaða ákvæði vísa til tiltekinnar greinar.
Fyrirspurn yfir 2.236 staðfestar tilvísanir grunnsafnsins (keyrð gegn safninu):

```lean
import IsLaw

open IsLaw

-- Allar 2.236 staðfestar tilvísanir grunnsafnsins.
def allRefs : List Ref :=
  IsLaw.Generated.Refs.R00.refs ++ IsLaw.Generated.Refs.R01.refs ++ IsLaw.Generated.Refs.R02.refs ++
  IsLaw.Generated.Refs.R03.refs ++ IsLaw.Generated.Refs.R04.refs ++ IsLaw.Generated.Refs.R05.refs ++
  IsLaw.Generated.Refs.R06.refs ++ IsLaw.Generated.Refs.R07.refs ++ IsLaw.Generated.Refs.R08.refs

-- Hvaða ákvæði vísa til tiltekinnar greinar stjórnsýslulaga nr. 37/1993?
def visaTil (path : String) : List (String × String) :=
  (allRefs.filter fun r => r.dst.act.id.code == "IS.A.1993.0037" && r.dst.path == path).map
    fun r => (r.src.act.numberYear, r.src.path)

#eval allRefs.length
#eval (allRefs.filter (·.dst.act.id.code == "IS.A.1993.0037")).length
#eval visaTil "G24"
```

```
2236
74
[("58/1998", "G19A"), ("80/2016", "G35A"), ("80/2022", "G208"), ("150/2019", "G5")]
```

Samkvæmt þessum gögnum vísa 74 staðfestar tilvísanir til stjórnsýslulaga, og til 24. gr. þeirra vísa 19. gr. a laga nr. 58/1998
um þjóðlendur, 35. gr. a laga nr. 80/2016 um útlendinga, 208. gr. laga nr. 80/2022 um loftferðir og 5. gr. laga nr. 150/2019 um
innheimtu opinberra skatta og gjalda. Ef 24. gr. yrði felld brott myndu þessar tilvísanir ekki lengur standast `Ref.ok`, og
setningin `refs_all_ok` félli. Sama á við um tengsl (`HierarchyEdge`) í sneiðunum, sem krefjast þess að báðir endapunktar séu í
gildi.

Takmörkun: 2.236 tilvísanir eru þær sem staðfestar hafa verið til ákvæða í gildi, ekki allar tilvísanir í Lagasafni. Fullbúið
áhrifagreiningartól sem nær til allra tilvísana, tengsla og reglugerða og skilar niðurstöðu fyrir hvert breytt ákvæði er útvíkkun.

### 5.4 Lagastoð reglugerða

*Sýnt í safninu.* Reglugerðir vísa í heimildarákvæðum sínum til laga. Ef lögin sem vísað er til eru skráð fallin úr gildi er það
sannað sem villa af tegundinni `heimildMissingTarget`. Dæmi úr
[`IsLaw/Generated/Faults/F02.lean`, l. 47](../IsLaw/Generated/Faults/F02.lean#L47):

```lean
  ⟨"6929ffd7255a", .heimildMissingTarget, [.authority, .reference], .editorialComp, .proved, ⟨IsLaw.Generated.Regs.Active.act_IS_B_2007_0464, "R53_52.gr.", some 53⟩, "samkvæmt 141. gr. laga um loftferðir nr. 60/1998", .repealedTarget IsLaw.Generated.Laws.S10.act_IS_A_1998_0060 "", "52. gr. reglugerðar nr. 464/2007 vísar til laga nr. 60/1998 („samkvæmt 141. gr. laga um loftferðir nr. 60/1998“), en í útgáfu 158a Lagasafns (1. okt. 2026) eru þau lög skráð felld úr gildi. Ekki hefur verið metið hvort bráðabirgðaákvæði eða lagaskilaákvæði veiti reglugerðinni áframhaldandi lagastoð."⟩,
```

52. gr. reglugerðar nr. 464/2007 um flugvelli vísar til laga nr. 60/1998 um loftferðir, sem eru skráð fallin úr gildi. Í
grunnsafninu eru 30 slíkar villur sannaðar með `faults_all_ok`. Í
[`results/reg_law_faults.csv`](../results/reg_law_faults.csv) eru auk þess 1.859 tilvísanir reglugerða til laga sem leysast ekki,
þar af 455 í heimildarákvæðum. Þær 38 sem vísa til málsgreinar sem ekki er til hafa kjarnavottorð (sjá kafla 3.4);
öðrum fylgja ekki sérstök kjarnavottorð. **Ekki er sannað** að reglugerðin skorti lagastoð: nýrri
lög (hér lög nr. 80/2022 um loftferðir) eða lagaskilaákvæði kunna að veita henni stoð. Niðurstaðan sýnir hvar þörf er á lögfræðilegri
athugun.

### 5.5 Lagaleit og tengslanet

*Að hluta.* Þar sem allar tilvísanir eru gögn má reikna tengslanet laga. Samkvæmt
[`results/cross_law_graph_summary.json`](../results/cross_law_graph_summary.json) vísa 206 gildandi lög til stjórnsýslulaga nr.
37/1993 og 205 til almennra hegningarlaga nr. 19/1940; þau eru mest tilvitnuðu lögin. Þessar tölur eru birtar niðurstöður
reiknaðar úr tilvísunum; kjarninn sannreynir endapunkta tengsla og staðfestra tilvísana, en ekki hverja tölu í samantektinni.
Leit í reglum eftir tegund (t.d. öll refsiákvæði, `NSub.refsiakvaedi`, eða allar reglugerðarheimildir) er möguleg með
fyrirspurnum á borð við þær í [NOTKUN.md](NOTKUN.md); leitarviðmót er útvíkkun.

### 5.6 Samræmi við endurútgáfu eða endurskoðun lagasafns

*Möguleg útvíkkun.* Safnið lýsir einni útgáfu. Sömu athuganir mætti keyra á nýja útgáfu Lagasafns eða á endurskoðaðan lagabálk:
að vísirinn sé samfelldur og tæmandi, að hver grein hafi afgreiðslu (`Coverage.complete`), að tilvísanir og tengsl leysist og að
engin greinarnúmer séu tvítekin. Samanburður tveggja útgáfa (hvaða ákvæði hurfu, hvaða tilvísanir urðu óvirkar) er ekki hluti af
safninu; tagið `ReleaseManifest` og varanleg ákvæðanúmer (`node`) eru hugsuð sem grundvöllur fyrir slíkan samanburð.

### 5.7 Kennsla og rannsóknir

*Möguleg notkun.* Safnið sýnir með nákvæmum hætti muninn á því sem formlega má sanna um lagatexta (formgerð, tilvísanir, talningar)
og því sem krefst lögfræðilegs mats (merking, túlkun, réttaráhrif). Stjórnsýslulíkanið í kafla 3.6 sýnir hvernig reglur um
kærufresti, *lex specialis* og tæmingu kæruleiða má setja fram sem keyranlegar reglur og sanna almennar fullyrðingar um þær.
Gögnin nýtast einnig til megindlegra rannsókna á lagasafninu, t.d. á tegundum reglna eða þéttleika tilvísana.

### 5.8 Grunnur fyrir lagatækni

*Möguleg notkun.* Hugbúnaður sem þarf að vísa í lög (t.d. málaskrár, leiðbeiningarkerfi eða tól sem merkja lagatilvísanir í
skjölum) getur byggt á `Loc` og `Ref` í stað frjáls texta. Tilvísun sem stenst `Ref.ok` er staðfest gagnvart útgáfunni af
kjarnanum, og þegar ný útgáfa kemur sýnir endurkeyrsla hvaða tilvísanir þarf að uppfæra. Safnið býður ekki upp á slíkt
forritunarviðmót umfram Lean-einingarnar sjálfar.

## 6. Hvernig á að prófa sjálf(ur)

Setjið upp [elan](https://github.com/leanprover/elan) og keyrið:

```bash
git clone https://github.com/legalcode-md/lean-icelandic-law.git
cd lean-icelandic-law
lake build                                   # sjálfgefið markmið: kjarnatög, beinagrind, tilvísanir, villur, prófanir
lake build IsLaw.Generated.Statutes.V055     # lagasneiðin með stjórnsýslulögum nr. 37/1993
bash tools/audit.sh                          # bannorð og hvítlisti frumsendna
```

Vistið síðan eftirfarandi sem `/tmp/Prufa.lean` (utan safnsins) og keyrið `lake env lean /tmp/Prufa.lean` úr rót safnsins:

```lean
import IsLaw
import IsLaw.Generated.Statutes.V055

open IsLaw

abbrev ssl := IsLaw.Generated.Laws.S07.act_IS_A_1993_0037

#eval ssl.title
example : ssl.live "G27" = true := by decide +kernel
example : IsLaw.Generated.Laws.S11.act_IS_A_2002_0161.has "G84B" = false := by decide +kernel

#print axioms IsLaw.Generated.Statutes.V055.shard_all_ok
#print axioms IsLaw.Tests.CrossLawValidation.cross_law_fault_certs_ok
```

Úttak:

```
"Stjórnsýslulög"
'IsLaw.Generated.Statutes.V055.shard_all_ok' depends on axioms: [propext, Classical.choice, Quot.sound]
'IsLaw.Tests.CrossLawValidation.cross_law_fault_certs_ok' depends on axioms: [propext, Classical.choice, Quot.sound]
```

Prófið að breyta `"G27"` í `"G999"` eða `"G84B"` í `"G84"`: þá hafnar Lean skránni, því að fullyrðingin er ekki lengur sönn um
gögnin. Fleiri fyrirspurnir, m.a. um reglur sem skráðar eru við einstakar greinar og um reglugerðasneiðar, eru í
[NOTKUN.md](NOTKUN.md#fyrirspurnir-í-lean).

---

Safnið er rannsóknarverkefni og ekki lögfræðiráðgjöf. Opinberan texta laga og reglugerða er að finna í Stjórnartíðindum og
Lagasafni.
