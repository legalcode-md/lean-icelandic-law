import IsLaw.Kernel.Basic
import IsLaw.Kernel.Epistemic
import IsLaw.Kernel.Norm
import IsLaw.Kernel.Hierarchy
import IsLaw.Generated.Laws.S01
import IsLaw.Generated.Laws.S07
import IsLaw.Generated.Laws.S09
import IsLaw.Generated.Laws.S12
import IsLaw.Generated.Laws.S14

/-!
# IsLaw.Norms.PublicLaw — Fjórar stoðir íslensks allsherjarréttar

Formfærir, með fullri þekju á greinastigi, fjögur kjarnalög íslensks allsherjarréttar og
tengir þau við Stjórnarskrá lýðveldisins Íslands nr. 33/1944:

| Eining                   | Lög                                                   | Greinar  |
|--------------------------|-------------------------------------------------------|----------|
| `stjornsyslulogModule`   | Stjórnsýslulög nr. 37/1993                            | 50       |
| `stjornartidindiModule`  | Lög um Stjórnartíðindi og Lögbirtingablað nr. 15/2005 | 10       |
| `umbodsmadurModule`      | Lög um umboðsmann Alþingis nr. 85/1997                | 19       |
| `upplysingalogModule`    | Upplýsingalög nr. 140/2012                            | 38       |

Sérhver `quote`, `upperQuote` og `lowerQuote` er tekin orðrétt úr texta greinarinnar
í Lagasafni 158a; kjarninn kannar aðeins að tilvitnanir séu ekki tómar, ekki samsvörun þeirra við textann. Sérhver `Coverage.worded` telur listavísi
sérhverrar greinar á efsta stigi (slóð `G<n>`) í lögunum, svo að `Coverage.complete` sannar að sérhver
grein hafi skýra ráðstöfun (`.read` eða `.noNorm`).

Það sem kjarninn sannar (`publicLaw_all_ok`): sérhver liður og sérhvert mark í `refs` situr á
ákvæði sem er til, gerð er grein fyrir sérhverri grein, og sérhver `HierarchyEdge` tengir tvö ákvæði
í gildi í lögum sem eru í gildi. Lýsing hverrar reglu og hverra tengsla í skilningi Hohfelds og lögfræðinnar
er túlkun merkt með `Basis` (sjálfgefið `.extracted`), aldrei kjarnasönnun á lagalegri merkingu.
-/

namespace IsLaw.Norms.PublicLaw
open IsLaw

/-! ## Festir gerningar og hjálparföll fyrir staðsetningar -/

abbrev stjskr : Act := IsLaw.Generated.Laws.S01.act_IS_A_1944_0033
abbrev act37_1993 : Act := IsLaw.Generated.Laws.S07.act_IS_A_1993_0037
abbrev act15_2005 : Act := IsLaw.Generated.Laws.S12.act_IS_A_2005_0015
abbrev act85_1997 : Act := IsLaw.Generated.Laws.S09.act_IS_A_1997_0085
abbrev act140_2012 : Act := IsLaw.Generated.Laws.S14.act_IS_A_2012_0140

/-- Staðsetning í stjórnarskrá nr. 33/1944. -/
def sk (p : String) (i : Nat) : Loc := ⟨stjskr, p, some i⟩
/-- Staðsetning í stjórnsýslulögum nr. 37/1993. -/
def l37 (p : String) (i : Nat) : Loc := ⟨act37_1993, p, some i⟩
/-- Staðsetning í lögum um Stjórnartíðindi og Lögbirtingablað nr. 15/2005. -/
def l15 (p : String) (i : Nat) : Loc := ⟨act15_2005, p, some i⟩
/-- Staðsetning í lögum um umboðsmann Alþingis nr. 85/1997. -/
def l85 (p : String) (i : Nat) : Loc := ⟨act85_1997, p, some i⟩
/-- Staðsetning í upplýsingalögum nr. 140/2012. -/
def l140 (p : String) (i : Nat) : Loc := ⟨act140_2012, p, some i⟩

/-! ## Stjórnsýslulög nr. 37/1993 (50 greinar) -/

private def stjornsyslulog_p0 : List NormItem := [
  ⟨l37 "G1" 0, .read [
    { kind := .effect, subs := [.stjornvaldsakvordun],
      who := "stjórnvöld ríkis og sveitarfélaga",
      what := "lögin gilda um ákvarðanir um rétt eða skyldu manna",
      scope := "stjórnsýsla ríkis og sveitarfélaga",
      quote := "Lögin gilda þegar stjórnvöld, þar á meðal stjórnsýslunefndir, taka ákvarðanir um rétt eða skyldu manna." },
    { kind := .exemption, subs := [.almennt],
      who := "stjórnvöld", what := "lögin gilda ekki um samningu almennra stjórnvaldsfyrirmæla",
      quote := "Þau gilda þó ekki um samningu reglugerða né annarra almennra stjórnvaldsfyrirmæla." },
    { kind := .effect, subs := [.almennt],
      who := "stjórnvöld", what := "hæfisreglur II. kafla gilda einnig um einkaréttarlega samninga",
      quote := "Ákvæði II. kafla um sérstakt hæfi gilda einnig um gerð samninga einkaréttar eðlis." }
  ]⟩,
  ⟨l37 "G2" 4, .read [
    { kind := .exemption, subs := [.lagaskil],
      who := "stjórnvöld", what := "lögin gilda ekki um fullnustu- og skiptameðferð",
      quote := "gilda ekki um þinglýsingu, aðfarargerðir, kyrrsetningu, löggeymslu, lögbann, nauðungarsölu, greiðslustöðvun, nauðasamninga, gjaldþrotaskipti, skipti á dánarbúum eða önnur opinber skipti." },
    { kind := .effect, subs := [.lagaskil],
      who := "löggjafinn", what := "strangari málsmeðferðarreglur annarra laga halda gildi sínu",
      quote := "Ákvæði annarra laga, sem hafa að geyma strangari málsmeðferðarreglur en lög þessi mæla fyrir um, halda gildi sínu." }
  ]⟩,
  ⟨l37 "G3" 7, .read [
    { kind := .definition, subs := [.almennt],
      who := "starfsmaður eða nefndarmaður", what := "er vanhæfur sé hann aðili máls eða fyrirsvarsmaður/umboðsmaður aðila",
      quote := "Starfsmaður eða nefndarmaður er vanhæfur til meðferðar máls: 1. Ef hann er aðili máls, fyrirsvarsmaður eða umboðsmaður aðila." },
    { kind := .definition, subs := [.almennt],
      who := "starfsmaður eða nefndarmaður", what := "almenna hæfisreglan: aðstæður sem draga óhlutdrægni í efa",
      quote := "6. Ef að öðru leyti eru fyrir hendi þær aðstæður sem eru fallnar til þess að draga óhlutdrægni hans í efa með réttu." },
    { kind := .exemption, subs := [.almennt],
      who := "starfsmaður eða nefndarmaður", what := "smávægilegir hagsmunir valda ekki vanhæfi",
      quote := "Eigi er þó um vanhæfi að ræða ef þeir hagsmunir, sem málið snýst um, eru það smávægilegir" }
  ]⟩,
  ⟨l37 "G4" 10, .read [
    { kind := .prohibition, subs := [.almennt],
      who := "vanhæfur starfsmaður", what := "má ekki taka þátt í undirbúningi, meðferð eða úrlausn máls",
      quote := "Sá sem er vanhæfur til meðferðar máls má ekki taka þátt í undirbúningi, meðferð eða úrlausn þess." },
    { kind := .duty, subs := [.almennt],
      who := "vanhæfur nefndarmaður", what := "skal yfirgefa fundarsal við afgreiðslu máls",
      quote := "Nefndarmaður, sem vanhæfur er til meðferðar máls, skal yfirgefa fundarsal við afgreiðslu þess." }
  ]⟩,
  ⟨l37 "G5" 13, .read [
    { kind := .duty, subs := [.almennt],
      who := "starfsmaður", what := "skal án tafar vekja athygli yfirmanns á vanhæfisástæðum",
      quote := "Starfsmaður, sem veit um ástæður er kunna að valda vanhæfi hans, skal án tafar vekja athygli yfirmanns stofnunar á þeim." },
    { kind := .power, subs := [.stjornvaldsakvordun],
      who := "yfirmaður stofnunar", what := "ákveður hvort starfsmanni beri að víkja sæti",
      quote := "Yfirmaður stofnunar ákveður hvort starfsmanni hennar beri að víkja sæti." },
    { kind := .power, subs := [.stjornvaldsakvordun],
      who := "stjórnsýslunefnd", what := "ákveður hvort nefndarmönnum beri að víkja sæti",
      quote := "Stjórnsýslunefnd ákveður hvort nefndarmönnum, einum eða fleiri, beri að víkja sæti." }
  ]⟩,
  ⟨l37 "G6" 18, .read [
    { kind := .duty, subs := [.almennt],
      who := "sá er veitir stöðuna", what := "skal setja staðgengil þegar starfsmaður víkur sæti",
      quote := "Þegar starfsmaður víkur sæti og ekki er til staðar annar hæfur starfsmaður skal sá er veitir stöðuna setja staðgengil til þess að fara með málið sem til úrlausnar er." }
  ]⟩,
  ⟨l37 "G7" 20, .read [
    { kind := .duty, subs := [.almennt],
      who := "stjórnvald", what := "leiðbeiningarskylda gagnvart þeim sem til þess leita",
      quote := "Stjórnvald skal veita þeim sem til þess leita nauðsynlega aðstoð og leiðbeiningar varðandi þau mál sem snerta starfssvið þess." },
    { kind := .duty, subs := [.almennt],
      who := "stjórnvald", what := "skal framsenda erindi utan starfssviðs á réttan stað",
      quote := "ber því að framsenda erindið á réttan stað svo fljótt sem unnt er." }
  ]⟩,
  ⟨l37 "G8" 23, .read [
    { kind := .procedure, subs := [.almennt],
      who := "stjórnvöld og aðilar", what := "upphafsdagur frests telst ekki með",
      quote := "Þar sem kveðið er á um frest í lögum telst sá dagur, sem fresturinn er talinn frá, ekki með í frestinum." },
    { kind := .procedure, subs := [.almennt],
      who := "stjórnvöld og aðilar", what := "frestur lengist ef lokadagur er almennur frídagur",
      quote := "Ef lokadagur frests er almennur frídagur lengist fresturinn til næsta opnunardags þar á eftir." }
  ]⟩,
  ⟨l37 "G9" 26, .read [
    { kind := .duty, subs := [.almennt],
      who := "stjórnvald", what := "málshraðaregla",
      quote := "Ákvarðanir í málum skulu teknar svo fljótt sem unnt er." },
    { kind := .duty, subs := [.almennt],
      who := "stjórnvald", what := "skal skýra aðila frá fyrirsjáanlegum töfum",
      quote := "Þegar fyrirsjáanlegt er að afgreiðsla máls muni tefjast ber að skýra aðila máls frá því." },
    { kind := .right, subs := [.kaeruheimild],
      who := "aðili máls", what := "má kæra óhæfilegan drátt á afgreiðslu máls",
      quote := "Dragist afgreiðsla máls óhæfilega er heimilt að kæra það til þess stjórnvalds sem ákvörðun í málinu verður kærð til." }
  ]⟩,
  ⟨l37 "G10" 31, .read [
    { kind := .duty, subs := [.stjornvaldsakvordun],
      who := "stjórnvald", what := "rannsóknarregla: mál skal nægjanlega upplýst fyrir ákvörðun",
      quote := "Stjórnvald skal sjá til þess að mál sé nægjanlega upplýst áður en ákvörðun er tekin í því." }
  ]⟩,
  ⟨l37 "G11" 33, .read [
    { kind := .duty, subs := [.stjornvaldsakvordun],
      who := "stjórnvöld", what := "jafnræðisregla: gæta samræmis og jafnræðis í lagalegu tilliti",
      quote := "Við úrlausn mála skulu stjórnvöld gæta samræmis og jafnræðis í lagalegu tilliti." },
    { kind := .prohibition, subs := [.stjornvaldsakvordun],
      who := "stjórnvöld", what := "óheimilt að mismuna aðilum á ómálefnalegum grundvelli",
      quote := "Óheimilt er að mismuna aðilum við úrlausn mála á grundvelli sjónarmiða, byggðum á kynferði þeirra, kynþætti, litarhætti, þjóðerni, trúarbrögðum, stjórnmálaskoðunum, þjóðfélagsstöðu, ætterni eða öðrum sambærilegum ástæðum." }
  ]⟩,
  ⟨l37 "G12" 36, .read [
    { kind := .duty, subs := [.stjornvaldsakvordun],
      who := "stjórnvald", what := "meðalhófsregla: íþyngjandi ákvörðun aðeins ef vægara úrræði dugar ekki",
      quote := "Stjórnvald skal því aðeins taka íþyngjandi ákvörðun þegar lögmætu markmiði, sem að er stefnt, verður ekki náð með öðru og vægara móti." },
    { kind := .duty, subs := [.stjornvaldsakvordun],
      who := "stjórnvald", what := "ekki farið strangar í sakirnar en nauðsyn ber til",
      quote := "Skal þess þá gætt að ekki sé farið strangar í sakirnar en nauðsyn ber til." }
  ]⟩,
  ⟨l37 "G13" 38, .read [
    { kind := .right, subs := [.stjornvaldsakvordun],
      who := "aðili máls", what := "andmælaréttur áður en stjórnvald tekur ákvörðun",
      exc := ["afstaða aðila og rök liggja fyrir í gögnum málsins", "augljóslega óþarft"],
      quote := "Aðili máls skal eiga þess kost að tjá sig um efni máls áður en stjórnvald tekur ákvörðun í því" }
  ]⟩,
  ⟨l37 "G14" 40, .read [
    { kind := .duty, subs := [.almennt],
      who := "stjórnvald", what := "skal tilkynna aðila um meðferð máls",
      refs := [l37 "G13" 38],
      quote := "skal stjórnvald, svo fljótt sem því verður við komið, vekja athygli aðila á því að mál hans sé til meðferðar" }
  ]⟩,
  ⟨l37 "G15" 42, .read [
    { kind := .right, subs := [.almennt],
      who := "aðili máls", what := "upplýsingaréttur aðila að gögnum máls",
      quote := "Aðili máls á rétt á aðgangi að skjölum og öðrum gögnum er mál varða." },
    { kind := .power, subs := [.gjaldtokuheimild, .reglugerdarheimild],
      who := "ráðherra", what := "ákveður gjaldskrá fyrir ljósrit og afrit gagna",
      quote := "Ráðherra ákveður með gjaldskrá hvað greiða skuli fyrir ljósrit og afrit gagna sem veitt eru samkvæmt lögum þessum" },
    { kind := .effect, subs := [.almennt],
      who := "stjórnvöld", what := "þagnarskylduákvæði takmarka ekki upplýsingarétt aðila",
      quote := "Lagaákvæði um þagnarskyldu takmarka ekki skyldu til þess að veita aðgang að gögnum samkvæmt þessari grein." }
  ]⟩,
  ⟨l37 "G16" 49, .read [
    { kind := .exemption, subs := [.almennt],
      who := "aðili máls", what := "réttur nær ekki til fundargerða ríkisráðs og ríkisstjórnar",
      quote := "Réttur aðila máls til aðgangs að gögnum tekur ekki til: 1. Fundargerða ríkisráðs og ríkisstjórnar" },
    { kind := .exemption, subs := [.almennt],
      who := "aðili máls", what := "réttur nær ekki til vinnuskjala",
      quote := "3. Vinnuskjala sem stjórnvald hefur ritað til eigin afnota." },
    { kind := .duty, subs := [.almennt],
      who := "stjórnvald", what := "skal veita aðgang að öðru efni skjals",
      quote := "skal veita aðila aðgang að öðru efni skjalsins." }
  ]⟩,
  ⟨l37 "G17" 52, .read [
    { kind := .permission, subs := [.stjornvaldsakvordun],
      who := "stjórnvald", what := "má takmarka aðgang aðila að gögnum vegna ríkari hagsmuna",
      quote := "Þegar sérstaklega stendur á er stjórnvaldi heimilt að takmarka aðgang aðila máls að gögnum ef hagsmunir hans af því að notfæra sér vitneskju úr þeim þykja eiga að víkja fyrir mun ríkari almanna- eða einkahagsmunum" }
  ]⟩,
  ⟨l37 "G18" 54, .read [
    { kind := .permission, subs := [.almennt],
      who := "stjórnvald", what := "má setja aðila frest til að kynna sér gögn og tjá sig",
      quote := "Stjórnvaldi er heimilt að setja málsaðila ákveðinn frest til þess að kynna sér gögn máls og tjá sig um það." },
    { kind := .right, subs := [.almennt],
      who := "aðili máls", what := "getur krafist frestunar máls",
      quote := "getur aðili á hvaða stigi málsmeðferðar sem er krafist þess að afgreiðslu málsins sé frestað" }
  ]⟩,
  ⟨l37 "G19" 57, .read [
    { kind := .duty, subs := [.stjornvaldsakvordun],
      who := "stjórnvald", what := "synjun um aðgang skal tilkynnt og rökstudd",
      quote := "Ákvörðun stjórnvalds um að synja málsaðila um aðgang að gögnum máls eða takmarka hann að nokkru leyti skal tilkynnt aðila og rökstudd í samræmi við V. kafla laga þessara." },
    { kind := .right, subs := [.kaeruheimild],
      who := "aðili máls", what := "má kæra synjun um aðgang að gögnum",
      when_ := "innan 14 daga",
      quote := "Kæra má synjun eða takmörkun til þess stjórnvalds sem ákvörðun í málinu verður kærð til." },
    { kind := .procedure, subs := [.kaeruheimild],
      who := "aðili máls", what := "kærufrestur 14 dagar",
      quote := "Kæra skal borin fram innan 14 daga frá því að aðila var tilkynnt um ákvörðunina." }
  ]⟩,
  ⟨l37 "G20" 60, .read [
    { kind := .duty, subs := [.stjornvaldsakvordun],
      who := "stjórnvald", what := "skal tilkynna aðila ákvörðun",
      quote := "Eftir að stjórnvald hefur tekið ákvörðun skal hún tilkynnt aðila máls nema það sé augljóslega óþarft." },
    { kind := .effect, subs := [.stjornvaldsakvordun],
      who := "aðili máls", what := "ákvörðun bindandi þegar hún er komin til aðila",
      quote := "Ákvörðun er bindandi eftir að hún er komin til aðila." },
    { kind := .duty, subs := [.kaeruheimild],
      who := "stjórnvald", what := "skal leiðbeina um kæruheimild, kærufresti og kærugjöld",
      quote := "2. kæruheimild, þegar hún er fyrir hendi, kærufresti og kærugjöld, svo og hvert beina skuli kæru" }
  ]⟩,
  ⟨l37 "G21" 65, .read [
    { kind := .right, subs := [.stjornvaldsakvordun],
      who := "aðili máls", what := "getur krafist skriflegs rökstuðnings",
      quote := "Aðili máls getur krafist þess að stjórnvald rökstyðji ákvörðun sína skriflega hafi slíkur rökstuðningur ekki fylgt ákvörðuninni þegar hún var tilkynnt." },
    { kind := .procedure, subs := [.almennt],
      who := "aðili máls og stjórnvald", what := "14 daga frestir til beiðni og svars",
      quote := "Beiðni um rökstuðning fyrir ákvörðun skal bera fram innan 14 daga frá því að aðila var tilkynnt ákvörðunin og skal stjórnvald svara henni innan 14 daga frá því að hún barst." },
    { kind := .duty, subs := [.kaeruheimild],
      who := "æðra stjórnvald", what := "úrskurðum í kærumálum skal ávallt fylgja rökstuðningur",
      quote := "Úrskurðum í kærumálum skal ávallt fylgja rökstuðningur." }
  ]⟩,
  ⟨l37 "G22" 70, .read [
    { kind := .duty, subs := [.stjornvaldsakvordun],
      who := "stjórnvald", what := "rökstuðningur skal vísa til réttarreglna",
      quote := "Í rökstuðningi skal vísa til þeirra réttarreglna sem ákvörðun stjórnvalds er byggð á." },
    { kind := .duty, subs := [.stjornvaldsakvordun],
      who := "stjórnvald", what := "rökstuðningur skal greina meginsjónarmið við mat",
      quote := "Að því marki, sem ákvörðun byggist á mati, skal í rökstuðningnum greina frá þeim meginsjónarmiðum sem ráðandi voru við matið." }
  ]⟩,
  ⟨l37 "G23" 75, .read [
    { kind := .power, subs := [.stjornvaldsakvordun],
      who := "stjórnvald", what := "getur breytt ákvörðun þar til hún er tilkynnt",
      quote := "Stjórnvald getur breytt ákvörðun sinni þar til hún hefur verið tilkynnt aðila máls." },
    { kind := .permission, subs := [.stjornvaldsakvordun],
      who := "stjórnvald", what := "má leiðrétta bersýnilegar villur",
      quote := "er stjórnvaldi heimilt að leiðrétta bersýnilegar villur í henni" }
  ]⟩,
  ⟨l37 "G24" 78, .read [
    { kind := .right, subs := [.stjornvaldsakvordun],
      who := "aðili máls", what := "réttur til endurupptöku máls",
      quote := "á aðili máls rétt á því að mál sé tekið til meðferðar á ný ef: 1. ákvörðun hefur byggst á ófullnægjandi eða röngum upplýsingum um málsatvik" },
    { kind := .procedure, subs := [.almennt],
      who := "stjórnvald", what := "endurupptaka útilokuð eftir ár nema veigamiklar ástæður",
      quote := "Mál verður þó ekki tekið upp að nýju ef ár er liðið frá fyrrgreindum tímamörkum nema veigamiklar ástæður mæli með því." }
  ]⟩
]

private def stjornsyslulog_p1 : List NormItem := [
  ⟨l37 "G25" 81, .read [
    { kind := .power, subs := [.stjornvaldsakvordun],
      who := "stjórnvald", what := "afturköllun ákvörðunar að eigin frumkvæði",
      quote := "Stjórnvald getur afturkallað ákvörðun sína að eigin frumkvæði, sem tilkynnt hefur verið aðila máls, þegar: 1. það er ekki til tjóns fyrir aðila, eða 2. ákvörðun er ógildanleg." }
  ]⟩,
  ⟨l37 "G26" 83, .read [
    { kind := .right, subs := [.kaeruheimild, .stjornvaldsakvordun],
      who := "aðili máls", what := "almenn kæruheimild til æðra stjórnvalds",
      exc := ["annað leiði af lögum eða venju"],
      quote := "Aðila máls er heimilt að kæra stjórnvaldsákvörðun til æðra stjórnvalds til þess að fá hana fellda úr gildi eða henni breytt nema annað leiði af lögum eða venju." },
    { kind := .procedure, subs := [.kaeruheimild],
      who := "aðili máls", what := "ákvörðun sem bindur ekki enda á mál verður ekki kærð sérstaklega",
      quote := "Ákvörðun, sem ekki bindur enda á mál, verður ekki kærð fyrr en málið hefur verið til lykta leitt." }
  ]⟩,
  ⟨l37 "G27" 86, .read [
    { kind := .procedure, subs := [.kaeruheimild],
      who := "aðili máls", what := "kærufrestur þrír mánuðir",
      quote := "Kæra skal borin fram innan þriggja mánaða frá því að aðila máls var tilkynnt um stjórnvaldsákvörðun, nema lög mæli á annan veg." },
    { kind := .procedure, subs := [.kaeruheimild],
      who := "aðili máls", what := "kærufrestur hefst ekki fyrr en rökstuðningur er tilkynntur",
      refs := [l37 "G21" 65],
      quote := "Þegar aðili fer fram á rökstuðning skv. 21. gr. hefst kærufrestur ekki fyrr en rökstuðningur hefur verið tilkynntur honum." },
    { kind := .permission, subs := [.kaeruheimild],
      who := "æðra stjórnvald", what := "má lengja kærufrest í sérstökum tilvikum",
      quote := "Áður en kærufrestur rennur út er æðra stjórnvaldi heimilt í sérstökum tilvikum að lengja kærufrest." }
  ]⟩,
  ⟨l37 "G28" 93, .read [
    { kind := .duty, subs := [.kaeruheimild],
      who := "æðra stjórnvald", what := "skal vísa of seint framkominni kæru frá nema undantekning eigi við",
      refs := [l37 "G27" 86],
      quote := "Hafi kæra borist að liðnum kærufresti skal vísa henni frá, nema: 1. afsakanlegt verði talið að kæran hafi ekki borist fyrr, eða 2. veigamiklar ástæður mæla með því að kæran verði tekin til meðferðar." },
    { kind := .procedure, subs := [.kaeruheimild],
      who := "æðra stjórnvald", what := "ársfrestur ytri mörk",
      quote := "Kæru skal þó ekki sinnt ef meira en ár er liðið frá því að ákvörðun var tilkynnt aðila." }
  ]⟩,
  ⟨l37 "G29" 96, .read [
    { kind := .effect, subs := [.kaeruheimild],
      who := "aðili máls", what := "kæra frestar ekki réttaráhrifum",
      quote := "Stjórnsýslukæra frestar ekki réttaráhrifum ákvörðunar." },
    { kind := .power, subs := [.kaeruheimild, .stjornvaldsakvordun],
      who := "æðra stjórnvald", what := "má fresta réttaráhrifum kærðrar ákvörðunar",
      quote := "Æðra stjórnvaldi er þó heimilt að fresta réttaráhrifum hinnar kærðu ákvörðunar meðan kæra er til meðferðar þar sem ástæður mæla með því." }
  ]⟩,
  ⟨l37 "G30" 101, .read [
    { kind := .procedure, subs := [.kaeruheimild],
      who := "æðra stjórnvald", what := "málsmeðferðarreglur gilda í kærumálum",
      quote := "Við meðferð kærumáls skal fylgja ákvæðum II.–VI. og VIII. kafla laganna eftir því sem við getur átt." },
    { kind := .permission, subs := [.kaeruheimild],
      who := "æðra stjórnvald", what := "munnlegur málflutningur í vandasömum málum",
      quote := "Heimilt er að ákveða að mál skuli flutt munnlega" }
  ]⟩,
  ⟨l37 "G31" 104, .read [
    { kind := .duty, subs := [.kaeruheimild],
      who := "æðra stjórnvald", what := "úrskurður í kærumáli skal vera skriflegur",
      quote := "Úrskurður æðra stjórnvalds í kærumáli skal ávallt vera skriflegur" },
    { kind := .duty, subs := [.kaeruheimild],
      who := "æðra stjórnvald", what := "úrskurðarorð",
      quote := "5. Aðalniðurstöðu skal draga saman í lok úrskurðar í sérstakt úrskurðarorð." }
  ]⟩,
  ⟨l37 "G32" 106, .read [
    { kind := .duty, subs := [.almennt],
      who := "sá sem skipar í stjórnsýslunefnd", what := "skal skipa aðalmenn og jafnmarga varamenn",
      quote := "skal ávallt skipa aðalmenn og jafnmarga varamenn samtímis." }
  ]⟩,
  ⟨l37 "G33" 109, .read [
    { kind := .duty, subs := [.almennt],
      who := "formaður stjórnsýslunefndar", what := "boðar til fundar með hæfilegum fyrirvara",
      quote := "Formaður stjórnsýslunefndar boðar til fundar og skal boða til hans með hæfilegum fyrirvara." },
    { kind := .duty, subs := [.almennt],
      who := "formaður stjórnsýslunefndar", what := "skylt að boða fund krefjist meiri hluti þess",
      quote := "Formanni er skylt að boða til fundar ef meiri hluti nefndarmanna krefst þess." }
  ]⟩,
  ⟨l37 "G34" 112, .read [
    { kind := .procedure, subs := [.almennt],
      who := "stjórnsýslunefnd", what := "ályktunarhæfi",
      quote := "Stjórnsýslunefnd er ályktunarhæf þegar meiri hluti nefndarmanna situr fund." },
    { kind := .procedure, subs := [.almennt],
      who := "stjórnsýslunefnd", what := "afl atkvæða ræður",
      quote := "Afl atkvæða ræður úrslitum mála nema öðruvísi sé fyrir mælt í lögum." },
    { kind := .effect, subs := [.almennt],
      who := "stjórnsýslunefnd", what := "jöfn atkvæði: tillaga fallin",
      quote := "Verði atkvæði jöfn telst tillaga fallin." }
  ]⟩,
  ⟨l37 "G35" 115, .read [
    { kind := .power, subs := [.stjornvaldsakvordun],
      who := "stjórnvald", what := "ákveður hvort rafræn meðferð standi til boða",
      quote := "Stjórnvald ákveður hvort boðið verður upp á þann valkost að nota rafræna miðlun upplýsinga við meðferð máls." },
    { kind := .duty, subs := [.almennt],
      who := "stjórnvald", what := "skal nota rafræna miðlun óski aðili þess",
      quote := "skal nota rafræna miðlun upplýsinga við meðferð máls óski aðili þess sérstaklega." }
  ]⟩,
  ⟨l37 "G36" 119, .read [
    { kind := .effect, subs := [.almennt],
      who := "aðilar og stjórnvöld", what := "rafræn gögn fullnægja skilyrði um skriflegt form",
      quote := "skulu gögn á rafrænu formi talin fullnægja þessum áskilnaði, enda séu þau tæknilega aðgengileg móttakanda" }
  ]⟩,
  ⟨l37 "G37" 121, .read [
    { kind := .effect, subs := [.almennt],
      who := "aðilar og stjórnvöld", what := "rafræn gögn jafngilda frumriti ef óbreytt",
      quote := "Þegar sett lög, almenn stjórnvaldsfyrirmæli eða venjur áskilja að skjal skuli vera í frumriti skulu gögn á rafrænu formi talin fullnægja þessum áskilnaði ef tryggt er að gögnin séu óbreytt frá upprunalegri gerð." },
    { kind := .exemption, subs := [.almennt],
      who := "aðilar", what := "á ekki við um viðskiptabréf",
      quote := "Þetta á þó ekki við um viðskiptabréf eða önnur bréf þar sem fjárhagsleg réttindi eru bundin við handhöfn bréfsins." }
  ]⟩,
  ⟨l37 "G38" 124, .read [
    { kind := .permission, subs := [.stjornvaldsakvordun],
      who := "stjórnvald", what := "má heimila rafræna undirskrift",
      quote := "er stjórnvaldi heimilt að ákveða að rafræn undirskrift komi í stað eiginhandarundirskriftar" },
    { kind := .effect, subs := [.almennt],
      who := "aðilar og stjórnvöld", what := "fullgild rafræn undirskrift fullnægir áskilnaði um undirskrift",
      quote := "skal ætíð teljast fullnægja áskilnaði laga um undirskrift." }
  ]⟩,
  ⟨l37 "G39" 128, .read [
    { kind := .effect, subs := [.stjornvaldsakvordun],
      who := "aðili máls", what := "rafræn stjórnvaldsákvörðun telst birt þegar aðili á kost á að kynna sér hana",
      quote := "Stjórnvaldsákvörðun eða önnur gögn á rafrænu formi teljast birt aðila þegar hann á þess kost að kynna sér efni þeirra." },
    { kind := .duty, subs := [.almennt],
      who := "stjórnvald", what := "skal staðfesta móttöku gagna",
      quote := "Stjórnvald skal að eigin frumkvæði staðfesta að því hafi borist gögn, eftir því sem unnt er." }
  ]⟩,
  ⟨l37 "G40" 132, .read [
    { kind := .duty, subs := [.almennt],
      who := "stjórnvald", what := "varðveisla rafrænna gagna",
      quote := "Stjórnvald skal varðveita rafræn gögn þannig að unnt sé að sannreyna efni og uppruna þeirra síðar með aðgengilegum hætti." }
  ]⟩,
  ⟨l37 "G41" 134, .read [
    { kind := .right, subs := [.almennt],
      who := "starfsmenn ríkis og sveitarfélaga", what := "tjáningarfrelsi opinberra starfsmanna",
      quote := "Hver sá sem starfar á vegum ríkis eða sveitarfélaga hefur frelsi til að tjá sig opinberlega um atriði er tengjast starfi hans" },
    { kind := .effect, subs := [.almennt],
      who := "starfsmenn ríkis og sveitarfélaga", what := "lögbrot falla ekki undir þagnarskyldu",
      quote := "Undir þagnarskyldu falla ekki upplýsingar um lögbrot eða aðra ámælisverða háttsemi starfsmanna stjórnvalda." }
  ]⟩,
  ⟨l37 "G42" 137, .read [
    { kind := .duty, subs := [.almennt],
      who := "starfsmenn ríkis og sveitarfélaga", what := "þagnarskylda",
      quote := "Hver sá sem starfar á vegum ríkis eða sveitarfélaga er bundinn þagnarskyldu um upplýsingar sem eru trúnaðarmerktar á grundvelli laga eða annarra reglna" },
    { kind := .duty, subs := [.almennt],
      who := "fyrrverandi starfsmenn", what := "þagnarskylda helst eftir starfslok",
      quote := "Þagnarskylda helst þótt látið sé af starfi." },
    { kind := .penalty, subs := [.refsiakvaedi],
      who := "opinberir starfsmenn", what := "brot á þagnarskyldu varðar refsingu skv. 136. gr. hgl.",
      quote := "Brot á þagnarskyldu samkvæmt þessari grein varðar refsingu skv. 136. gr. almennra hegningarlaga." }
  ]⟩,
  ⟨l37 "G43" 143, .read [
    { kind := .permission, subs := [.almennt],
      who := "stjórnvald", what := "má miðla trúnaðarupplýsingum með samþykki eða lagaheimild",
      quote := "Stjórnvaldi er heimilt að miðla upplýsingum sem háðar eru þagnarskyldu til þriðja manns hafi þar til bær aðili gefið samþykki sitt til þess eða á grundvelli lagaheimildar." },
    { kind := .effect, subs := [.almennt],
      who := "stjórnvöld", what := "þagnarskylda fellur niður þegar upplýsingar verða aðgengilegar skv. upplýsingalögum",
      quote := "Þagnarskylda fellur niður þegar upplýsingar verða aðgengilegar almenningi á grundvelli fyrirmæla upplýsingalaga" }
  ]⟩,
  ⟨l37 "G44" 149, .read [
    { kind := .prohibition, subs := [.almennt],
      who := "starfsmenn ríkis og sveitarfélaga", what := "bann við misnotkun aðstöðu til upplýsingaöflunar",
      quote := "Hverjum þeim sem starfar á vegum ríkis eða sveitarfélaga er óheimilt að notfæra sér aðstöðu sína til þess að afla upplýsinga sem þagnarskylda ríkir um og ekki hafa þýðingu fyrir störf hans." },
    { kind := .penalty, subs := [.refsiakvaedi],
      who := "starfsmenn ríkis og sveitarfélaga", what := "refsing skv. 139. gr. hgl.",
      quote := "Brot á þagnarskyldu samkvæmt þessari grein varðar refsingu skv. 139. gr. almennra hegningarlaga." }
  ]⟩,
  ⟨l37 "G45" 151, .read [
    { kind := .duty, subs := [.almennt],
      who := "málsaðili", what := "þagnarskylda um trúnaðarmerkt skjal",
      refs := [l37 "G15" 42, l37 "G42" 137],
      quote := "er hann bundinn þagnarskyldu um inntak þess og er eingöngu heimilt að nota upplýsingarnar að svo miklu leyti sem nauðsynlegt er til að gæta hagsmuna sinna við meðferð málsins." },
    { kind := .penalty, subs := [.refsiakvaedi],
      who := "málsaðilar, vitni og umsagnaraðilar", what := "sektir eða fangelsi allt að einu ári",
      quote := "Brot á þagnarskyldu samkvæmt þessari grein varða sektum eða fangelsi allt að einu ári." }
  ]⟩,
  ⟨l37 "G46" 157, .read [
    { kind := .prohibition, subs := [.almennt],
      who := "stjórnvald", what := "má ekki miðla tölfræðigögnum áfram til nota í öðrum tilgangi",
      quote := "má hlutaðeigandi stjórnvald ekki miðla slíkum upplýsingum áfram til annars stjórnvalds til nota í öðrum tilgangi." }
  ]⟩,
  ⟨l37 "G47" 160, .read [
    { kind := .duty, subs := [.almennt],
      who := "verktakar sem veita borgurum þjónustu á vegum stjórnvalda", what := "þagnarskylda",
      refs := [l37 "G42" 137],
      quote := "skulu verktakinn og starfsmenn hans bundnir þagnarskyldu um það sem þeir fá vitneskju um við að veita borgurum þjónustu og leynt á að fara skv. 42. gr." },
    { kind := .penalty, subs := [.refsiakvaedi],
      who := "verktakar", what := "sektir eða fangelsi allt að einu ári",
      quote := "Brot á ákvæðum þessarar greinar varða sektum eða fangelsi allt að einu ári." }
  ]⟩,
  ⟨l37 "G48" 163, .read [
    { kind := .power, subs := [.reglugerdarheimild],
      who := "ráðherra", what := "setur reglugerð um meðferð trúnaðarupplýsinga",
      quote := "Ráðherra setur reglugerð til að tryggja örugga meðferð trúnaðarupplýsinga hjá stjórnsýslu ríkisins" },
    { kind := .duty, subs := [.almennt],
      who := "ráðherra", what := "gefur út leiðbeiningar fyrir sveitarfélög",
      quote := "Ráðherra gefur út leiðbeiningar um reglur sveitarfélaga um meðferð trúnaðarupplýsinga." }
  ]⟩,
  ⟨l37 "G49" 165, .read [
    { kind := .effect, subs := [.gildistaka],
      who := "Stjórnsýslulög", what := "gildistaka 1. janúar 1994",
      when_ := "1994-01-01",
      quote := "Lög þessi öðlast gildi 1. janúar 1994." },
    { kind := .effect, subs := [.lagaskil],
      who := "stjórnvöld", what := "lögin gilda um mál sem koma til meðferðar eftir gildistöku",
      quote := "Beita skal lögum þessum einvörðungu um mál sem koma til meðferðar hjá stjórnvöldum eftir gildistöku laganna." }
  ]⟩,
  ⟨l37 "G50" 169, .noNorm "Brottfallin grein („…“); 50. gr. birtist aðeins sem úrfelldur texti í Lagasafni 158a."⟩
]

def stjornsyslulogCoverage : Coverage :=
  { act := act37_1993,
    worded := List.flatten [
      [some 0, some 4, some 7, some 10, some 13, some 18, some 20, some 23, some 26, some 31,
       some 33, some 36, some 38, some 40, some 42, some 49, some 52, some 54, some 57, some 60,
       some 65, some 70, some 75, some 78],
      [some 81, some 83, some 86, some 93, some 96, some 101, some 104, some 106, some 109, some 112,
       some 115, some 119, some 121, some 124, some 128, some 132, some 134, some 137, some 143, some 149,
       some 151, some 157, some 160, some 163, some 165, some 169]],
    items := List.flatten [stjornsyslulog_p0, stjornsyslulog_p1] }

def stjornsyslulogLinks : List HierarchyEdge := [
  { id := "stjskr-2--37/1993-1",
    kind := .constitutionalConstraint,
    upper := sk "G2" 2, lower := l37 "G1" 0,
    upperQuote := "Forseti og önnur stjórnarvöld samkvæmt stjórnarskrá þessari og öðrum landslögum fara með framkvæmdarvaldið.",
    lowerQuote := "Lögin gilda þegar stjórnvöld, þar á meðal stjórnsýslunefndir, taka ákvarðanir um rétt eða skyldu manna.",
    rationale := "Lögmæti framkvæmdarvalds: stjórnvöld fara einungis með framkvæmdarvald samkvæmt stjórnarskrá og lögum; stjórnsýslulög taka til allrar beitingar þess valds þegar teknar eru ákvarðanir um rétt og skyldu manna." },
  { id := "stjskr-65--37/1993-11",
    kind := .constitutionalConstraint,
    upper := sk "G65" 156, lower := l37 "G11" 33,
    upperQuote := "Allir skulu vera jafnir fyrir lögum og njóta mannréttinda án tillits til kynferðis, trúarbragða, skoðana, þjóðernisuppruna, kynþáttar, litarháttar, efnahags, ætternis og stöðu að öðru leyti.",
    lowerQuote := "Óheimilt er að mismuna aðilum við úrlausn mála á grundvelli sjónarmiða, byggðum á kynferði þeirra, kynþætti, litarhætti, þjóðerni, trúarbrögðum, stjórnmálaskoðunum, þjóðfélagsstöðu, ætterni eða öðrum sambærilegum ástæðum.",
    rationale := "Jafnræðisregla stjórnarskrárinnar (65. gr.) er útfærð við töku stjórnvaldsákvarðana með jafnræðisreglu 11. gr." },
  { id := "stjskr-70--37/1993-13",
    kind := .constitutionalConstraint,
    upper := sk "G70" 176, lower := l37 "G13" 38,
    upperQuote := "Öllum ber réttur til að fá úrlausn um réttindi sín og skyldur",
    lowerQuote := "Aðili máls skal eiga þess kost að tjá sig um efni máls áður en stjórnvald tekur ákvörðun í því",
    rationale := "Sjónarmiðum 70. gr. um réttláta málsmeðferð samsvarar andmælaréttur á stjórnsýslustigi." },
  { id := "stjskr-70--37/1993-26",
    kind := .constitutionalConstraint,
    upper := sk "G70" 176, lower := l37 "G26" 83,
    upperQuote := "Öllum ber réttur til að fá úrlausn um réttindi sín og skyldur",
    lowerQuote := "Aðila máls er heimilt að kæra stjórnvaldsákvörðun til æðra stjórnvalds til þess að fá hana fellda úr gildi eða henni breytt nema annað leiði af lögum eða venju.",
    rationale := "Stjórnsýslukæra er lögbundin endurskoðunarleið sem fyllir upp í stjórnarskrárvarinn rétt manna til úrlausnar um réttindi sín og skyldur." },
  { id := "37/1993-15--140/2012-4",
    kind := .statutoryCrossLink,
    upper := l37 "G15" 42, lower := l140 "G4" 10,
    upperQuote := "Aðili máls á rétt á aðgangi að skjölum og öðrum gögnum er mál varða.",
    lowerQuote := "Lög þessi gilda ekki um aðgang að upplýsingum samkvæmt stjórnsýslulögum.",
    rationale := "Um aðgang aðila að gögnum í stjórnsýslumáli sem er til meðferðar fer eftir 15. gr. stjórnsýslulaga; upplýsingalög víkja beinlínis fyrir þeirri reglu (mörk sérreglu)." },
  { id := "37/1993-43--140/2012-5",
    kind := .statutoryCrossLink,
    upper := l37 "G43" 143, lower := l140 "G5" 15,
    upperQuote := "Þagnarskylda fellur niður þegar upplýsingar verða aðgengilegar almenningi á grundvelli fyrirmæla upplýsingalaga",
    lowerQuote := "Sé þess óskað er skylt að veita almenningi aðgang að fyrirliggjandi gögnum sem varða tiltekið mál, með þeim takmörkunum sem greinir í 6.–10. gr.",
    rationale := "Réttur almennings til aðgangs að gögnum samkvæmt 5. gr. upplýsingalaga leysir stjórnvöld undan þagnarskyldu samkvæmt 43. gr. stjórnsýslulaga." },
  { id := "37/1993-11--85/1997-2",
    kind := .statutoryCrossLink,
    upper := l37 "G11" 33, lower := l85 "G2" 4,
    upperQuote := "Við úrlausn mála skulu stjórnvöld gæta samræmis og jafnræðis í lagalegu tilliti.",
    lowerQuote := "Skal hann gæta þess að jafnræði sé í heiðri haft í stjórnsýslunni",
    rationale := "Umboðsmaður Alþingis hefur eftirlit með því að stjórnvöld virði jafnræðisreglu stjórnsýsluréttar og aðrar reglur stjórnsýslulaga." }
]

def stjornsyslulogModule : CoreLawModule :=
  { name := "Stjórnsýslulög nr. 37/1993",
    act := act37_1993,
    coverage := stjornsyslulogCoverage,
    links := stjornsyslulogLinks }

/-! ## Lög um Stjórnartíðindi og Lögbirtingablað nr. 15/2005 (10 greinar) -/

private def stjornartidindi_items : List NormItem := [
  ⟨l15 "G1" 0, .read [
    { kind := .duty, subs := [.almennt],
      who := "stjórnvöld / útgefandi", what := "birta skal öll lög, stjórnvaldsfyrirmæli og milliríkjasamninga í Stjórnartíðindum",
      quote := "Í Stjórnartíðindum skal birta öll lög, stjórnvaldsfyrirmæli og samninga við önnur ríki, svo og auglýsingar varðandi gildi þeirra." },
    { kind := .duty, subs := [.almennt],
      who := "stjórnvöld / útgefandi", what := "dómsmálaauglýsingar birtast í Lögbirtingablaði",
      quote := "Í Lögbirtingablaði skal birta dómsmálaauglýsingar" }
  ]⟩,
  ⟨l15 "G2" 3, .read [
    { kind := .duty, subs := [.almennt],
      who := "útgefandi", what := "A-deild: lög og almenn fyrirmæli æðsta handhafa framkvæmdarvalds",
      quote := "Í A-deild Stjórnartíðinda skal birta lög öll, auglýsingar og aðrar tilkynningar almenns efnis sem út eru gefnar af æðsta handhafa framkvæmdarvaldsins" },
    { kind := .permission, subs := [.logfesting],
      who := "útgefandi", what := "lögleiðing samninga/EES-reglna má vísa til C-deildar birtingar",
      refs := [l15 "G4" 9],
      quote := "er heimilt að vísa til birtingar skv. 4. gr. laganna." }
  ]⟩,
  ⟨l15 "G3" 6, .read [
    { kind := .duty, subs := [.reglugerdarheimild],
      who := "útgefandi", what := "B-deild: reglugerðir, samþykktir og auglýsingar ráðherra",
      quote := "Í B-deild Stjórnartíðinda skal birta reglugerðir, samþykktir og auglýsingar sem gefnar eru út eða staðfestar af ráðherra" },
    { kind := .duty, subs := [.reglugerdarheimild],
      who := "útgefandi", what := "B-deild: reglur stofnana sem falið er að setja reglur",
      quote := "Einnig skal þar birta reglur sem stjórnvöldum og opinberum stofnunum, öðrum en ráðuneytum, er falið lögum samkvæmt að setja." },
    { kind := .permission, subs := [.logfesting],
      who := "útgefandi", what := "B-deild má vísa til C-deildar birtingar",
      refs := [l15 "G4" 9],
      quote := "er heimilt að vísa til birtingar skv. 4. gr. laganna." }
  ]⟩,
  ⟨l15 "G4" 9, .read [
    { kind := .duty, subs := [.almennt],
      who := "útgefandi", what := "C-deild: milliríkjasamningar",
      quote := "Í C-deild Stjórnartíðinda skal birta samninga við önnur ríki og auglýsingar varðandi gildi þeirra." },
    { kind := .effect, subs := [.logfesting],
      who := "útgefandi", what := "birting í EES-viðbæti telst jafngild birting",
      quote := "Birting ákvarðana sameiginlegu EES-nefndarinnar og þeirra gerða, sem þar er vísað til, í EES-viðbæti við Stjórnartíðindi Evrópusambandsins telst jafngild birting að þessu leyti." },
    { kind := .permission, subs := [.almennt],
      who := "útgefandi", what := "heimilt að birta eingöngu erlendan frumtexta",
      quote := "Heimilt er að birta eingöngu erlendan frumtexta milliríkjasamnings" }
  ]⟩,
  ⟨l15 "G5" 12, .read [
    { kind := .power, subs := [.stjornvaldsakvordun],
      who := "ráðherra", what := "sker úr vafa um birtingarstað",
      refs := [l15 "G1" 0, l15 "G4" 9],
      quote := "Vafamál um það hvar birta skuli atriði þau er í 1.–4. gr. segir, eða hvort erindi skuli birt eða eigi, ákveður [ráðherra]." }
  ]⟩,
  ⟨l15 "G6" 14, .read [
    { kind := .establishment, subs := [.almennt],
      who := "ráðuneytið", what := "gefur Stjórnartíðindi og Lögbirtingablað út",
      quote := "[Ráðuneytið] gefur Stjórnartíðindi og Lögbirtingablað út." },
    { kind := .duty, subs := [.almennt],
      who := "stjórnvöld", what := "skylt að fá útgefanda handrit til birtingar",
      quote := "Skylt er stjórnvöldum að fá útgefanda handrit af hverju því sem afgreitt hefur verið og birta ber í Stjórnartíðindum eða Lögbirtingablaði." },
    { kind := .power, subs := [.gjaldtokuheimild],
      who := "ráðherra", what := "kveður á um auglýsingagjöld",
      quote := "[Ráðherra] kveður á um gjöld fyrir auglýsingar er aðilar eiga að greiða." }
  ]⟩,
  ⟨l15 "G7" 18, .read [
    { kind := .power, subs := [.stjornvaldsakvordun],
      who := "ráðherra", what := "getur ákveðið eingöngu rafræna útgáfu",
      quote := "[Ráðherra] getur ákveðið að Stjórnartíðindi og Lögbirtingablað skuli, að hluta eða í heild, eingöngu gefin út og þeim dreift á rafrænan hátt." },
    { kind := .duty, subs := [.almennt],
      who := "útgefandi", what := "öryggi, áreiðanleiki og varanleg varðveisla rafrænnar útgáfu",
      quote := "Við rafræna útgáfu skal tryggja öryggi og áreiðanleika birtra upplýsinga og að þær varðveitist á varanlegan hátt." },
    { kind := .power, subs := [.reglugerdarheimild],
      who := "ráðherra", what := "reglugerð um rafræna útgáfu",
      quote := "[Ráðherra] mælir í reglugerð nánar fyrir um rafræna útgáfu Stjórnartíðinda og Lögbirtingablaðs" }
  ]⟩,
  ⟨l15 "G8" 22, .read [
    { kind := .prohibition, subs := [.gildistaka],
      who := "stjórnvöld og dómstólar", what := "óbirtum almennum fyrirmælum má ekki beita",
      exc := ["ákvæði algerlega einkamálaeðlis sem aðilar hafa samið um"],
      quote := "Fyrirmælum, er felast í lögum, auglýsingum, reglugerðum, samþykktum eða öðrum slíkum ákvæðum almenns efnis, má eigi beita fyrr en birting í Stjórnartíðindum hefur farið fram" },
    { kind := .effect, subs := [.gildistaka],
      who := "stjórnvöld", what := "óbirt fyrirmæli binda stjórnvöld frá gildistöku",
      quote := "Óbirt fyrirmæli binda þó stjórnvöld frá gildistöku þeirra." },
    { kind := .effect, subs := [.gildistaka],
      who := "allir", what := "birt fyrirmæli binda frá og með deginum eftir útgáfudag",
      quote := "Birt fyrirmæli skulu binda alla frá og með deginum eftir útgáfudag þeirra Stjórnartíðinda þar sem fyrirmælin voru birt ef þau geyma ekki aðrar ákvarðanir um gildistöku sína." }
  ]⟩,
  ⟨l15 "G9" 25, .read [
    { kind := .duty, subs := [.almennt],
      who := "ráðherra", what := "sér um útgáfu lagasafns",
      quote := "Ráðherra sér um útgáfu lagasafns." },
    { kind := .effect, subs := [.almennt],
      who := "allir", what := "texti A-deildar Stjórnartíðinda gengur framar lagasafni",
      refs := [l15 "G2" 3],
      quote := "Komi fram misræmi milli texta í útgáfu lagasafns og þess texta sem birtur er í A-deild Stjórnartíðinda gildir texti Stjórnartíðinda, sbr. 2. gr." },
    { kind := .establishment, subs := [.almennt],
      who := "ráðherra", what := "þriggja manna ritstjórn lagasafns",
      quote := "Með ábyrgð og umsjón á útgáfu lagasafns fer sérstök þriggja manna ritstjórn sem ráðherra skipar til fimm ára í senn." }
  ]⟩,
  ⟨l15 "G10" 30, .read [
    { kind := .effect, subs := [.gildistaka],
      who := "Lög 15/2005", what := "öðlast þegar gildi",
      quote := "Lög þessi öðlast þegar gildi." }
  ]⟩
]

def stjornartidindiCoverage : Coverage :=
  { act := act15_2005,
    worded := [some 0, some 3, some 6, some 9, some 12, some 14, some 18, some 22, some 25, some 30],
    items := stjornartidindi_items }

def stjornartidindiLinks : List HierarchyEdge := [
  { id := "stjskr-27--15/2005-1",
    kind := .constitutionalMandate,
    upper := sk "G27" 64, lower := l15 "G1" 0,
    upperQuote := "Birta skal lög.",
    lowerQuote := "Í Stjórnartíðindum skal birta öll lög, stjórnvaldsfyrirmæli og samninga við önnur ríki, svo og auglýsingar varðandi gildi þeirra.",
    rationale := "Samkvæmt 27. gr. stjórnarskrárinnar skal birta lög en um birtingarhátt fer eftir lögum; 1. gr. laga nr. 15/2005 mælir fyrir um birtingu í Stjórnartíðindum." },
  { id := "stjskr-27--15/2005-2",
    kind := .constitutionalMandate,
    upper := sk "G27" 64, lower := l15 "G2" 3,
    upperQuote := "Um birtingarháttu og framkvæmd laga fer að landslögum.",
    lowerQuote := "Í A-deild Stjórnartíðinda skal birta lög öll",
    rationale := "Lögbundinn birtingarháttur laga: A-deild Stjórnartíðinda." },
  { id := "stjskr-27--15/2005-8",
    kind := .constitutionalMandate,
    upper := sk "G27" 64, lower := l15 "G8" 22,
    upperQuote := "Um birtingarháttu og framkvæmd laga fer að landslögum.",
    lowerQuote := "Birt fyrirmæli skulu binda alla frá og með deginum eftir útgáfudag þeirra Stjórnartíðinda þar sem fyrirmælin voru birt ef þau geyma ekki aðrar ákvarðanir um gildistöku sína.",
    rationale := "Réttaráhrif birtingar og almenn regla um gildistöku birtra reglna útfæra birtingarkröfu stjórnarskrárinnar." }
]

def stjornartidindiModule : CoreLawModule :=
  { name := "Lög um Stjórnartíðindi og Lögbirtingablað nr. 15/2005",
    act := act15_2005,
    coverage := stjornartidindiCoverage,
    links := stjornartidindiLinks }

/-! ## Lög um umboðsmann Alþingis nr. 85/1997 (19 greinar) -/

private def umbodsmadur_items : List NormItem := [
  ⟨l85 "G1" 0, .read [
    { kind := .power, subs := [.almennt],
      who := "Alþingi", what := "kýs umboðsmann Alþingis til fjögurra ára",
      quote := "Alþingi kýs umboðsmann Alþingis til fjögurra ára." },
    { kind := .definition, subs := [.almennt],
      who := "umboðsmaður", what := "kjörgengisskilyrði",
      quote := "Hann skal uppfylla skilyrði laga til að mega gegna embætti hæstaréttardómara og má ekki vera alþingismaður." },
    { kind := .power, subs := [.almennt],
      who := "Alþingi (tveir þriðju þingmanna)", what := "getur vikið umboðsmanni úr embætti",
      quote := "tveir þriðju hlutar þingmanna samþykkja að víkja honum úr embætti." }
  ]⟩,
  ⟨l85 "G2" 4, .read [
    { kind := .establishment, subs := [.almennt],
      who := "umboðsmaður Alþingis", what := "eftirlit með stjórnsýslu í umboði Alþingis",
      quote := "Hlutverk umboðsmanns er að hafa í umboði Alþingis eftirlit með stjórnsýslu ríkis og sveitarfélaga" },
    { kind := .duty, subs := [.almennt],
      who := "umboðsmaður Alþingis", what := "gæta jafnræðis og lögmætis í stjórnsýslunni",
      quote := "Skal hann gæta þess að jafnræði sé í heiðri haft í stjórnsýslunni" },
    { kind := .effect, subs := [.almennt],
      who := "umboðsmaður Alþingis", what := "sjálfstæði gagnvart fyrirmælum, þ.m.t. Alþingis",
      quote := "Umboðsmaður er í störfum sínum óháður fyrirmælum frá öðrum, þar með töldu Alþingi." }
  ]⟩,
  ⟨l85 "G3" 8, .read [
    { kind := .definition, subs := [.almennt],
      who := "umboðsmaður Alþingis", what := "starfssvið: stjórnsýsla ríkis og sveitarfélaga",
      quote := "Starfssvið umboðsmanns Alþingis tekur til stjórnsýslu ríkis og sveitarfélaga." },
    { kind := .exemption, subs := [.almennt],
      who := "umboðsmaður Alþingis", what := "starfssvið nær ekki til Alþingis (sbr. þó 11. gr.) og dómstóla",
      refs := [l85 "G11" 40],
      quote := "Starfssvið umboðsmanns tekur ekki til: a. starfa Alþingis og stofnana þess, sbr. þó 11. gr., b. starfa dómstóla" }
  ]⟩,
  ⟨l85 "G4" 13, .read [
    { kind := .right, subs := [.kaeruheimild],
      who := "hver sá sem telur sig beittan rangsleitni", what := "getur kvartað til umboðsmanns",
      refs := [l85 "G3" 8],
      quote := "Hver sá sem telur sig hafa verið beittan rangsleitni af hálfu einhvers þess aðila, sem fellur undir ákvæði 1. eða 2. mgr. 3. gr., getur kvartað af því tilefni til umboðsmanns." },
    { kind := .right, subs := [.kaeruheimild],
      who := "frelsissviptir", what := "kvörtun í lokuðu bréfi",
      quote := "Sá sem er sviptur frelsi sínu á rétt til að bera fram kvörtun við umboðsmann í lokuðu bréfi." }
  ]⟩,
  ⟨l85 "G5" 17, .read [
    { kind := .power, subs := [.almennt],
      who := "umboðsmaður Alþingis", what := "frumkvæðismál",
      quote := "Umboðsmaður getur að eigin frumkvæði ákveðið að taka mál til meðferðar." },
    { kind := .power, subs := [.almennt],
      who := "umboðsmaður Alþingis", what := "almenn athugun á starfsemi stjórnvalds",
      quote := "Hann getur jafnframt tekið starfsemi og málsmeðferð stjórnvalds til almennrar athugunar." }
  ]⟩,
  ⟨l85 "G6" 19, .read [
    { kind := .procedure, subs := [.kaeruheimild],
      who := "kvartandi", what := "kvörtun skal vera skrifleg",
      quote := "Kvörtun til umboðsmanns skal vera skrifleg" },
    { kind := .procedure, subs := [.kaeruheimild],
      who := "kvartandi", what := "ársfrestur til kvörtunar",
      quote := "Kvörtun skal bera fram innan árs frá því er stjórnsýslugerningur sá, er um ræðir, var til lykta leiddur." },
    { kind := .procedure, subs := [.kaeruheimild],
      who := "kvartandi", what := "tæma skal kæruleiðir innan stjórnsýslunnar fyrst",
      quote := "Ef skjóta má máli til æðra stjórnvalds er ekki unnt að kvarta til umboðsmanns fyrr en æðra stjórnvald hefur fellt úrskurð sinn í málinu." }
  ]⟩,
  ⟨l85 "G7" 23, .read [
    { kind := .power, subs := [.almennt],
      who := "umboðsmaður Alþingis", what := "getur krafið stjórnvöld upplýsinga og gagna",
      quote := "Umboðsmaður Alþingis getur krafið stjórnvöld og aðra sem falla undir eftirlit umboðsmanns um þær upplýsingar og skriflegar skýringar sem hann þarfnast vegna starfs síns" },
    { kind := .right, subs := [.almennt],
      who := "umboðsmaður Alþingis", what := "frjáls aðgangur að starfsstöðvum stjórnvalda",
      quote := "Umboðsmaður á frjálsan aðgang að öllum starfsstöðvum stjórnvalda" },
    { kind := .exemption, subs := [.almennt],
      who := "umboðsmaður Alþingis", what := "öryggi ríkisins og utanríkismál nema með leyfi ráðherra",
      quote := "Umboðsmaður getur ekki krafist upplýsinga er varða öryggi ríkisins eða utanríkismál sem leynt skulu fara nema með leyfi ráðherra þess sem í hlut á." }
  ]⟩,
  ⟨l85 "G8" 31, .read [
    { kind := .duty, subs := [.almennt],
      who := "umboðsmaður og starfsmenn hans", what := "þagnarskylda",
      quote := "Umboðsmanni ber að gæta þagnarskyldu um þau atvik sem honum verða kunn í starfinu og leynt eiga að fara vegna lögmætra almanna- eða einkahagsmuna." },
    { kind := .duty, subs := [.almennt],
      who := "fyrrverandi umboðsmaður og starfsmenn", what := "þagnarskylda helst eftir starfslok",
      quote := "Þagnarskyldan helst þótt látið sé af starfi." }
  ]⟩,
  ⟨l85 "G9" 33, .read [
    { kind := .duty, subs := [.almennt],
      who := "umboðsmaður Alþingis", what := "skal strax skýra stjórnvaldi frá kvörtun",
      quote := "skal þá strax skýra stjórnvaldinu frá efni kvörtunarinnar nema hætta sé á að rannsókn kunni að torveldast af þeim sökum." },
    { kind := .right, subs := [.almennt],
      who := "stjórnvald sem kvörtun beinist að", what := "kostur á að skýra málið áður en álit er gefið",
      refs := [l85 "G10" 36],
      quote := "Jafnan skal gefa stjórnvaldi, sem kvörtun beinist að, kost á að skýra málið fyrir umboðsmanni áður en hann lýkur málinu með álitsgerð skv. b-lið 2. mgr. 10. gr." }
  ]⟩,
  ⟨l85 "G10" 36, .read [
    { kind := .power, subs := [.almennt],
      who := "umboðsmaður Alþingis", what := "álit um hvort athöfn stjórnvalds brjóti í bága við lög eða vandaða stjórnsýsluhætti",
      basis := .extracted,
      quote := "Hann getur látið í ljós álit sitt á því hvort athöfn stjórnvalds brjóti í bága við lög eða hvort annars hafi verið brotið gegn vönduðum stjórnsýsluháttum" },
    { kind := .power, subs := [.almennt],
      who := "umboðsmaður Alþingis", what := "tilmæli um úrbætur",
      quote := "getur hann jafnframt beint tilmælum til stjórnvalds um úrbætur." },
    { kind := .power, subs := [.almennt],
      who := "umboðsmaður Alþingis", what := "tillaga um gjafsókn",
      quote := "Umboðsmaður getur lagt til við [ráðherra] að veitt verði gjafsókn" }
  ]⟩,
  ⟨l85 "G11" 40, .read [
    { kind := .duty, subs := [.almennt],
      who := "umboðsmaður Alþingis", what := "meinbugir á lögum: tilkynning til Alþingis, ráðherra eða sveitarstjórnar",
      quote := "Ef umboðsmaður verður þess var að meinbugir séu á gildandi lögum eða almennum stjórnvaldsfyrirmælum skal hann tilkynna það Alþingi, hlutaðeigandi ráðherra eða sveitarstjórn." }
  ]⟩,
  ⟨l85 "G12" 42, .read [
    { kind := .duty, subs := [.almennt],
      who := "umboðsmaður Alþingis", what := "árleg skýrsla til Alþingis",
      quote := "Umboðsmaður skal gefa Alþingi árlega skýrslu um starfsemi sína á liðnu almanaksári." },
    { kind := .power, subs := [.almennt],
      who := "umboðsmaður Alþingis", what := "sérstök skýrsla um stórvægileg mistök eða afbrot",
      quote := "Ef umboðsmaður verður áskynja stórvægilegra mistaka eða afbrota stjórnvalds getur hann gefið Alþingi eða hlutaðeigandi ráðherra sérstaka skýrslu um málið." },
    { kind := .power, subs := [.almennt],
      who := "umboðsmaður Alþingis", what := "ákveður opinbera tilkynningu um mál",
      quote := "Umboðsmaður ákveður sjálfur hvort hann gefur opinbera tilkynningu um mál og á hvern hátt hann gerir það." }
  ]⟩,
  ⟨l85 "G13" 47, .read [
    { kind := .power, subs := [.almennt],
      who := "forsætisnefnd Alþingis", what := "ákveður laun umboðsmanns",
      quote := "Forsætisnefnd Alþingis ákveður laun umboðsmanns." },
    { kind := .power, subs := [.almennt],
      who := "umboðsmaður Alþingis", what := "ræður starfsmenn innan fjárveitinga",
      quote := "Umboðsmaður ræður sjálfur starfsmenn sína eftir því sem fjárveitingar leyfa." }
  ]⟩,
  ⟨l85 "G14" 51, .read [
    { kind := .prohibition, subs := [.almennt],
      who := "umboðsmaður Alþingis", what := "óheimil launuð aukastörf án samþykkis forseta Alþingis",
      quote := "Umboðsmanni er óheimilt að hafa með höndum launuð störf í þágu opinberra stofnana eða einkafyrirtækja nema með samþykki forseta Alþingis." },
    { kind := .power, subs := [.almennt],
      who := "forseti Alþingis", what := "setur mann í mál þegar umboðsmaður víkur sæti",
      quote := "Þegar umboðsmaður víkur sæti við meðferð máls setur forseti Alþingis mann til þess að fara með málið." }
  ]⟩,
  ⟨l85 "G15" 55, .read [
    { kind := .duty, subs := [.almennt],
      who := "óháður löggiltur endurskoðandi", what := "endurskoðun reikninga umboðsmanns",
      quote := "Reikningar umboðsmanns skulu endurskoðaðir af óháðum löggiltum endurskoðanda sem tilnefndur er af forseta Alþingis." }
  ]⟩,
  ⟨l85 "G16" 57, .read [
    { kind := .procedure, subs := [.almennt],
      who := "dómari", what := "frávísun einkamáls gegn umboðsmanni vegna ákvarðana skv. 10. gr.",
      refs := [l85 "G10" 36],
      quote := "Dómari skal vísa frá dómi einkamáli sem höfðað er gegn umboðsmanni vegna ákvarðana sem hann tekur á grundvelli 10. gr., komi fram krafa um það frá umboðsmanni." }
  ]⟩,
  ⟨l85 "G17" 59, .read [
    { kind := .power, subs := [.reglugerdarheimild],
      who := "Alþingi", what := "setur reglur um störf umboðsmanns, birtar í A-deild",
      quote := "Alþingi setur nánari reglur um störf og starfshætti umboðsmanns og skulu þær birtar í A-deild Stjórnartíðinda." }
  ]⟩,
  ⟨l85 "G18" 61, .read [
    { kind := .permission, subs := [.almennt],
      who := "uppljóstrari", what := "má greina umboðsmanni frá brotum þrátt fyrir þagnarskyldu",
      quote := "heimilt í þágu þeirra almannahagsmuna sem umboðsmaður hefur eftirlit með að greina honum frá slíku og afhenda honum gögn þar að lútandi." },
    { kind := .prohibition, subs := [.almennt],
      who := "allir", what := "bann við óréttlátri meðferð uppljóstrara í góðri trú",
      quote := "Óheimilt er að láta hvern þann sæta óréttlátri meðferð sem í góðri trú hefur veitt umboðsmanni upplýsingar sem leitt hafa til athafna umboðsmanns vegna upplýsingagjafarinnar." },
    { kind := .penalty, subs := [.refsiakvaedi],
      who := "sá sem brýtur gegn 4. mgr.", what := "sektir eða fangelsi allt að tveimur árum",
      quote := "Brot gegn 4. mgr. varða sektum eða fangelsi allt að tveimur árum." }
  ]⟩,
  ⟨l85 "G19" 68, .read [
    { kind := .effect, subs := [.gildistaka],
      who := "Lög 85/1997", what := "öðlast þegar gildi",
      quote := "Lög þessi öðlast þegar gildi." }
  ]⟩
]

def umbodsmadurCoverage : Coverage :=
  { act := act85_1997,
    worded := [some 0, some 4, some 8, some 13, some 17, some 19, some 23, some 31, some 33, some 36,
               some 40, some 42, some 47, some 51, some 55, some 57, some 59, some 61, some 68],
    items := umbodsmadur_items }

def umbodsmadurLinks : List HierarchyEdge := [
  { id := "stjskr-2--85/1997-2",
    kind := .constitutionalMandate,
    upper := sk "G2" 2, lower := l85 "G2" 4,
    upperQuote := "Forseti og önnur stjórnarvöld samkvæmt stjórnarskrá þessari og öðrum landslögum fara með framkvæmdarvaldið.",
    lowerQuote := "Hlutverk umboðsmanns er að hafa í umboði Alþingis eftirlit með stjórnsýslu ríkis og sveitarfélaga",
    rationale := "Eftirlit Alþingis með framkvæmdarvaldinu fer meðal annars fram fyrir milligöngu umboðsmanns Alþingis, sem starfar í umboði Alþingis." },
  { id := "stjskr-2--85/1997-11",
    kind := .constitutionalMandate,
    upper := sk "G2" 2, lower := l85 "G11" 40,
    upperQuote := "Alþingi og forseti Íslands fara saman með löggjafarvaldið.",
    lowerQuote := "Ef umboðsmaður verður þess var að meinbugir séu á gildandi lögum eða almennum stjórnvaldsfyrirmælum skal hann tilkynna það Alþingi, hlutaðeigandi ráðherra eða sveitarstjórn.",
    rationale := "Meinbugir á lögum: umboðsmaður Alþingis gerir Alþingi, sem fer með löggjafarvald ásamt forseta, viðvart um meinbugi á lögum." },
  { id := "37/1993-1--85/1997-3",
    kind := .statutoryCrossLink,
    upper := l37 "G1" 0, lower := l85 "G3" 8,
    upperQuote := "Lögin gilda þegar stjórnvöld, þar á meðal stjórnsýslunefndir, taka ákvarðanir um rétt eða skyldu manna.",
    lowerQuote := "í skilningi 2. mgr. 1. gr. stjórnsýslulaga",
    rationale := "Starfssvið umboðsmanns gagnvart einkaaðilum sem falið hefur verið opinbert vald er afmarkað með vísan til hugtaksins stjórnvaldsákvörðun í 2. mgr. 1. gr. stjórnsýslulaga." },
  { id := "37/1993-26--85/1997-6",
    kind := .statutoryCrossLink,
    upper := l37 "G26" 83, lower := l85 "G6" 19,
    upperQuote := "Aðila máls er heimilt að kæra stjórnvaldsákvörðun til æðra stjórnvalds",
    lowerQuote := "Ef skjóta má máli til æðra stjórnvalds er ekki unnt að kvarta til umboðsmanns fyrr en æðra stjórnvald hefur fellt úrskurð sinn í málinu.",
    rationale := "Tæming kæruleiða: stjórnsýslukæru samkvæmt 26. gr. stjórnsýslulaga skal vera lokið áður en kvörtun er borin fram við umboðsmann Alþingis." }
]

def umbodsmadurModule : CoreLawModule :=
  { name := "Lög um umboðsmann Alþingis nr. 85/1997",
    act := act85_1997,
    coverage := umbodsmadurCoverage,
    links := umbodsmadurLinks }

/-! ## Upplýsingalög nr. 140/2012 (38 greinar) -/

private def upplysingalog_p0 : List NormItem := [
  ⟨l140 "G1" 0, .read [
    { kind := .purpose, subs := [.almennt],
      who := "Upplýsingalög", what := "gegnsæi í stjórnsýslu",
      quote := "Markmið laga þessara er að tryggja gegnsæi í stjórnsýslu og við meðferð opinberra hagsmuna" }
  ]⟩,
  ⟨l140 "G2" 2, .read [
    { kind := .effect, subs := [.almennt],
      who := "stjórnvöld", what := "lögin taka til allrar starfsemi stjórnvalda",
      quote := "Lög þessi taka til allrar starfsemi stjórnvalda." },
    { kind := .effect, subs := [.almennt],
      who := "lögaðilar í meirihlutaeigu hins opinbera", what := "falla undir lögin",
      quote := "Lög þessi taka til allrar starfsemi lögaðila sem eru að 51% hluta eða meira í eigu hins opinbera." },
    { kind := .effect, subs := [.gildistaka],
      who := "ráðherra", what := "undanþáguákvörðun tekur gildi við birtingu í B-deild",
      quote := "Ákvörðun samkvæmt þessari málsgrein tekur gildi við birtingu hennar í B-deild Stjórnartíðinda." },
    { kind := .exemption, subs := [.almennt],
      who := "umboðsmaður Alþingis o.fl.", what := "falla ekki undir lögin",
      quote := "Ákvæði laganna taka ekki til umboðsmanns Alþingis, Ríkisendurskoðunar" }
  ]⟩,
  ⟨l140 "G3" 8, .read [
    { kind := .effect, subs := [.stjornvaldsakvordun],
      who := "einkaaðilar sem falið er opinbert verkefni", what := "falla undir lögin að því leyti",
      quote := "Lög þessi taka til einkaaðila, hvort sem þeir eru í opinberri eigu eða ekki, að því leyti sem þeim hefur með lögum eða með ákvörðun eða samningi sem byggist á heimild í lögum verið falið að taka stjórnvaldsákvörðun" }
  ]⟩,
  ⟨l140 "G4" 10, .read [
    { kind := .exemption, subs := [.lagaskil],
      who := "aðili máls", what := "aðgangur skv. stjórnsýslulögum fellur utan laganna",
      quote := "Lög þessi gilda ekki um aðgang að upplýsingum samkvæmt stjórnsýslulögum." },
    { kind := .effect, subs := [.almennt],
      who := "almenningur", what := "almenn þagnarskylduákvæði takmarka ekki upplýsingarétt",
      quote := "Almenn ákvæði laga um þagnarskyldu takmarka ekki rétt til aðgangs að gögnum samkvæmt lögum þessum." },
    { kind := .effect, subs := [.lagaskil],
      who := "almenningur", what := "30 ára mörk gagnvart lögum um opinber skjalasöfn",
      quote := "Lög þessi gilda um aðgang að gögnum í 30 ár frá því að þau urðu til." }
  ]⟩,
  ⟨l140 "G5" 15, .read [
    { kind := .right, subs := [.almennt],
      who := "almenningur", what := "réttur til aðgangs að fyrirliggjandi gögnum",
      refs := [l140 "G6" 19, l140 "G10" 33],
      quote := "Sé þess óskað er skylt að veita almenningi aðgang að fyrirliggjandi gögnum sem varða tiltekið mál, með þeim takmörkunum sem greinir í 6.–10. gr." },
    { kind := .duty, subs := [.almennt],
      who := "stjórnvöld", what := "aðgangur að öðrum hlutum gagns",
      quote := "Ef ákvæði 6.–10. gr. um takmarkanir á upplýsingarétti eiga aðeins við um hluta gagns skal veita aðgang að öðrum hlutum þess." }
  ]⟩,
  ⟨l140 "G6" 19, .read [
    { kind := .exemption, subs := [.almennt],
      who := "almenningur", what := "fundargerðir ríkisráðs og ríkisstjórnar undanþegnar",
      quote := "Réttur almennings til aðgangs að gögnum tekur ekki til: 1. fundargerða ríkisráðs og ríkisstjórnar" },
    { kind := .exemption, subs := [.almennt],
      who := "almenningur", what := "vinnugögn undanþegin",
      refs := [l140 "G8" 27],
      quote := "5. vinnugagna, sbr. 8. gr." }
  ]⟩,
  ⟨l140 "G7" 21, .read [
    { kind := .exemption, subs := [.almennt],
      who := "almenningur", what := "gögn um starfssamband undanþegin",
      quote := "tekur ekki til gagna í málum sem varða umsóknir um starf, framgang í starfi eða starfssambandið að öðru leyti." },
    { kind := .duty, subs := [.almennt],
      who := "vinnuveitendur hins opinbera", what := "skylt að veita tilteknar upplýsingar um opinbera starfsmenn",
      quote := "skylt að veita upplýsingar um eftirtalin atriði sem varða opinbera starfsmenn: 1. nöfn og starfsheiti umsækjenda um starf, þegar umsóknarfrestur er liðinn" }
  ]⟩,
  ⟨l140 "G8" 27, .read [
    { kind := .definition, subs := [.almennt],
      who := "stjórnvöld", what := "skilgreining vinnugagna",
      quote := "Vinnugögn teljast þau gögn sem stjórnvöld eða [aðrir aðilar skv. I. kafla] hafa ritað eða útbúið til eigin nota við undirbúning ákvörðunar eða annarra lykta máls." },
    { kind := .duty, subs := [.almennt],
      who := "stjórnvöld", what := "afhenda skal vinnugögn sem geyma endanlega ákvörðun",
      quote := "Þrátt fyrir 5. tölul. 6. gr. ber að afhenda vinnugögn ef: 1. þar kemur fram endanleg ákvörðun um afgreiðslu máls" }
  ]⟩,
  ⟨l140 "G9" 31, .read [
    { kind := .prohibition, subs := [.almennt],
      who := "stjórnvöld", what := "vernd einkahagsmuna einstaklinga",
      quote := "Óheimilt er að veita almenningi aðgang að gögnum um einka- eða fjárhagsmálefni einstaklinga sem sanngjarnt er og eðlilegt að leynt fari, nema sá samþykki sem í hlut á." }
  ]⟩,
  ⟨l140 "G10" 33, .read [
    { kind := .permission, subs := [.almennt],
      who := "stjórnvöld", what := "takmörkun vegna mikilvægra almannahagsmuna",
      quote := "Heimilt er að takmarka aðgang almennings að gögnum þegar mikilvægir almannahagsmunir krefjast, enda hafi þau að geyma upplýsingar um: 1. öryggi ríkisins eða varnarmál" }
  ]⟩,
  ⟨l140 "G11" 35, .read [
    { kind := .permission, subs := [.almennt],
      who := "stjórnvöld", what := "aukinn aðgangur",
      quote := "Heimilt er að veita aðgang að gögnum í ríkari mæli en skylt er samkvæmt lögum þessum enda standi aðrar lagareglur því ekki í vegi" },
    { kind := .duty, subs := [.stjornvaldsakvordun],
      who := "stjórnvöld", what := "skulu taka afstöðu til aukins aðgangs við synjun",
      quote := "skal taka afstöðu til þess hvort veita eigi aðgang í ríkari mæli en skylt er" }
  ]⟩,
  ⟨l140 "G12" 38, .read [
    { kind := .duty, subs := [.almennt],
      who := "stjórnvöld", what := "takmarkanir falla niður eftir átta ár",
      refs := [l140 "G6" 19],
      quote := "Eigi aðrar takmarkanir samkvæmt lögum þessum ekki við skal veita aðgang að: 1. gögnum sem 1.–3. tölul. og 5. tölul. 6. gr. taka til þegar liðin eru átta ár frá því þau urðu til" }
  ]⟩,
  ⟨l140 "G13" 41, .read [
    { kind := .duty, subs := [.almennt],
      who := "stjórnvöld", what := "birting upplýsinga að eigin frumkvæði",
      quote := "Stjórnvöld skulu veita almenningi með reglubundnum hætti upplýsingar um starfsemi sína" },
    { kind := .duty, subs := [.almennt],
      who := "ráðuneyti", what := "rafræn birting úr málaskrám",
      quote := "Ráðuneyti í Stjórnarráði Íslands skulu birta upplýsingar úr málaskrám sínum með rafrænum hætti." },
    { kind := .duty, subs := [.almennt],
      who := "ráðherra", what := "regluleg skýrsla til Alþingis um framkvæmd laganna",
      quote := "Ráðherra skal reglulega gefa Alþingi skýrslu um framkvæmd laga þessara" },
    { kind := .power, subs := [.reglugerdarheimild],
      who := "ráðherra", what := "reglugerð um birtingu upplýsinga",
      quote := "Ráðherra skal með reglugerð kveða nánar á um það hvernig birtingu upplýsinga skv. 1. og 2. mgr. skuli hagað" }
  ]⟩,
  ⟨l140 "G13A" 46, .read [
    { kind := .establishment, subs := [.almennt],
      who := "ráðgjafi um upplýsingarétt almennings", what := "stuðla að bættri upplýsingagjöf",
      quote := "Af hálfu stjórnvalda skal starfa ráðgjafi um upplýsingarétt almennings sem hefur það hlutverk að stuðla að bættri upplýsingagjöf hins opinbera." },
    { kind := .effect, subs := [.almennt],
      who := "ráðgjafi um upplýsingarétt almennings", what := "óháður fyrirmælum ráðherra",
      quote := "en hann er í ráðgjöf sinni óháður fyrirmælum frá ráðherra og öðrum." }
  ]⟩,
  ⟨l140 "G14" 51, .read [
    { kind := .right, subs := [.almennt],
      who := "aðili", what := "aðgangur að gögnum um hann sjálfan",
      quote := "Skylt er, sé þess óskað, að veita aðila sjálfum aðgang að fyrirliggjandi gögnum ef þau hafa að geyma upplýsingar um hann sjálfan." },
    { kind := .permission, subs := [.almennt],
      who := "stjórnvöld", what := "takmörkun vegna einkamálefna annarra",
      quote := "Heimilt er að takmarka aðgang aðila að gögnum ef þau hafa jafnframt að geyma upplýsingar um einkamálefni annarra" }
  ]⟩,
  ⟨l140 "G15" 57, .read [
    { kind := .duty, subs := [.almennt],
      who := "beiðandi", what := "afmörkun beiðni",
      quote := "Sá sem fer fram á aðgang að gögnum skal tilgreina þau eða efni þess máls sem þau tilheyra" },
    { kind := .permission, subs := [.stjornvaldsakvordun],
      who := "stjórnvöld", what := "höfnun í undantekningartilvikum vegna umfangs",
      quote := "Beiðni má í undantekningartilfellum hafna ef: 1. meðferð hennar tæki svo mikinn tíma eða krefðist svo mikillar vinnu að ekki telst af þeim sökum fært að verða við henni" }
  ]⟩,
  ⟨l140 "G16" 62, .read [
    { kind := .procedure, subs := [.stjornvaldsakvordun],
      who := "beiðandi", what := "beiðni beint til þess sem tekur ákvörðun í málinu",
      quote := "skal beiðni beint til þess sem tekið hefur eða taka mun ákvörðun í málinu." },
    { kind := .procedure, subs := [.almennt],
      who := "beiðandi", what := "annars til vörsluaðila gagna",
      quote := "Annars skal beiðni beint til þess aðila sem hefur gögnin í vörslu sinni." }
  ]⟩,
  ⟨l140 "G17" 66, .read [
    { kind := .duty, subs := [.almennt],
      who := "stjórnvöld", what := "málshraði",
      quote := "Tekin skal ákvörðun um það hvort orðið verður við beiðni um aðgang að gögnum svo fljótt sem verða má." },
    { kind := .duty, subs := [.almennt],
      who := "stjórnvöld", what := "skýra frá töfum eftir sjö daga",
      quote := "Hafi beiðni ekki verið afgreidd innan sjö daga frá móttöku hennar skal skýra aðila frá ástæðum tafanna og hvenær ákvörðunar sé að vænta." },
    { kind := .right, subs := [.kaeruheimild],
      who := "beiðandi", what := "má vísa máli til úrskurðarnefndar eftir 30 virka daga",
      quote := "er beiðanda heimilt að vísa málinu til úrskurðarnefndar um upplýsingamál sem úrskurðar um rétt hans til aðgangs." }
  ]⟩,
  ⟨l140 "G18" 70, .read [
    { kind := .duty, subs := [.almennt],
      who := "stjórnvöld", what := "aðgangur á því formi sem gögn eru varðveitt á",
      quote := "Eftir því sem við verður komið skal veita aðgang að gögnum á því formi eða sniði og á þeim tungumálum sem þau eru varðveitt á" },
    { kind := .power, subs := [.gjaldtokuheimild],
      who := "ráðherra", what := "gjaldskrá fyrir ljósrit og afrit",
      quote := "Ráðherra ákveður með gjaldskrá hvað greiða skuli fyrir ljósrit og afrit gagna sem afhent eru samkvæmt lögum þessum" }
  ]⟩
]

private def upplysingalog_p1 : List NormItem := [
  ⟨l140 "G19" 75, .read [
    { kind := .duty, subs := [.stjornvaldsakvordun],
      who := "stjórnvöld", what := "synjun skal tilkynnt skriflega og rökstudd",
      quote := "Ákvörðun um að synja beiðni um aðgang að gögnum, í heild eða að hluta, sem borin hefur verið fram skriflega, skal tilkynnt skriflega og rökstudd stuttlega." },
    { kind := .duty, subs := [.kaeruheimild],
      who := "stjórnvöld", what := "leiðbeiningar um kærurétt",
      refs := [l140 "G20" 80],
      quote := "leiðbeiningar um rétt til kæru skv. 20. gr." },
    { kind := .effect, subs := [.lagaskil],
      who := "stjórnvöld", what := "stjórnsýslulög gilda að öðru leyti",
      quote := "Um málsmeðferð að öðru leyti fer eftir stjórnsýslulögum." }
  ]⟩,
  ⟨l140 "G20" 80, .read [
    { kind := .right, subs := [.kaeruheimild],
      who := "beiðandi", what := "kæra synjunar til úrskurðarnefndar um upplýsingamál",
      quote := "Heimilt er að bera synjun beiðni um aðgang að gögnum samkvæmt lögum þessum undir úrskurðarnefnd um upplýsingamál sem úrskurðar um ágreininginn." },
    { kind := .effect, subs := [.kaeruheimild],
      who := "úrskurðarnefnd um upplýsingamál", what := "sjálfstæð; úrskurðum ekki skotið til annarra stjórnvalda",
      quote := "Nefndin er sjálfstæð í störfum sínum og verður úrskurðum hennar samkvæmt lögum þessum ekki skotið til annarra stjórnvalda." }
  ]⟩,
  ⟨l140 "G21" 84, .read [
    { kind := .establishment, subs := [.almennt],
      who := "ráðherra", what := "skipar úrskurðarnefnd um upplýsingamál",
      quote := "Ráðherra skipar þrjá menn í úrskurðarnefnd um upplýsingamál til fjögurra ára og jafnmarga til vara." },
    { kind := .prohibition, subs := [.almennt],
      who := "nefndarmenn", what := "mega ekki vera fastráðnir í Stjórnarráði",
      quote := "Nefndarmenn mega ekki vera fastráðnir starfsmenn í Stjórnarráði Íslands." },
    { kind := .duty, subs := [.almennt],
      who := "nefndarmenn", what := "þagnarskylda skv. X. kafla stjórnsýslulaga",
      quote := "Nefndarmenn eru bundnir þagnarskyldu skv. X. kafla stjórnsýslulaga." }
  ]⟩,
  ⟨l140 "G22" 88, .read [
    { kind := .procedure, subs := [.kaeruheimild],
      who := "kærandi", what := "30 daga kærufrestur",
      refs := [l140 "G20" 80],
      quote := "Mál skv. 1. mgr. 20. gr. skal borið skriflega undir úrskurðarnefnd um upplýsingamál innan 30 daga frá því að þeim sem fór fram á aðgang að gögnum var tilkynnt um ákvörðun." },
    { kind := .duty, subs := [.kaeruheimild],
      who := "sá sem kæra beinist að", what := "afhenda nefndinni afrit gagna",
      quote := "Þeim sem kæra beinist að er skylt að láta nefndinni í té afrit af þeim gögnum sem kæra lýtur að" },
    { kind := .procedure, subs := [.kaeruheimild, .lagaskil],
      who := "úrskurðarnefnd um upplýsingamál", what := "VII. kafli stjórnsýslulaga gildir að öðru leyti",
      quote := "Um meðferð mála hjá úrskurðarnefndinni fer að öðru leyti eftir VII. kafla stjórnsýslulaga." }
  ]⟩,
  ⟨l140 "G23" 93, .read [
    { kind := .duty, subs := [.kaeruheimild],
      who := "úrskurðarnefnd um upplýsingamál", what := "birting úrskurðar",
      quote := "Úrskurðarnefnd um upplýsingamál skal birta úrskurð þeim sem fór fram á aðgang að gögnum og þeim sem kæra beindist að svo fljótt sem verða má" },
    { kind := .effect, subs := [.kaeruheimild],
      who := "aðilar", what := "úrskurður aðfararhæfur",
      quote := "Úrskurður samkvæmt lögum þessum um aðgang að gögnum eða afrit af þeim er aðfararhæfur, nema réttaráhrifum hans hafi verið frestað." }
  ]⟩,
  ⟨l140 "G24" 97, .read [
    { kind := .power, subs := [.kaeruheimild],
      who := "úrskurðarnefnd um upplýsingamál", what := "frestun réttaráhrifa",
      quote := "getur þá nefndin að kröfu viðkomandi ákveðið að fresta réttaráhrifum úrskurðar telji hún sérstaka ástæðu til." },
    { kind := .procedure, subs := [.almennt],
      who := "sá sem krefst frestunar", what := "mál borið undir dómstóla innan sjö daga",
      quote := "Frestun á réttaráhrifum úrskurðar skal bundin því skilyrði að mál verði borið undir dómstóla innan sjö daga frá birtingu ákvörðunar um frestunina og óskað eftir að það hljóti flýtimeðferð." }
  ]⟩,
  ⟨l140 "G25" 100, .read [
    { kind := .duty, subs := [.almennt],
      who := "úrskurðarnefnd um upplýsingamál", what := "árleg útgáfa úrskurða",
      quote := "Úrskurðarnefnd um upplýsingamál skal eigi sjaldnar en árlega gefa út úrskurði sína eða útdrætti úr þeim." }
  ]⟩,
  ⟨l140 "G26" 102, .read [
    { kind := .effect, subs := [.almennt],
      who := "stjórnvöld", what := "skráning mála fer eftir lögum um opinber skjalasöfn",
      quote := "Um skráningu mála, skjalaskrár og aðra vistun gagna og upplýsinga fer að ákvæðum [laga um opinber skjalasöfn]." }
  ]⟩,
  ⟨l140 "G27" 104, .read [
    { kind := .duty, subs := [.stjornvaldsakvordun],
      who := "stjórnvöld", what := "skráningarskylda munnlegra upplýsinga um málsatvik",
      quote := "ber stjórnvöldum, og öðrum sem lög þessi taka til, að skrá upplýsingar um málsatvik sem veittar eru munnlega" }
  ]⟩,
  ⟨l140 "G28" 107, .read [
    { kind := .purpose, subs := [.almennt],
      who := "VII. kafli", what := "aðgangur að upplýsingum um umhverfismál",
      quote := "1. tryggja almenningi aðgang að upplýsingum um umhverfismál sem opinberir aðilar hafa yfir að ráða" }
  ]⟩,
  ⟨l140 "G29" 109, .read [
    { kind := .definition, subs := [.almennt],
      who := "VII. kafli", what := "upplýsingar um umhverfismál",
      quote := "Með upplýsingum um umhverfismál er átt við hvers kyns upplýsingar í rituðu, sjónrænu, heyranlegu, rafrænu eða einhverju efnislegu formi" }
  ]⟩,
  ⟨l140 "G30" 111, .read [
    { kind := .right, subs := [.almennt],
      who := "almenningur", what := "upplýsingaréttur um umhverfismál skv. II.–V. kafla",
      refs := [l140 "G31" 113],
      quote := "Um rétt almennings til aðgangs að fyrirliggjandi upplýsingum um umhverfismál fer samkvæmt ákvæðum II.–V. kafla, sbr. þó 31. gr." }
  ]⟩,
  ⟨l140 "G31" 113, .read [
    { kind := .right, subs := [.almennt],
      who := "almenningur", what := "aðgangur að upplýsingum um mengandi losun þrátt fyrir takmarkanir",
      quote := "Þrátt fyrir ákvæði 6.–10. gr. og sérstök lagaákvæði um þagnarskyldu á almenningur rétt á því að fá aðgang að upplýsingum um mengandi losun út í umhverfið." }
  ]⟩,
  ⟨l140 "G32" 115, .read [
    { kind := .duty, subs := [.almennt],
      who := "stjórnvöld", what := "gera umhverfisupplýsingar aðgengilegar",
      quote := "Stjórnvöld skulu vinna að því að gera upplýsingar um umhverfismál aðgengilegar almenningi" },
    { kind := .power, subs := [.reglugerdarheimild],
      who := "ráðherra", what := "reglugerð um miðlun umhverfisupplýsinga",
      quote := "Ráðherra er heimilt með reglugerð að setja nánari ákvæði um miðlun slíkra upplýsinga." },
    { kind := .duty, subs := [.almennt],
      who := "stjórnvöld", what := "frumkvæðisskylda við hættu vegna mengunar",
      quote := "Stjórnvöldum er ævinlega skylt að hafa frumkvæði að upplýsingagjöf sé ástæða til að ætla að frávik vegna mengandi efna í umhverfi geti haft í för með sér hættu eða skaðleg áhrif á umhverfi eða heilsu fólks eða dýra." }
  ]⟩,
  ⟨l140 "G33" 118, .read [
    { kind := .permission, subs := [.stjornvaldsakvordun],
      who := "stjórnvöld", what := "aðgangur í rannsóknarskyni",
      quote := "Vegna rannsókna eða sambærilegrar starfsemi er stjórnvaldi, sbr. 1. mgr. 2. gr., heimilt að veita aðgang að gögnum sem undanþegin eru upplýsingarétti skv. II. og III. kafla" },
    { kind := .procedure, subs := [.stjornvaldsakvordun],
      who := "stjórnvöld", what := "leyfi skal vera skriflegt",
      quote := "Leyfi samkvæmt þessari málsgrein skal vera skriflegt." },
    { kind := .power, subs := [.stjornvaldsakvordun],
      who := "stjórnvöld", what := "skilyrði fyrir aðgangi",
      quote := "Stjórnvald getur sett aðgangi skv. 1. mgr. skilyrði." }
  ]⟩,
  ⟨l140 "G34" 123, .read [
    { kind := .prohibition, subs := [.almennt],
      who := "leyfishafi skv. 33. gr.", what := "má ekki nota upplýsingar umfram leyfi",
      refs := [l140 "G33" 118],
      quote := "Sá sem fær aðgang að gögnum skv. 33. gr. má ekki birta, afhenda eða nota upplýsingar sem hann hefur þannig fengið aðgang að á annan hátt en mælt er fyrir um í leyfi stjórnvalds." },
    { kind := .penalty, subs := [.refsiakvaedi],
      who := "leyfishafi skv. 33. gr.", what := "sektir eða fangelsi allt að þremur árum",
      quote := "varðar það sektum eða fangelsi allt að þremur árum." }
  ]⟩,
  ⟨l140 "G35" 127, .read [
    { kind := .other, subs := [.innleidingarakvaedi],
      who := "VII. kafli", what := "innleiðing tilskipunar 2003/4/EB",
      quote := "Ákvæði VII. kafla eru sett til innleiðingar á tilskipun Evrópuþingsins og ráðsins 2003/4/EB frá 28. janúar 2003 um almennan aðgang að upplýsingum um umhverfismál" }
  ]⟩,
  ⟨l140 "G36" 129, .read [
    { kind := .effect, subs := [.gildistaka],
      who := "Upplýsingalög", what := "öðlast þegar gildi",
      quote := "Lög þessi öðlast þegar gildi." },
    { kind := .effect, subs := [.lagaskil],
      who := "Upplýsingalög", what := "brottfall upplýsingalaga nr. 50/1996",
      quote := "Við gildistöku laganna falla úr gildi upplýsingalög, nr. 50/1996 , með síðari breytingum." },
    { kind := .effect, subs := [.lagaskil],
      who := "Upplýsingalög", what := "gilda um öll gögn óháð aldri",
      quote := "Ákvæði laga þessara gilda um öll gögn og upplýsingar sem undir þau falla, án tillits til þess hvenær gögnin og upplýsingarnar urðu til" }
  ]⟩,
  ⟨l140 "G37" 134, .noNorm "Breytingar á öðrum lögum („Breytingar á öðrum lögum. …“); efnið er fellt út í Lagasafni 158a og engin regla stendur eftir."⟩
]

def upplysingalogCoverage : Coverage :=
  { act := act140_2012,
    worded := List.flatten [
      [some 0, some 2, some 8, some 10, some 15, some 19, some 21, some 27, some 31, some 33,
       some 35, some 38, some 41, some 46, some 51, some 57, some 62, some 66, some 70],
      [some 75, some 80, some 84, some 88, some 93, some 97, some 100, some 102, some 104, some 107,
       some 109, some 111, some 113, some 115, some 118, some 123, some 127, some 129, some 134]],
    items := List.flatten [upplysingalog_p0, upplysingalog_p1] }

def upplysingalogLinks : List HierarchyEdge := [
  { id := "stjskr-73--140/2012-1",
    kind := .constitutionalConstraint,
    upper := sk "G73" 186, lower := l140 "G1" 0,
    upperQuote := "Hver maður á rétt á að láta í ljós hugsanir sínar, en ábyrgjast verður hann þær fyrir dómi.",
    lowerQuote := "Markmið laga þessara er að tryggja gegnsæi í stjórnsýslu og við meðferð opinberra hagsmuna m.a. í þeim tilgangi að styrkja: 1. upplýsingarétt og tjáningarfrelsi",
    rationale := "Upplýsingalögum er beinlínis ætlað að styrkja upplýsingarétt og tjáningarfrelsi sem 73. gr. stjórnarskrárinnar verndar." },
  { id := "stjskr-73--140/2012-5",
    kind := .constitutionalConstraint,
    upper := sk "G73" 186, lower := l140 "G5" 15,
    upperQuote := "Allir eru frjálsir skoðana sinna og sannfæringar.",
    lowerQuote := "Sé þess óskað er skylt að veita almenningi aðgang að fyrirliggjandi gögnum sem varða tiltekið mál, með þeim takmörkunum sem greinir í 6.–10. gr.",
    rationale := "Almennur réttur almennings til aðgangs að gögnum er lögbundin forsenda upplýstrar tjáningar og opinberrar umræðu." },
  { id := "stjskr-73--140/2012-10",
    kind := .constitutionalConstraint,
    upper := sk "G73" 186, lower := l140 "G10" 33,
    upperQuote := "Tjáningarfrelsi má aðeins setja skorður með lögum í þágu allsherjarreglu eða öryggis ríkisins",
    lowerQuote := "Heimilt er að takmarka aðgang almennings að gögnum þegar mikilvægir almannahagsmunir krefjast",
    rationale := "Lögbundnar takmarkanir á aðgangi vegna almannahagsmuna verða að rúmast innan takmörkunarákvæðis 3. mgr. 73. gr. stjórnarskrárinnar (lagaheimild, nauðsyn og samræmi við lýðræðishefðir)." },
  { id := "37/1993-26--140/2012-22",
    kind := .statutoryCrossLink,
    upper := l37 "G26" 83, lower := l140 "G22" 88,
    upperQuote := "Aðila máls er heimilt að kæra stjórnvaldsákvörðun til æðra stjórnvalds",
    lowerQuote := "Um meðferð mála hjá úrskurðarnefndinni fer að öðru leyti eftir VII. kafla stjórnsýslulaga.",
    rationale := "Um meðferð mála fyrir úrskurðarnefnd um upplýsingamál fer eftir VII. kafla stjórnsýslulaga um stjórnsýslukæru." },
  { id := "37/1993-42--140/2012-21",
    kind := .statutoryCrossLink,
    upper := l37 "G42" 137, lower := l140 "G21" 84,
    upperQuote := "Hver sá sem starfar á vegum ríkis eða sveitarfélaga er bundinn þagnarskyldu",
    lowerQuote := "Nefndarmenn eru bundnir þagnarskyldu skv. X. kafla stjórnsýslulaga.",
    rationale := "Nefndarmenn í úrskurðarnefnd um upplýsingamál eru bundnir af reglum X. kafla stjórnsýslulaga um þagnarskyldu." },
  { id := "37/1993-1--140/2012-19",
    kind := .statutoryCrossLink,
    upper := l37 "G1" 0, lower := l140 "G19" 75,
    upperQuote := "Lög þessi taka til stjórnsýslu ríkis og sveitarfélaga.",
    lowerQuote := "Um málsmeðferð að öðru leyti fer eftir stjórnsýslulögum.",
    rationale := "Stjórnsýslulög gilda um málsmeðferð við ákvarðanir um aðgang að gögnum að því leyti sem upplýsingalög mæla ekki fyrir um annað." }
]

def upplysingalogModule : CoreLawModule :=
  { name := "Upplýsingalög nr. 140/2012",
    act := act140_2012,
    coverage := upplysingalogCoverage,
    links := upplysingalogLinks }

/-! ## Útflutningur og formgerðarlegt réttmæti sannreynt í kjarnanum -/

def publicLawModules : List CoreLawModule :=
  [stjornsyslulogModule, stjornartidindiModule, umbodsmadurModule, upplysingalogModule]

/-- Allar fjórar stoðir allsherjarréttar: þekja gild og heildstæð, sérhver tengsl tengja ákvæði í gildi. -/
theorem publicLaw_all_ok : publicLawModules.all CoreLawModule.ok = true := by decide +kernel

/-- Bókhald greina: 50 + 10 + 19 + 38 = 117 greinar, hver með skýra ráðstöfun. -/
theorem publicLaw_article_counts :
    publicLawModules.map CoreLawModule.accountedCount = [50, 10, 19, 38] := by decide +kernel

/-- Túlkaðar reglur eftir einingum: 100 + 24 + 40 + 73 = 237. -/
theorem publicLaw_norm_counts :
    publicLawModules.map CoreLawModule.normCount = [100, 24, 40, 73] := by decide +kernel

/-- Stigveldistengsl eftir einingum: 7 + 3 + 4 + 6 = 20 (12 við stjórnarskrá, 8 lárétt milli laga). -/
theorem publicLaw_edge_counts :
    publicLawModules.map (fun m => m.links.length) = [7, 3, 4, 6] := by decide +kernel

end IsLaw.Norms.PublicLaw
