import IsLaw.Kernel.Basic
import IsLaw.Kernel.Epistemic
import IsLaw.Kernel.Norm
import IsLaw.Kernel.Hierarchy
import IsLaw.Generated.Laws.S01
import IsLaw.Generated.Laws.S07
import IsLaw.Generated.Laws.S08
import IsLaw.Generated.Laws.S11
import IsLaw.Generated.Laws.S12
import IsLaw.Generated.Laws.S13

/-!
# IsLaw.Norms.CoreSubstantive — Kjarnalöggjöf tengd stjórnarskrá nr. 33/1944

Formfærir túlkanir reglna í skilningi Hohfelds, `Norm` (með íslenskum `NSub`-merkjum), fyrir sex grundvallarlög
og tengir þær lóðrétt við Stjórnarskrá lýðveldisins Íslands nr. 33/1944 og lárétt við
hver önnur, við stjórnsýslulög nr. 37/1993 og við lög um Evrópska efnahagssvæðið nr. 2/1993:

* `mannvirkiModule` — Lög um mannvirki nr. 160/2010 (gerð er grein fyrir öllum greinum í skyndimyndinni).
* `hegningarlogModule` — Almenn hegningarlög nr. 19/1940, almennur hluti `1.–25. gr.`.
* `tekjuskatturModule` — Lög um tekjuskatt nr. 90/2003, kjarnagreinar um skattskyldu, álagningu, viðurlög og framsal valds.
* `almannatryggingarModule` — Lög um almannatryggingar nr. 100/2007, kjarnagreinar um réttindi, kæruleiðir og EES.
* `hlutafelagModule` — Lög um hlutafélög nr. 2/1995, kjarnagreinar um gildissvið, stofnun, stjórnarhætti og ábyrgð.
* `fjarmalafyrirtaekiModule` — Lög um fjármálafyrirtæki nr. 161/2002, kjarnagreinar um starfsleyfi, eiginfjárauka og viðurlög.

Það sem kjarninn sannar (`coreSubstantive_all_ok`): sérhver `NormItem` situr á ákvæði sem er til
í viðkomandi lögum við skráðan listavísi, sérhver `Norm` ber tilvitnun sem er ekki tóm og aðeins gildar `refs`,
gerð er grein fyrir sérhverju ákvæði með texta sem talið er í `worded`, og báðir endapunktar sérhverra
`HierarchyEdge` eru `.live` í festu skyndimyndinni. Tilvitnanir eru teknar orðrétt úr texta
greinarinnar í Lagasafni 158a;
kjarninn sannreynir ekki þá samsvörun.
Allar túlkanir og lýsingar tengsla eru merktar `Basis.extracted` og eru aldrei kjarnasannanir
á lagalegri merkingu.
-/

namespace IsLaw.Norms.CoreSubstantive
open IsLaw

/-- `IS.A.1944.0033` í festu skyndimyndinni. -/
def stjskr : Act := IsLaw.Generated.Laws.S01.act_IS_A_1944_0033

/-- `IS.A.1940.0019` í festu skyndimyndinni. -/
def hgl : Act := IsLaw.Generated.Laws.S01.act_IS_A_1940_0019

/-- `IS.A.1993.0037` í festu skyndimyndinni. -/
def stjsl : Act := IsLaw.Generated.Laws.S07.act_IS_A_1993_0037

/-- `IS.A.1993.0002` í festu skyndimyndinni. -/
def ees : Act := IsLaw.Generated.Laws.S07.act_IS_A_1993_0002

/-- `IS.A.1995.0002` í festu skyndimyndinni. -/
def hlutafelog : Act := IsLaw.Generated.Laws.S08.act_IS_A_1995_0002

/-- `IS.A.2002.0161` í festu skyndimyndinni. -/
def fjarmalafyrirtaeki : Act := IsLaw.Generated.Laws.S11.act_IS_A_2002_0161

/-- `IS.A.2003.0090` í festu skyndimyndinni. -/
def tekjuskattslog : Act := IsLaw.Generated.Laws.S11.act_IS_A_2003_0090

/-- `IS.A.2007.0100` í festu skyndimyndinni. -/
def almannatryggingar : Act := IsLaw.Generated.Laws.S12.act_IS_A_2007_0100

/-- `IS.A.2010.0160` í festu skyndimyndinni. -/
def mannvirki : Act := IsLaw.Generated.Laws.S13.act_IS_A_2010_0160

/-! ## Lög um mannvirki nr. 160/2010 (full þekja) -/

private def mannvirki_items_p0 : List NormItem := [
  ⟨⟨mannvirki, "G1", some 0⟩, .read [
      { kind := .purpose,
        subs := [.almennt],
        who := "Lög nr. 160/2010",
        what := "vernda líf, heilsu, eignir og umhverfi með faglegum undirbúningi og virku eftirliti með mannvirkjagerð",
        quote := "Að vernda líf og heilsu manna, eignir og umhverfi með því að tryggja faglegan undirbúning mannvirkjagerðar og virkt eftirlit með því að kröfum um öryggi mannvirkja og heilnæmi sé fullnægt.",
        basis := .extracted },
      { kind := .purpose,
        subs := [.almennt],
        who := "Lög nr. 160/2010",
        what := "tryggja aðgengi fyrir alla",
        quote := "Að tryggja aðgengi fyrir alla.",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G2", some 2⟩, .read [
      { kind := .other,
        subs := [.almennt],
        who := "Lög nr. 160/2010",
        what := "gilda um öll mannvirki á landi, í landhelgi og efnahagslögsögu",
        scope := "landhelgi og efnahagslögsaga",
        quote := "Lögin gilda um öll mannvirki sem reist eru á landi, ofan jarðar eða neðan, innan landhelginnar og efnahagslögsögunnar",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G3", some 5⟩, .read [
      { kind := .definition,
        subs := [.almennt],
        who := "Lög nr. 160/2010",
        what := "skilgreinir aðaluppdrátt",
        quote := "Aðaluppdráttur: Heildaruppdráttur að mannvirki, ásamt afstöðumynd þess",
        basis := .extracted },
      { kind := .definition,
        subs := [.almennt],
        who := "Lög nr. 160/2010",
        what := "skilgreinir aðgengi fyrir alla sem bann við mismunun um aðgengi og notkun mannvirkja",
        quote := "Með aðgengi fyrir alla er átt við að fólki sé ekki mismunað um aðgengi og almenna notkun mannvirkja á grundvelli fötlunar, skerðinga eða veikinda",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G4", some 6⟩, .read [
      { kind := .power,
        subs := [.stjornvaldsakvordun],
        who := "Ráðherra",
        what := "fer með yfirstjórn mannvirkjamála",
        quote := "fer með yfirstjórn mannvirkjamála samkvæmt lögum þessum.",
        basis := .extracted },
      { kind := .duty,
        subs := [.almennt],
        who := "Sveitarstjórn",
        what := "ber ábyrgð á að stjórnsýsla og eftirlit byggingarfulltrúa sé lögum samkvæmt",
        quote := "Sveitarstjórn ber ábyrgð á að stjórnsýsla og eftirlit byggingarfulltrúa sé í samræmi við ákvæði laga þessara.",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G5", some 9⟩, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Húsnæðis-, mannvirkja- og skipulagsstofnun",
        what := "tryggja samræmingu byggingareftirlits, eldvarnaeftirlits og starfsemi slökkviliða um land allt",
        quote := "að tryggja samræmingu á byggingareftirliti og eldvarnaeftirliti og starfsemi slökkviliða um land allt í samráði við viðkomandi stjórnvöld",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G6", some 11⟩, .noNorm "Brottfallin grein („…“); 6. gr. birtist aðeins sem úrfelldur texti í Lagasafni."⟩,
  ⟨⟨mannvirki, "G7", some 12⟩, .read [
      { kind := .permission,
        subs := [.reglugerdarheimild],
        who := "Sveitarstjórn",
        what := "getur með sérstakri samþykkt komið á fót byggingarnefnd",
        quote := "Sveitarstjórn er heimilt með sérstakri samþykkt að kveða á um að í sveitarfélaginu starfi byggingarnefnd",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G8", some 19⟩, .read [
      { kind := .establishment,
        subs := [.almennt],
        who := "Sveitarstjórn",
        what := "ræður byggingarfulltrúa í hverju sveitarfélagi",
        quote := "Í hverju sveitarfélagi skal starfa byggingarfulltrúi sem sveitarstjórn ræður.",
        basis := .extracted },
      { kind := .permission,
        subs := [.almennt],
        who := "Sveitarfélög",
        what := "geta haft samstarf um byggingareftirlit og sameiginlegan byggingarfulltrúa",
        quote := "Sveitarfélög geta haft samstarf um byggingareftirlit og ráðið sameiginlegan byggingarfulltrúa.",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G9", some 24⟩, .read [
      { kind := .prohibition,
        subs := [.stjornvaldsakvordun],
        who := "Hver sá sem ræðst í mannvirkjagerð",
        what := "má ekki grafa grunn, reisa, rífa, flytja eða breyta mannvirki án byggingarleyfis",
        exc := ["undanþága eða tilkynningarskylda samkvæmt reglugerð"],
        quote := "Óheimilt er að grafa grunn fyrir mannvirki, reisa það, rífa eða flytja, breyta því, burðarkerfi þess eða lagnakerfum eða breyta notkun þess, útliti eða formi nema að fengnu leyfi viðkomandi byggingarfulltrúa",
        basis := .extracted },
      { kind := .power,
        subs := [.reglugerdarheimild],
        who := "Ráðherra",
        what := "getur í reglugerð undanþegið minni háttar mannvirkjagerð byggingarleyfi",
        refs := [⟨mannvirki, "G17", some 65⟩],
        quote := "Ráðherra getur í reglugerð kveðið á um að minni háttar mannvirkjagerð eða smávægilegar breytingar á mannvirkjum",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G10", some 30⟩, .read [
      { kind := .procedure,
        subs := [.stjornvaldsakvordun],
        who := "Umsækjandi um byggingarleyfi",
        what := "sendir umsókn ásamt hönnunargögnum til leyfisveitanda",
        quote := "Umsókn um byggingarleyfi skal send hlutaðeigandi byggingarfulltrúa eða eftir atvikum",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G11", some 34⟩, .read [
      { kind := .procedure,
        subs := [.stjornvaldsakvordun],
        who := "Byggingarfulltrúi eða stofnunin",
        what := "fer yfir umsókn og gengur úr skugga um að aðaluppdrættir séu lögum samkvæmt",
        refs := [⟨mannvirki, "G9", some 24⟩],
        quote := "gengur úr skugga um að aðaluppdrættir uppfylli ákvæði laga þessara og reglugerða sem settar hafa verið á grundvelli þeirra",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G12", some 36⟩, .read [
      { kind := .power,
        subs := [.stjornvaldsakvordun],
        who := "Útgefandi byggingarleyfis",
        what := "getur krafist prófunar, vottunar eða skoðunar á kostnað umsækjanda",
        cond := ["rökstuddur grunur um að kröfur séu ekki uppfylltar eða hlutur ekki notaður áður við sambærilegar aðstæður"],
        quote := "Útgefanda byggingarleyfis er heimilt að krefjast prófunar, vottunar eða skoðunar á mannvirki, hlutum þess eða tæknibúnaði á kostnað umsækjanda",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G13", some 40⟩, .read [
      { kind := .procedure,
        subs := [.stjornvaldsakvordun],
        who := "Leyfisveitandi",
        what := "gefur aðeins út byggingarleyfi að uppfylltum lögbundnum skilyrðum, m.a. samræmi við skipulag",
        quote := "Skilyrði fyrir útgáfu byggingarleyfis eru eftirfarandi: 1. Mannvirkið og notkun þess samræmast skipulagsáætlunum á svæðinu",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G14", some 49⟩, .read [
      { kind := .effect,
        subs := [.almennt],
        who := "Byggingarleyfi",
        what := "fellur úr gildi ef framkvæmdir hefjast ekki innan 12 mánaða",
        quote := "Byggingarleyfi fellur úr gildi hafi byggingarframkvæmdir ekki hafist innan 12 mánaða frá útgáfu þess.",
        basis := .extracted },
      { kind := .power,
        subs := [.stjornvaldsakvordun],
        who := "Leyfisveitandi",
        what := "getur tekið ófullgert mannvirki og lóð eignarnámi eftir tveggja ára stöðvun",
        scope := "72. gr. stjskr. (eignarnám)",
        quote := "Hafi byggingarframkvæmdir stöðvast í tvö ár hið skemmsta getur leyfisveitandi tekið ófullgert mannvirki, byggingarefni og lóð eignarnámi samkvæmt lögum um framkvæmd eignarnáms.",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G15", some 55⟩, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Eigandi mannvirkis",
        what := "ber ábyrgð á að hönnun, bygging og rekstur séu lögum samkvæmt",
        quote := "Eigandi ber ábyrgð á því að við hönnun, byggingu og rekstur mannvirkis sé farið að kröfum laga þessara og reglugerða sem settar eru á grundvelli þeirra.",
        basis := .extracted },
      { kind := .duty,
        subs := [.almennt],
        who := "Eigandi mannvirkis",
        what := "skal hafa virkt innra eftirlit",
        quote := "Eigandi skal hafa virkt innra eftirlit",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G16", some 60⟩, .read [
      { kind := .power,
        subs := [.stjornvaldsakvordun],
        who := "Útgefandi byggingarleyfis",
        what := "hefur eftirlit með hönnun og framkvæmd og annast úttektir",
        quote := "Útgefandi byggingarleyfis hefur eftirlit með því að hönnun mannvirkis sé í samræmi við ákvæði laga þessara og reglugerða sem settar eru samkvæmt þeim",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G17", some 65⟩, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Eftirlitsaðilar",
        what := "haga eftirliti eftir skoðunarhandbókum",
        quote := "Eftirliti með mannvirkjum skal hagað í samræmi við ákvæði skoðunarhandbóka",
        basis := .extracted },
      { kind := .power,
        subs := [.reglugerdarheimild],
        who := "Ráðherra",
        what := "setur reglugerð um flokkun mannvirkja og framkvæmd eftirlits",
        quote := "Ráðherra setur í reglugerð nánari ákvæði um flokkun mannvirkja og framkvæmd eftirlits út frá slíkri flokkun.",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G18", some 71⟩, .read [
      { kind := .power,
        subs := [.stjornvaldsakvordun],
        who := "Húsnæðis-, mannvirkja- og skipulagsstofnun",
        what := "getur að eigin frumkvæði kannað hvort afgreiðsla byggingarfulltrúa brjóti í bága við lög",
        refs := [⟨mannvirki, "G59", some 214⟩],
        quote := "getur tekið til athugunar að eigin frumkvæði eða samkvæmt ábendingu hvort afgreiðsla byggingarfulltrúa hafi farið í bága við lög.",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G19", some 75⟩, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Leyfisveitendur",
        what := "skulu hafa virkt gæðastjórnunarkerfi",
        quote := "Leyfisveitendur skulu hafa virkt gæðastjórnunarkerfi samkvæmt nánari fyrirmælum í reglugerð.",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G20", some 78⟩, .read [
      { kind := .permission,
        subs := [.stjornvaldsakvordun],
        who := "Sveitarstjórn og stofnunin",
        what := "geta falið faggiltri skoðunarstofu yfirferð og úttektir; skoðunarstofa þarf starfsleyfi",
        quote := "Slík skoðunarstofa skal hafa starfsleyfi",
        basis := .extracted },
      { kind := .other,
        subs := [.almennt],
        who := "Leyfisveitandi",
        what := "fer ávallt sjálfur með réttar- og þvingunarúrræði",
        quote := "Beiting réttar- og þvingunarúrræða samkvæmt lögum þessum skal þó ávallt vera í höndum leyfisveitanda.",
        basis := .extracted }
    ]⟩
]

private def mannvirki_items_p1 : List NormItem := [
  ⟨⟨mannvirki, "G21", some 83⟩, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Skoðunarmenn",
        what := "skulu uppfylla lögbundin hæfisskilyrði",
        quote := "eða skoðunarstofa skulu uppfylla eftirfarandi skilyrði",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G22", some 86⟩, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Hönnuðir",
        what := "skulu hanna mannvirki á faglega fullnægjandi hátt",
        quote := "Mannvirki skulu hönnuð á faglega fullnægjandi hátt í samræmi við viðurkenndar venjur, staðla og ákvæði laga og reglugerða um mannvirki og mannvirkjagerð.",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G23", some 89⟩, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Löggiltir hönnuðir",
        what := "gera aðal- og séruppdrætti",
        refs := [⟨mannvirki, "G25", some 99⟩, ⟨mannvirki, "G26", some 102⟩],
        quote := "Hönnuðir sem hafa fengið löggildingu, sbr. 25. og 26. gr., skulu gera aðal- og séruppdrætti.",
        basis := .extracted },
      { kind := .duty,
        subs := [.almennt],
        who := "Hönnuðir",
        what := "bera ábyrgð gagnvart eiganda á faglegri hönnun",
        quote := "Hönnuðir bera ábyrgð á því gagnvart eiganda mannvirkis að hönnun þeirra sé faglega unnin",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G24", some 96⟩, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Hönnuðir og hönnunarstjórar",
        what := "skulu hafa gæðastjórnunarkerfi",
        quote := "Hönnuðir og hönnunarstjórar skulu hafa gæðastjórnunarkerfi í samræmi við nánari fyrirmæli í reglugerð.",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G25", some 99⟩, .read [
      { kind := .right,
        subs := [.stjornvaldsakvordun],
        who := "Löggiltir hönnuðir",
        what := "eiga einir rétt til að leggja fram uppdrætti vegna byggingarleyfis",
        quote := "Rétt til að leggja fram uppdrætti vegna byggingarleyfis hafa þeir sem til þess hafa hlotið löggildingu",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G26", some 102⟩, .read [
      { kind := .other,
        subs := [.stjornvaldsakvordun],
        who := "Umsækjandi um löggildingu",
        what := "þarf að uppfylla skilyrði um starfsheiti, próf og starfsreynslu",
        refs := [⟨mannvirki, "G25", some 99⟩],
        quote := "Skilyrði fyrir löggildingu skv. 25. gr. eru eftirfarandi",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G27", some 105⟩, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Eigandi leyfisskylds mannvirkis",
        what := "skal hafa einn byggingarstjóra á hverjum tíma",
        quote := "Við stjórn byggingarframkvæmda hvers leyfisskylds mannvirkis skal á hverjum tíma vera einn byggingarstjóri.",
        basis := .extracted },
      { kind := .prohibition,
        subs := [.stjornvaldsakvordun],
        who := "Leyfisveitandi",
        what := "má ekki veita byggingarleyfi nema hæfur byggingarstjóri sé ráðinn",
        refs := [⟨mannvirki, "G28", some 111⟩],
        quote := "Óheimilt er að veita byggingarleyfi fyrir framkvæmd nema ráðinn hafi verið byggingarstjóri sem uppfyllir hæfniskröfur 28. gr.",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G28", some 111⟩, .read [
      { kind := .duty,
        subs := [.stjornvaldsakvordun],
        who := "Byggingarstjóri",
        what := "skal hafa starfsleyfi",
        quote := "Byggingarstjóri skal hafa starfsleyfi",
        basis := .extracted },
      { kind := .other,
        subs := [.stjornvaldsakvordun],
        who := "Starfsleyfi byggingarstjóra",
        what := "er tímabundið, mest til tíu ára",
        quote := "Starfsleyfi byggingarstjóra skal gefið út til tiltekins tíma, mest til tíu ára í senn.",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G29", some 118⟩, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Byggingarstjóri",
        what := "ræður iðnmeistara með samþykki eiganda",
        quote := "Byggingarstjóri ræður iðnmeistara í upphafi verks með samþykki eiganda eða samþykkir ráðningu þeirra.",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G30", some 127⟩, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Fráfarandi byggingarstjóri",
        what := "tilkynnir útgefanda byggingarleyfis",
        quote := "Hætti byggingarstjóri umsjón með framkvæmdum áður en lokaúttekt fer fram skal hann tilkynna það á sannanlegan hátt til útgefanda byggingarleyfis.",
        basis := .extracted },
      { kind := .duty,
        subs := [.almennt],
        who := "Eigandi",
        what := "stöðvar framkvæmdir þar til nýr byggingarstjóri hefur tekið við",
        quote := "Eiganda er skylt að sjá til þess að framkvæmdir séu stöðvaðar þar til nýr byggingarstjóri hefur undirritað ábyrgðaryfirlýsingu",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G31", some 130⟩, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Byggingarstjóri",
        what := "skilgreinir hvert verk innan gæðastjórnunarkerfis síns",
        refs := [⟨mannvirki, "G28", some 111⟩],
        quote := "Byggingarstjóri skal í upphafi hvers byggingarleyfisskylds verks skilgreina það innan síns gæðastjórnunarkerfis",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G32", some 132⟩, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Byggingarstjóri",
        what := "heldur skrá yfir iðnmeistara og ábyrgðaryfirlýsingar þeirra",
        quote := "Byggingarstjóri skal í gæðastjórnunarkerfi sínu halda skrá yfir alla iðnmeistara sem koma að verkum sem hann stýrir",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G33", some 140⟩, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Byggingarstjóri",
        what := "sér um að nýr iðnmeistari taki við án tafar",
        quote := "Hætti iðnmeistari umsjón með verkþætti áður en verki er lokið skal byggingarstjóri sjá um að nýr iðnmeistari taki við störfum án tafar",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G34", some 143⟩, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Byggjandi",
        what := "byggir mannvirki í samræmi við lög og reglugerðir",
        quote := "Mannvirki skulu byggð þannig að þau uppfylli ákvæði laga þessara og reglugerða sem settar hafa verið samkvæmt þeim.",
        basis := .extracted },
      { kind := .procedure,
        subs := [.almennt],
        who := "Byggingarstjóri og eftirlitsaðili",
        what := "framkvæma áfangaúttektir",
        quote := "Gerðar skulu áfangaúttektir á einstökum verkþáttum mannvirkjagerðar",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G35", some 150⟩, .read [
      { kind := .prohibition,
        subs := [.stjornvaldsakvordun],
        who := "Eigandi og notendur",
        what := "mega ekki taka mannvirki í notkun án öryggisúttektar",
        quote := "Óheimilt er að flytja inn í mannvirki eða taka það í notkun nema það uppfylli öryggis- og hollustukröfur laga þessara og reglugerða sem settar eru samkvæmt þeim",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G36", some 153⟩, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Eigandi (byggingarstjóri)",
        what := "lætur gera lokaúttekt innan þriggja ára",
        quote := "Innan þriggja ára frá því að mannvirki var tekið í notkun og öryggisúttekt fór fram skal gera lokaúttekt á mannvirkinu.",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G37", some 159⟩, .read [
      { kind := .power,
        subs := [.stjornvaldsakvordun],
        who := "Eftirlitsaðilar",
        what := "hafa frjálsan aðgang að lóðum og mannvirkjum til eftirlits",
        quote := "skal heimill frjáls aðgangur að lóðum og mannvirkjum til eftirlits með byggingarframkvæmdum.",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G50", some 163⟩, .read [
      { kind := .duty,
        subs := [.skattlagning, .gjaldtokuheimild],
        who := "Vátryggingafélög",
        what := "innheimta árlega byggingaröryggisgjald með iðgjöldum",
        quote := "Vátryggingafélög og aðrir sem annast vátryggingar skulu árlega innheimta með iðgjöldum sínum sérstakt byggingaröryggisgjald.",
        basis := .extracted },
      { kind := .other,
        subs := [.skattlagning],
        who := "Byggingaröryggisgjald",
        what := "nemur 0,045 prómillum af vátryggingarfjárhæð brunatrygginga",
        quote := "Byggingaröryggisgjaldið skal nema 0,045 prómillum af vátryggingarfjárhæð brunatrygginga fasteigna og lausafjár",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G51", some 167⟩, .read [
      { kind := .power,
        subs := [.gjaldtokuheimild, .reglugerdarheimild],
        who := "Sveitarstjórnir",
        what := "setja gjaldskrá fyrir þjónustu byggingarfulltrúa",
        quote := "Sveitarstjórnum er heimilt að setja gjaldskrá fyrir veitta þjónustu og verkefni byggingarfulltrúa",
        basis := .extracted },
      { kind := .other,
        subs := [.gjaldtokuheimild],
        who := "Gjaldskrá byggingarfulltrúa",
        what := "gjald má ekki vera hærra en kostnaður",
        quote := "Gjaldið má ekki vera hærra en sá kostnaður.",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G52", some 169⟩, .read [
      { kind := .power,
        subs := [.gjaldtokuheimild],
        who := "Húsnæðis-, mannvirkja- og skipulagsstofnun",
        what := "innheimtir gjöld samkvæmt gjaldskrá stjórnar",
        quote := "er heimilt að innheimta gjöld fyrir veitta þjónustu og verkefni sem stofnuninni er falið að annast",
        basis := .extracted },
      { kind := .other,
        subs := [.gjaldtokuheimild],
        who := "Gjaldskrá stofnunarinnar",
        what := "gjald má aldrei vera hærra en kostnaður",
        quote := "Gjaldið skal aldrei vera hærra en nemur þeim kostnaði sem hlýst af því að veita þjónustuna.",
        basis := .extracted }
    ]⟩
]

private def mannvirki_items_p2 : List NormItem := [
  ⟨⟨mannvirki, "G53", some 171⟩, .read [
      { kind := .prohibition,
        subs := [.gjaldtokuheimild],
        who := "Leyfisveitandi",
        what := "gefur ekki út byggingarleyfi fyrr en gjöld eru greidd eða samið um þau",
        quote := "Eigi má gefa út byggingarleyfi fyrr en gjöld þessi hafa verið greidd samkvæmt settum reglum eða samið hefur verið um greiðslu þeirra.",
        basis := .extracted },
      { kind := .effect,
        subs := [.gjaldtokuheimild],
        who := "Gjöld skv. 51. og 52. gr.",
        what := "njóta lögveðs og má innheimta með fjárnámi",
        refs := [⟨mannvirki, "G51", some 167⟩, ⟨mannvirki, "G52", some 169⟩],
        quote := "Gjöldum skv. 51. og 52. gr. fylgir lögveð í viðkomandi fasteign eða lóð og má innheimta gjaldfallin gjöld með fjárnámi.",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G54", some 175⟩, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Húsnæðis-, mannvirkja- og skipulagsstofnun",
        what := "rannsakar tjón á mannvirkjum og orsakir þess",
        quote := "rannsaka tjónið og orsakir þess, tilhögun byggingareftirlits og það hvernig að hönnun mannvirkis og byggingarframkvæmdum var staðið.",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G54A", some 180⟩, .read [
      { kind := .establishment,
        subs := [.almennt],
        who := "Ríkið",
        what := "á Samkeppnissjóð um byggingar- og mannvirkjarannsóknir og ber ábyrgð á skuldbindingum hans",
        quote := "Samkeppnissjóður um byggingar- og mannvirkjarannsóknir er í eigu ríkisins og ber ríkið ábyrgð á skuldbindingum hans.",
        basis := .extracted },
      { kind := .power,
        subs := [.reglugerdarheimild],
        who := "Ráðherra",
        what := "setur nánari reglur um sjóðinn í reglugerð",
        quote := "Ráðherra er heimilt að setja nánari reglur um starfsemi sjóðsins í reglugerð, svo sem um úthlutunarreglur og fagráð.",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G55", some 184⟩, .read [
      { kind := .power,
        subs := [.stjornvaldsakvordun],
        who := "Byggingarfulltrúi",
        what := "getur stöðvað óleyfisframkvæmdir eða notkun og lokað mannvirki",
        refs := [⟨mannvirki, "G9", some 24⟩, ⟨mannvirki, "G35", some 150⟩],
        quote := "getur byggingarfulltrúi stöðvað slíkar framkvæmdir eða notkun tafarlaust og fyrirskipað lokun mannvirkisins.",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G56", some 190⟩, .read [
      { kind := .power,
        subs := [.stjornvaldsakvordun],
        who := "Byggingarfulltrúi eða stofnunin",
        what := "leggur fyrir eiganda að bæta úr ágöllum",
        quote := "skal gera eiganda eða umráðamanni þess aðvart og leggja fyrir hann að bæta úr því sem áfátt er.",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G57", some 195⟩, .read [
      { kind := .power,
        subs := [.stjornvaldsakvordun],
        who := "Húsnæðis-, mannvirkja- og skipulagsstofnun",
        what := "getur veitt áminningu og svipt hönnuð eða iðnmeistara löggildingu",
        quote := "Séu brot alvarleg eða ítrekuð getur [Húsnæðis-, mannvirkja- og skipulagsstofnun] svipt hönnuð eða iðnmeistara löggildingu.",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G57A", some 199⟩, .read [
      { kind := .power,
        subs := [.stjornvaldssekt],
        who := "Byggingarfulltrúi",
        what := "leggur stjórnvaldssektir á þann sem byggir án leyfis eða vanrækir úttektir",
        refs := [⟨mannvirki, "G9", some 24⟩, ⟨mannvirki, "G35", some 150⟩, ⟨mannvirki, "G36", some 153⟩],
        quote := "Byggingarfulltrúi getur lagt stjórnvaldssektir á einstakling eða lögaðila sem: 1. hefur framkvæmdir sem eru byggingarleyfisskyldar án þess að hafa fengið byggingarleyfi skv. 9. gr.",
        basis := .extracted },
      { kind := .power,
        subs := [.reglugerdarheimild, .stjornvaldssekt],
        who := "Ráðherra",
        what := "ákveður fjárhæð stjórnvaldssekta í reglugerð innan lögbundins ramma",
        quote := "Ráðherra er heimilt í reglugerð að ákveða fjárhæð stjórnvaldssekta fyrir brot á 1. mgr. innan þess ramma sem ákveðinn er í 4. mgr.",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G57B", some 207⟩, .read [
      { kind := .right,
        subs := [.stjornvaldssekt],
        who := "Einstaklingur sem rökstuddur grunur beinist að",
        what := "á rétt til að fella ekki á sig sök",
        quote := "rétt til að neita að svara spurningum eða afhenda gögn eða muni nema hægt sé að útiloka að það geti haft þýðingu fyrir ákvörðun um brot hans.",
        basis := .extracted },
      { kind := .duty,
        subs := [.almennt],
        who := "Eftirlitsaðilar",
        what := "leiðbeina hinum grunaða um réttinn",
        quote := "Eftirlitsaðilar skulu leiðbeina hinum grunaða um þennan rétt.",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G57C", some 209⟩, .read [
      { kind := .effect,
        subs := [.stjornvaldssekt],
        who := "Eftirlitsaðilar",
        what := "heimild til viðurlaga fyrnist á fimm árum",
        quote := "Heimild eftirlitsaðila til að leggja á stjórnvaldssektir eða beita öðrum viðurlögum samkvæmt lögum þessum fellur niður þegar fimm ár eru liðin frá því að háttsemi lauk.",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G58", some 212⟩, .read [
      { kind := .penalty,
        subs := [.refsiakvaedi],
        who := "Hver sá sem brýtur gegn lögunum eða reglugerðum",
        what := "sætir sektum eða fangelsi allt að tveimur árum",
        scope := "69. gr. stjskr.; 1. gr. alm. hgl.",
        refs := [⟨hgl, "G1", some 0⟩],
        quote := "Brot gegn lögum þessum og reglugerðum settum samkvæmt þeim varða sektum eða fangelsi allt að tveimur árum nema þyngri refsing liggi við samkvæmt öðrum lögum.",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G59", some 214⟩, .read [
      { kind := .procedure,
        subs := [.kaeruheimild],
        who := "Aðili máls",
        what := "getur kært stjórnvaldsákvarðanir til úrskurðarnefndar umhverfis- og auðlindamála",
        refs := [⟨mannvirki, "G17", some 65⟩],
        quote := "Stjórnvaldsákvarðanir sem teknar eru á grundvelli laga þessara sæta kæru til úrskurðarnefndar umhverfis- og auðlindamála",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G60", some 216⟩, .read [
      { kind := .power,
        subs := [.reglugerdarheimild],
        who := "Ráðherra",
        what := "setur reglugerðir um framkvæmd laganna fyrir allt landið",
        quote := "reglugerðir sem ná til alls landsins þar sem nánar er kveðið á um framkvæmd laga þessara.",
        basis := .extracted },
      { kind := .procedure,
        subs := [.reglugerdarheimild],
        who := "Ráðherra",
        what := "hefur samráð við Samband íslenskra sveitarfélaga við setningu reglugerða",
        quote := "Við setningu reglugerða á grundvelli laga þessara skal haft samráð við Samband íslenskra sveitarfélaga um atriði sem varða skyldur sveitarfélaga.",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G61", some 218⟩, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Húsnæðis-, mannvirkja- og skipulagsstofnun",
        what := "starfrækir rafrænt gagnasafn um mannvirki",
        quote := "skal starfrækja rafrænt gagnasafn fyrir upplýsingar um mannvirki og mannvirkjagerð um land allt í samræmi við ákvæði laga þessara.",
        basis := .extracted },
      { kind := .right,
        subs := [.almennt],
        who := "Byggingarfulltrúar og slökkvilið",
        what := "hafa endurgjaldslausan aðgang að gagnasafninu",
        quote := "Byggingarfulltrúar og slökkvilið skulu hafa endurgjaldslausan aðgang",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G62", some 220⟩, .read [
      { kind := .power,
        subs := [.stjornvaldsakvordun],
        who := "Ráðherra varnar- og öryggissvæða",
        what := "fer með yfirstjórn skipulags- og mannvirkjamála á varnarsvæðum",
        quote := "fer með yfirstjórn skipulags- og mannvirkjamála á varnar- og öryggissvæðum",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G63", some 224⟩, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Eftirlitsaðilar",
        what := "eru bundnir þagnarskyldu skv. X. kafla stjórnsýslulaga",
        refs := [⟨stjsl, "G1", some 0⟩],
        quote := "Eftirlitsaðilar og aðrir sem starfa samkvæmt ákvæðum laga þessara og reglugerða settra samkvæmt þeim eru bundnir þagnarskyldu skv. X. kafla stjórnsýslulaga.",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G64", some 227⟩, .read [
      { kind := .effect,
        subs := [.gildistaka],
        who := "Lög nr. 160/2010",
        what := "öðlast gildi 1. janúar 2011",
        when_ := "2011-01-01",
        quote := "Lög þessi öðlast gildi 1. janúar 2011.",
        basis := .extracted },
      { kind := .effect,
        subs := [.lagaskil],
        who := "Eldri stjórnvaldsfyrirmæli",
        what := "halda gildi sínu nema þau fari í bága við lögin",
        quote := "Reglugerðir og önnur stjórnvaldsfyrirmæli sem sett eru samkvæmt eldri lögum skulu halda gildi sínu að svo miklu leyti sem þau fara ekki í bága við lög þessi.",
        basis := .extracted }
    ]⟩,
  ⟨⟨mannvirki, "G65", some 230⟩, .noNorm "Breytingar á öðrum lögum; efnið er fellt út í Lagasafni („…“) og engin virk regla er í skyndimyndinni."⟩
]

/-- `Lög um mannvirki nr. 160/2010 (full þekja)`: gerð er grein fyrir 57 ákvæðum á greinastigi. -/
def mannvirkiCoverage : Coverage :=
  { act := mannvirki,
    items := List.flatten [mannvirki_items_p0, mannvirki_items_p1, mannvirki_items_p2],
    worded := List.flatten [[some 0, some 2, some 5, some 6, some 9, some 11, some 12, some 19, some 24, some 30, some 34, some 36, some 40, some 49, some 55, some 60, some 65, some 71, some 75, some 78, some 83, some 86, some 89, some 96, some 99, some 102, some 105, some 111, some 118, some 127], [some 130, some 132, some 140, some 143, some 150, some 153, some 159, some 163, some 167, some 169, some 171, some 175, some 180, some 184, some 190, some 195, some 199, some 207, some 209, some 212, some 214, some 216, some 218, some 220, some 224, some 227, some 230]] }

def mannvirkiLinks : List HierarchyEdge := [
  { id := "stjskr72_mannvirki14_eignarnam",
    kind := .constitutionalConstraint,
    upper := ⟨stjskr, "G72", some 183⟩,
    lower := ⟨mannvirki, "G14", some 49⟩,
    upperQuote := "Engan má skylda til að láta af hendi eign sína nema almenningsþörf krefji. Þarf til þess lagafyrirmæli og komi fullt verð fyrir.",
    lowerQuote := "Hafi byggingarframkvæmdir stöðvast í tvö ár hið skemmsta getur leyfisveitandi tekið ófullgert mannvirki, byggingarefni og lóð eignarnámi samkvæmt lögum um framkvæmd eignarnáms.",
    rationale := "Eignarnám ófullgerðs mannvirkis og lóðar byggist á beinni lagaheimild og almennum lögum um framkvæmd eignarnáms, eins og 72. gr. stjórnarskrárinnar áskilur (lagafyrirmæli, almenningsþörf, fullt verð).",
    basis := .extracted },
  { id := "stjskr72_mannvirki9_eignarrettur",
    kind := .constitutionalConstraint,
    upper := ⟨stjskr, "G72", some 183⟩,
    lower := ⟨mannvirki, "G9", some 24⟩,
    upperQuote := "Eignarrétturinn er friðhelgur.",
    lowerQuote := "Óheimilt er að grafa grunn fyrir mannvirki, reisa það, rífa eða flytja, breyta því, burðarkerfi þess eða lagnakerfum eða breyta notkun þess, útliti eða formi nema að fengnu leyfi viðkomandi byggingarfulltrúa",
    rationale := "Krafan um byggingarleyfi er lögbundin takmörkun á nýtingu lands og mannvirkja í eigu manna; samkvæmt 72. gr. stjórnarskrárinnar verða slíkar almennar takmarkanir að byggjast á lögum.",
    basis := .extracted },
  { id := "stjskr75_mannvirki25_loggilding",
    kind := .constitutionalConstraint,
    upper := ⟨stjskr, "G75", some 194⟩,
    lower := ⟨mannvirki, "G25", some 99⟩,
    upperQuote := "Öllum er frjálst að stunda þá atvinnu sem þeir kjósa. Þessu frelsi má þó setja skorður með lögum, enda krefjist almannahagsmunir þess.",
    lowerQuote := "Rétt til að leggja fram uppdrætti vegna byggingarleyfis hafa þeir sem til þess hafa hlotið löggildingu",
    rationale := "Löggilding hönnuða takmarkar atvinnufrelsi og hvílir því á lögum sem réttlætt eru með almannahagsmunum af öryggi (75. gr. stjórnarskrárinnar).",
    basis := .extracted },
  { id := "stjskr75_mannvirki28_starfsleyfi",
    kind := .constitutionalConstraint,
    upper := ⟨stjskr, "G75", some 194⟩,
    lower := ⟨mannvirki, "G28", some 111⟩,
    upperQuote := "Þessu frelsi má þó setja skorður með lögum, enda krefjist almannahagsmunir þess.",
    lowerQuote := "Byggingarstjóri skal hafa starfsleyfi",
    rationale := "Starfsleyfi byggingarstjóra eru lögbundin takmörkun á atvinnufrelsi í skilningi 75. gr. stjórnarskrárinnar.",
    basis := .extracted },
  { id := "stjskr78_mannvirki8_byggingarfulltrui",
    kind := .constitutionalConstraint,
    upper := ⟨stjskr, "G78", some 204⟩,
    lower := ⟨mannvirki, "G8", some 19⟩,
    upperQuote := "Sveitarfélög skulu sjálf ráða málefnum sínum eftir því sem lög ákveða.",
    lowerQuote := "Í hverju sveitarfélagi skal starfa byggingarfulltrúi sem sveitarstjórn ræður.",
    rationale := "Byggingareftirlit sveitarfélaga er lögbundið verkefni þeirra sem rækt er innan þeirrar sjálfstjórnar sem 78. gr. stjórnarskrárinnar tryggir.",
    basis := .extracted },
  { id := "stjskr78_mannvirki51_gjaldskra",
    kind := .constitutionalConstraint,
    upper := ⟨stjskr, "G78", some 204⟩,
    lower := ⟨mannvirki, "G51", some 167⟩,
    upperQuote := "Tekjustofnar sveitarfélaga skulu ákveðnir með lögum",
    lowerQuote := "Sveitarstjórnum er heimilt að setja gjaldskrá fyrir veitta þjónustu og verkefni byggingarfulltrúa",
    rationale := "Gjöld sveitarfélaga fyrir byggingareftirlit eru reist á lagaheimild og takmarkast við kostnað (þjónustugjald, ekki skattur), í samræmi við 78. gr. stjórnarskrárinnar.",
    basis := .extracted },
  { id := "stjskr77_mannvirki50_byggingaroryggisgjald",
    kind := .constitutionalConstraint,
    upper := ⟨stjskr, "G77", some 201⟩,
    lower := ⟨mannvirki, "G50", some 163⟩,
    upperQuote := "Skattamálum skal skipað með lögum.",
    lowerQuote := "Byggingaröryggisgjaldið skal nema 0,045 prómillum af vátryggingarfjárhæð brunatrygginga fasteigna og lausafjár",
    rationale := "Hlutfall og stofn byggingaröryggisgjalds eru ákveðin í lögunum sjálfum og tekjurnar renna í ríkissjóð, sem fullnægir lögmætisreglu 77. gr. stjórnarskrárinnar um skatta.",
    basis := .extracted },
  { id := "stjskr69_mannvirki58_refsing",
    kind := .constitutionalConstraint,
    upper := ⟨stjskr, "G69", some 173⟩,
    lower := ⟨mannvirki, "G58", some 212⟩,
    upperQuote := "Engum verður gert að sæta refsingu nema hann hafi gerst sekur um háttsemi sem var refsiverð samkvæmt lögum á þeim tíma þegar hún átti sér stað",
    lowerQuote := "Brot gegn lögum þessum og reglugerðum settum samkvæmt þeim varða sektum eða fangelsi allt að tveimur árum",
    rationale := "Refsiákvæði laga nr. 160/2010 (þ.m.t. um brot gegn reglugerðum) lúta kröfu 69. gr. stjórnarskrárinnar um refsiheimild í lögum (nulla poena sine lege).",
    basis := .extracted },
  { id := "stjsl37_1_mannvirki59_kaera",
    kind := .statutoryCrossLink,
    upper := ⟨stjsl, "G1", some 0⟩,
    lower := ⟨mannvirki, "G59", some 214⟩,
    upperQuote := "Lögin gilda þegar stjórnvöld, þar á meðal stjórnsýslunefndir, taka ákvarðanir um rétt eða skyldu manna.",
    lowerQuote := "Stjórnvaldsákvarðanir sem teknar eru á grundvelli laga þessara sæta kæru til úrskurðarnefndar umhverfis- og auðlindamála",
    rationale := "Leyfi, stöðvunarfyrirmæli og sektir samkvæmt lögum nr. 160/2010 eru stjórnvaldsákvarðanir sem stjórnsýslulög nr. 37/1993 gilda um; samkvæmt 59. gr. sæta þær kæru til sérhæfðrar úrskurðarnefndar.",
    basis := .extracted },
  { id := "stjsl37_1_mannvirki63_thagnarskylda",
    kind := .statutoryCrossLink,
    upper := ⟨stjsl, "G1", some 0⟩,
    lower := ⟨mannvirki, "G63", some 224⟩,
    upperQuote := "Þá gilda ákvæði X. kafla um tjáningarfrelsi, þagnarskyldu o.fl. um alla stjórnsýslu sem fram fer á vegum ríkis og sveitarfélaga.",
    lowerQuote := "eru bundnir þagnarskyldu skv. X. kafla stjórnsýslulaga.",
    rationale := "Með 63. gr. laga nr. 160/2010 er þagnarskylda samkvæmt X. kafla laga nr. 37/1993 látin taka til allra sem annast byggingareftirlit.",
    basis := .extracted },
  { id := "hgl19_1_mannvirki58_refsiheimild",
    kind := .statutoryCrossLink,
    upper := ⟨hgl, "G1", some 0⟩,
    lower := ⟨mannvirki, "G58", some 212⟩,
    upperQuote := "Eigi skal refsa manni, nema hann hafi gerst sekur um háttsemi, sem refsing er lögð við í lögum",
    lowerQuote := "Brot gegn lögum þessum og reglugerðum settum samkvæmt þeim varða sektum eða fangelsi allt að tveimur árum nema þyngri refsing liggi við samkvæmt öðrum lögum.",
    rationale := "Refsiákvæði sérlaga í lögum nr. 160/2010 veitir þá refsiheimild sem 1. gr. almennra hegningarlaga áskilur; um saknæmi, tilraun og hlutdeild fer eftir almennum hluta þeirra laga (18.–23. gr.).",
    basis := .extracted }
]

def mannvirkiModule : CoreLawModule :=
  { name := "Lög um mannvirki nr. 160/2010 (full þekja)",
    act := mannvirki,
    coverage := mannvirkiCoverage,
    links := mannvirkiLinks }

/-! ## Almenn hegningarlög nr. 19/1940 — almennur hluti 1.–25. gr. -/

private def hegningarlog_items_p0 : List NormItem := [
  ⟨⟨hgl, "G1", some 0⟩, .read [
      { kind := .prohibition,
        subs := [.refsiakvaedi],
        who := "Dómstólar og ákæruvald",
        what := "refsa ekki nema háttsemi sé refsiverð að lögum eða megi öldungis jafna til hennar",
        scope := "69. gr. stjskr.",
        quote := "Eigi skal refsa manni, nema hann hafi gerst sekur um háttsemi, sem refsing er lögð við í lögum, eða má öldungis jafna til hegðunar, sem þar er afbrot talin.",
        basis := .extracted },
      { kind := .prohibition,
        subs := [.refsiakvaedi],
        who := "Dómstólar",
        what := "beita ekki viðurlögum VII. kafla nema heimild sé í lögum",
        quote := "Viðurlögum samkvæmt VII. kafla laga þessara verður ekki beitt, nema um þau sé mælt í heimildum þeim, sem greinir í 1. mgr.",
        basis := .extracted }
    ]⟩,
  ⟨⟨hgl, "G2", some 3⟩, .read [
      { kind := .effect,
        subs := [.lagaskil, .refsiakvaedi],
        who := "Dómstólar",
        what := "dæma eftir nýrri lögum ef refsilöggjöf hefur breyst (lex mitior)",
        quote := "Hafi refsilöggjöf breyst frá því að verknaður var framinn til þess er dómur gengur, skal dæma eftir nýrri lögunum, bæði um refsinæmi verknaðar og refsingu.",
        basis := .extracted },
      { kind := .prohibition,
        subs := [.refsiakvaedi],
        who := "Dómstólar",
        what := "dæma aldrei afturvirka eða þyngri refsingu en lög heimiluðu á verknaðarstund",
        quote := "Aldrei má þó dæma refsingu, nema heimild hafi verið til þess í lögum, þegar verk var framið, og ekki þyngri refsingu en orðið hefði eftir þeim lögum.",
        basis := .extracted }
    ]⟩,
  ⟨⟨hgl, "G2A", some 6⟩, .read [
      { kind := .prohibition,
        subs := [.refsiakvaedi, .lagaskil],
        who := "Dómstólar",
        what := "beita ekki viðurlögum VII. kafla án heimildar á brotsstund",
        refs := [⟨hgl, "G1", some 0⟩, ⟨hgl, "G2", some 3⟩],
        quote := "Viðurlögum þeim við brotum, sem um getur í VII. kafla laga þessara, verður ekki beitt, nema um þau hafi verið mælt í heimildum þeim, er greinir í 1. gr., á þeim tíma, er brot var framið",
        basis := .extracted }
    ]⟩,
  ⟨⟨hgl, "G3", some 8⟩, .read [
      { kind := .effect,
        subs := [.lagaskil],
        who := "Refsiákvörðun samkvæmt eldri lögum",
        what := "hefur ítrekunaráhrif eins og hún hefði verið gerð eftir nýrri lögum",
        quote := "skal refsiákvörðun samkvæmt eldri lögum hafa ítrekunaráhrif eftir orðan sinni, eins og hún hefði verið gerð eftir nýrri lögunum.",
        basis := .extracted }
    ]⟩,
  ⟨⟨hgl, "G4", some 10⟩, .read [
      { kind := .other,
        subs := [.refsiakvaedi],
        who := "Íslensk refsilög",
        what := "gilda um brot framin innan íslenska ríkisins",
        quote := "Refsað skal eftir íslenskum hegningarlögum: 1. Fyrir brot, framin innan íslenska ríkisins.",
        basis := .extracted },
      { kind := .other,
        subs := [.refsiakvaedi],
        who := "Íslensk refsilög",
        what := "gilda um brot á íslenskum skipum og loftförum",
        quote := "2. Fyrir brot, framin á íslenskum skipum eða í íslenskum loftförum, hvar sem þau hafa þá verið stödd.",
        basis := .extracted }
    ]⟩,
  ⟨⟨hgl, "G5", some 12⟩, .read [
      { kind := .other,
        subs := [.refsiakvaedi],
        who := "Íslenskir ríkisborgarar og búsettir menn",
        what := "sæta íslenskri refsilögsögu fyrir tiltekin brot erlendis",
        cond := ["tvöfalt refsinæmi eða staður utan refsivalds annarra ríkja"],
        quote := "Fyrir verknað, sem íslenskir ríkisborgarar eða menn, búsettir á Íslandi, hafa framið erlendis, skal refsað eftir íslenskum hegningarlögum",
        basis := .extracted }
    ]⟩,
  ⟨⟨hgl, "G6", some 16⟩, .read [
      { kind := .other,
        subs := [.refsiakvaedi],
        who := "Hver sem er",
        what := "sætir íslenskri refsilögsögu fyrir tiltekin brot framin erlendis óháð þjóðerni",
        quote := "Ennfremur skal refsað eftir íslenskum hegningarlögum fyrir brot, sem þannig er háttað, er hér á eftir segir, enda þótt það sé framið utan íslenska ríkisins og án tillits til þess, hver er að því valdur",
        basis := .extracted }
    ]⟩,
  ⟨⟨hgl, "G7", some 18⟩, .read [
      { kind := .definition,
        subs := [.refsiakvaedi],
        who := "Brotastaður",
        what := "telst einnig þar sem afleiðingar verða eða eiga að koma fram",
        quote := "Nú er refsing að einhverju leyti bundin að lögum við afleiðingar verknaðar, og skal þá líta svo á, að verkið sé einnig unnið þar, sem þessar afleiðingar gerast eða er ætlað að koma fram.",
        basis := .extracted }
    ]⟩,
  ⟨⟨hgl, "G8", some 20⟩, .read [
      { kind := .effect,
        subs := [.refsiakvaedi],
        who := "Íslenskir dómstólar",
        what := "dæma refsingu eftir íslenskum lögum",
        quote := "Þegar refsimál er höfðað fyrir íslenskum dómstóli, skal niðurstaða dóms um refsingu og aðrar afleiðingar verknaðar fara eftir íslenskum lögum.",
        basis := .extracted },
      { kind := .prohibition,
        subs := [.refsiakvaedi],
        who := "Íslenskir dómstólar",
        what := "fara ekki fram úr refsihámarki heimaríkis eða brotaríkis í málum skv. 5. gr.",
        refs := [⟨hgl, "G5", some 12⟩],
        quote := "Refsing fyrir brot, sem mál er höfðað út af hér á landi samkvæmt 5. gr., má ekki fara fram úr hámarki þeirrar refsingar",
        basis := .extracted }
    ]⟩,
  ⟨⟨hgl, "G8A", some 24⟩, .read [
      { kind := .prohibition,
        subs := [.refsiakvaedi],
        who := "Ákæruvald og dómstólar",
        what := "höfða ekki mál né dæma fyrir brot sem dæmt hefur verið erlendis (ne bis in idem)",
        quote := "skal þá ekki höfða mál á hendur honum, dæma hann né fullnægja viðurlögum hér á landi fyrir sama brot og hann var dæmdur fyrir í því ríki ef: 1. hann var sýknaður",
        basis := .extracted }
    ]⟩,
  ⟨⟨hgl, "G8B", some 27⟩, .read [
      { kind := .effect,
        subs := [.refsiakvaedi],
        who := "Dómstólar",
        what := "draga erlend fullnustuð viðurlög frá eða fella viðurlög niður",
        quote := "skal ákveða viðurlögin hér að sama skapi vægari eða láta þau eftir atvikum falla niður að því leyti sem viðurlögunum hefur þegar verið fullnægt í því ríki.",
        basis := .extracted }
    ]⟩,
  ⟨⟨hgl, "G9", some 29⟩, .noNorm "Brottfallin grein („…“); 9. gr. birtist aðeins sem úrfelldur texti í Lagasafni."⟩,
  ⟨⟨hgl, "G10", some 30⟩, .read [
      { kind := .prohibition,
        subs := [.refsiakvaedi],
        who := "Dómstólar",
        what := "dæma framseldan mann ekki fyrir önnur brot eða þyngri refsingu en framsalsríki áskildi",
        quote := "Hafi íslenska ríkið fengið mann framseldan til refsingar frá öðru ríki, má ekki dæma hann fyrir aðra glæpi, drýgða fyrir framsalið, en þá, sem framselt er fyrir",
        basis := .extracted }
    ]⟩,
  ⟨⟨hgl, "G11", some 32⟩, .read [
      { kind := .other,
        subs := [.refsiakvaedi],
        who := "Refsilögsaga skv. 4.–6. gr.",
        what := "takmarkast af reglum þjóðaréttar",
        refs := [⟨hgl, "G4", some 10⟩, ⟨hgl, "G5", some 12⟩, ⟨hgl, "G6", some 16⟩],
        quote := "Ákvæðum 4.–6. … gr. laga þessara skal beita með þeim takmörkunum, sem leiðir af reglum þjóðaréttarins.",
        basis := .extracted }
    ]⟩,
  ⟨⟨hgl, "G12", some 34⟩, .read [
      { kind := .exemption,
        subs := [.refsiakvaedi],
        who := "Sá sem verst ólögmætri árás",
        what := "er refsilaus vegna neyðarvarnar",
        quote := "Það verk er refsilaust, sem menn vinna af neyðarvörn, að því leyti sem það hefur verið nauðsynlegt til þess að verjast eða afstýra ólögmætri árás, sem byrjuð er eða vofir yfir",
        basis := .extracted }
    ]⟩,
  ⟨⟨hgl, "G13", some 37⟩, .read [
      { kind := .exemption,
        subs := [.refsiakvaedi],
        who := "Sá sem verndar lögmæta hagsmuni fyrir yfirvofandi hættu",
        what := "er refsilaus vegna neyðarréttar",
        quote := "Það verk er refsilaust, sem nauðsyn bar til að unnið væri í þeim tilgangi að vernda lögmæta hagsmuni fyrir yfirvofandi hættu",
        basis := .extracted }
    ]⟩,
  ⟨⟨hgl, "G14", some 39⟩, .read [
      { kind := .exemption,
        subs := [.refsiakvaedi],
        who := "Börn yngri en 15 ára",
        what := "verður ekki refsað",
        quote := "Eigi skal manni refsað fyrir verknað, er hann hefur framið áður en hann varð 15 ára gamall.",
        basis := .extracted }
    ]⟩,
  ⟨⟨hgl, "G15", some 41⟩, .read [
      { kind := .exemption,
        subs := [.refsiakvaedi],
        who := "Sakhæfislausir menn",
        what := "verður ekki refsað",
        quote := "Þeim mönnum skal eigi refsað, sem sökum geðveiki, andlegs vanþroska eða hrörnunar, rænuskerðingar eða annars samsvarandi ástands voru alls ófærir á þeim tíma, er þeir unnu verkið, til að stjórna gerðum sínum.",
        basis := .extracted }
    ]⟩,
  ⟨⟨hgl, "G16", some 43⟩, .read [
      { kind := .penalty,
        subs := [.refsiakvaedi],
        who := "Maður með skert sakhæfi",
        what := "sætir refsingu ef ætla má að hún beri árangur",
        refs := [⟨hgl, "G15", some 41⟩],
        quote := "og skal honum þá refsað fyrir brotið, ef ætla má eftir atvikum og eftir að læknisumsagnar hefur verið leitað, að refsing geti borið árangur.",
        basis := .extracted }
    ]⟩,
  ⟨⟨hgl, "G17", some 46⟩, .read [
      { kind := .penalty,
        subs := [.refsiakvaedi],
        who := "Sá sem brýtur af sér ölvaður",
        what := "sætir refsingu þrátt fyrir ölæði",
        quote := "Refsingu skal beita, þótt brot hafi verið framið í ölæði eða undir áhrifum annarra nautnalyfja.",
        basis := .extracted }
    ]⟩
]

private def hegningarlog_items_p1 : List NormItem := [
  ⟨⟨hgl, "G18", some 48⟩, .read [
      { kind := .other,
        subs := [.refsiakvaedi],
        who := "Refsiábyrgð",
        what := "er bundin ásetningi eða gáleysi",
        quote := "Verknaður, sem refsing er lögð við í lögum þessum, er ekki saknæmur, nema hann sé unninn af ásetningi eða gáleysi.",
        basis := .extracted },
      { kind := .other,
        subs := [.refsiakvaedi],
        who := "Gáleysisbrot",
        what := "eru aðeins refsiverð samkvæmt sérstakri heimild",
        quote := "Fyrir gáleysisbrot skal því aðeins refsa, að sérstök heimild sé til þess í lögunum.",
        basis := .extracted }
    ]⟩,
  ⟨⟨hgl, "G19", some 50⟩, .read [
      { kind := .other,
        subs := [.refsiakvaedi],
        who := "Afleiðingabrot",
        what := "krefjast a.m.k. gáleysis um afleiðingar",
        quote := "telst því skilyrði ekki fullnægt, nema gáleysi sakbornings megi að minnsta kosti um afleiðingarnar kenna",
        basis := .extracted }
    ]⟩,
  ⟨⟨hgl, "G19A", some 52⟩, .read [
      { kind := .penalty,
        subs := [.refsiakvaedi],
        who := "Lögaðilar",
        what := "sæta fésekt þegar lög mæla svo fyrir",
        quote := "Lögaðila verður gerð fésekt þegar lög mæla svo fyrir.",
        basis := .extracted }
    ]⟩,
  ⟨⟨hgl, "G19B", some 54⟩, .read [
      { kind := .definition,
        subs := [.refsiakvaedi],
        who := "Lögaðili",
        what := "tekur til sérhvers ópersónulegs aðila sem getur átt réttindi og borið skyldur",
        quote := "Ákvæði í lögum um refsiábyrgð lögaðila gilda, nema annað sé þar tekið fram, um sérhvern ópersónulegan aðila sem getur átt réttindi og borið skyldur að íslenskum rétti",
        basis := .extracted }
    ]⟩,
  ⟨⟨hgl, "G19C", some 56⟩, .read [
      { kind := .other,
        subs := [.refsiakvaedi],
        who := "Refsiábyrgð lögaðila",
        what := "krefst saknæms og ólögmæts verknaðar fyrirsvarsmanns, starfsmanns eða annars á hans vegum",
        quote := "Refsiábyrgð lögaðila er bundin því skilyrði, nema annað sé tekið fram í lögum, að fyrirsvarsmaður lögaðilans, starfsmaður hans eða annar á hans vegum hafi með saknæmum hætti unnið refsinæman og ólögmætan verknað í starfsemi lögaðilans.",
        basis := .extracted }
    ]⟩,
  ⟨⟨hgl, "G19D", some 58⟩, .read [
      { kind := .permission,
        subs := [.refsiakvaedi],
        who := "Dómstólar",
        what := "geta látið lögaðila sæta refsiábyrgð fyrir brot á almennum hegningarlögum",
        refs := [⟨hgl, "G19C", some 56⟩],
        quote := "Ef skilyrðum ákvæða þessa kafla er fullnægt er heimilt að láta lögaðila sæta refsiábyrgð fyrir brot á lögum þessum",
        basis := .extracted }
    ]⟩,
  ⟨⟨hgl, "G20", some 60⟩, .read [
      { kind := .definition,
        subs := [.refsiakvaedi],
        who := "Tilraun",
        what := "telst ótvírætt sýndur ásetningur í verki þegar brot er ekki fullkomnað",
        quote := "hefur, þegar brotið er ekki fullkomnað, gerst sekur um tilraun til þess.",
        basis := .extracted },
      { kind := .permission,
        subs := [.refsiakvaedi],
        who := "Dómstólar",
        what := "mega dæma lægri refsingu fyrir tilraun",
        quote := "Fyrir tilraun til brots má dæma lægri refsingu en mælt er um fullframin brot.",
        basis := .extracted }
    ]⟩,
  ⟨⟨hgl, "G21", some 64⟩, .read [
      { kind := .exemption,
        subs := [.refsiakvaedi],
        who := "Sá sem fellur frá tilraun af sjálfsdáðum",
        what := "er refsilaus fyrir tilraunina",
        refs := [⟨hgl, "G20", some 60⟩],
        quote := "Hegning fyrir tilraun fellur niður, ef sá, sem sekur hefur gerst um hana, lætur af sjálfsdáðum af þeim ásetningi sínum að drýgja brotið, áður en það er fullkomnað",
        basis := .extracted }
    ]⟩,
  ⟨⟨hgl, "G22", some 66⟩, .read [
      { kind := .penalty,
        subs := [.refsiakvaedi],
        who := "Hlutdeildarmaður",
        what := "sætir sömu refsingu og lögð er við brotinu",
        quote := "Hver sá maður, sem með liðsinni í orði eða verki, fortölum, hvatningum eða á annan hátt á þátt í því, að brot samkvæmt lögum þessum er framið, skal sæta þeirri refsingu, sem við brotinu er lögð.",
        basis := .extracted }
    ]⟩,
  ⟨⟨hgl, "G23", some 71⟩, .read [
      { kind := .exemption,
        subs := [.refsiakvaedi],
        who := "Hlutdeildarmaður sem afstýrir broti",
        what := "er refsilaus",
        refs := [⟨hgl, "G21", some 64⟩, ⟨hgl, "G22", some 66⟩],
        quote := "Hlutdeildarmanni skal ekki refsað, ef hann, á þann hátt, sem í 21. gr. getur, afstýrir brotinu",
        basis := .extracted }
    ]⟩,
  ⟨⟨hgl, "G24", some 73⟩, .noNorm "Brottfallin grein („…“); 24. gr. birtist aðeins sem úrfelldur texti í Lagasafni."⟩,
  ⟨⟨hgl, "G25", some 74⟩, .read [
      { kind := .right,
        subs := [.refsiakvaedi],
        who := "Brotaþoli",
        what := "getur einn höfðað einkarefsimál þegar ákæruvaldið höfðar ekki mál",
        quote := "Beri ekki að höfða mál af hálfu … ákæruvaldsins út af broti … getur sá einn höfðað mál … sem misgert var við.",
        basis := .extracted }
    ]⟩
]

/-- `Almenn hegningarlög nr. 19/1940 — almennur hluti 1.–25. gr.`: gerð er grein fyrir 32 ákvæðum á greinastigi. -/
def hegningarlogCoverage : Coverage :=
  { act := hgl,
    items := List.flatten [hegningarlog_items_p0, hegningarlog_items_p1],
    worded := List.flatten [[some 0, some 3, some 6, some 8, some 10, some 12, some 16, some 18, some 20, some 24, some 27, some 29, some 30, some 32, some 34, some 37, some 39, some 41, some 43, some 46, some 48, some 50, some 52, some 54, some 56, some 58, some 60, some 64, some 66, some 71], [some 73, some 74]] }

def hegningarlogLinks : List HierarchyEdge := [
  { id := "stjskr69_hgl1_nulla_poena",
    kind := .constitutionalConstraint,
    upper := ⟨stjskr, "G69", some 173⟩,
    lower := ⟨hgl, "G1", some 0⟩,
    upperQuote := "Engum verður gert að sæta refsingu nema hann hafi gerst sekur um háttsemi sem var refsiverð samkvæmt lögum á þeim tíma þegar hún átti sér stað eða má fullkomlega jafna til slíkrar háttsemi.",
    lowerQuote := "Eigi skal refsa manni, nema hann hafi gerst sekur um háttsemi, sem refsing er lögð við í lögum, eða má öldungis jafna til hegðunar, sem þar er afbrot talin.",
    rationale := "Nulla poena sine lege: 1. gr. almennra hegningarlaga lögfestir lögmætisreglu refsiréttar sem einnig er stjórnarskrárbundin í 69. gr. stjórnarskrárinnar (hvort tveggja heimilar aðeins stranga lögjöfnun, sbr. orðin „öldungis“ og „fullkomlega“).",
    basis := .extracted },
  { id := "stjskr69_hgl2_lex_mitior",
    kind := .constitutionalConstraint,
    upper := ⟨stjskr, "G69", some 173⟩,
    lower := ⟨hgl, "G2", some 3⟩,
    upperQuote := "Viðurlög mega ekki verða þyngri en heimiluð voru í lögum þá er háttsemin átti sér stað.",
    lowerQuote := "Aldrei má þó dæma refsingu, nema heimild hafi verið til þess í lögum, þegar verk var framið, og ekki þyngri refsingu en orðið hefði eftir þeim lögum.",
    rationale := "Bann 69. gr. stjórnarskrárinnar við afturvirkum eða þyngri refsingum setur reglu 2. gr. almennra hegningarlaga um mildari lög (lex mitior) mörk.",
    basis := .extracted }
]

def hegningarlogModule : CoreLawModule :=
  { name := "Almenn hegningarlög nr. 19/1940 — almennur hluti 1.–25. gr.",
    act := hgl,
    coverage := hegningarlogCoverage,
    links := hegningarlogLinks }

/-! ## Lög um tekjuskatt nr. 90/2003 — kjarnaákvæði -/

private def tekjuskattur_items_p0 : List NormItem := [
  ⟨⟨tekjuskattslog, "G1", some 0⟩, .read [
      { kind := .duty,
        subs := [.skattlagning],
        who := "Menn heimilisfastir á Íslandi",
        what := "bera ótakmarkaða skattskyldu af öllum tekjum hvar sem þeirra er aflað",
        scope := "40. og 77. gr. stjskr.",
        quote := "Skylda til að greiða tekjuskatt af öllum tekjum sínum, hvar sem þeirra er aflað, … hvílir á þessum mönnum: 1. Þeim sem heimilisfastir eru hér á landi.",
        basis := .extracted }
    ]⟩,
  ⟨⟨tekjuskattslog, "G2", some 3⟩, .read [
      { kind := .duty,
        subs := [.skattlagning],
        who := "Lögaðilar heimilisfastir á Íslandi",
        what := "bera ótakmarkaða skattskyldu",
        quote := "Skylda til að greiða tekjuskatt af öllum tekjum sínum, hvar sem þeirra er aflað, … hvílir á eftirtöldum lögaðilum sem heimilisfastir eru hér á landi",
        basis := .extracted }
    ]⟩,
  ⟨⟨tekjuskattslog, "G3", some 7⟩, .read [
      { kind := .duty,
        subs := [.skattlagning],
        who := "Aðilar sem ekki falla undir 1. eða 2. gr.",
        what := "bera takmarkaða skattskyldu",
        refs := [⟨tekjuskattslog, "G1", some 0⟩, ⟨tekjuskattslog, "G2", some 3⟩, ⟨tekjuskattslog, "G4", some 18⟩],
        quote := "Takmarkaða skattskyldu bera þessir aðilar, enda falli þeir ekki undir ákvæði 1. eða 2. gr. eða séu undanþegnir skattskyldu skv. 4. gr.",
        basis := .extracted }
    ]⟩,
  ⟨⟨tekjuskattslog, "G4", some 18⟩, .read [
      { kind := .exemption,
        subs := [.skattlagning],
        who := "Tilgreindir aðilar",
        what := "greiða ekki tekjuskatt",
        quote := "Þessir aðilar greiða ekki tekjuskatt:",
        basis := .extracted },
      { kind := .exemption,
        subs := [.skattlagning],
        who := "Ríkissjóður og ríkisstofnanir",
        what := "eru undanþegin tekjuskatti",
        quote := "Ríkissjóður, ríkisstofnanir og ríkisfyrirtæki sem hann rekur og ber ótakmarkaða ábyrgð á",
        basis := .extracted }
    ]⟩,
  ⟨⟨tekjuskattslog, "G7", some 24⟩, .read [
      { kind := .definition,
        subs := [.skattlagning],
        who := "Skattskyldar tekjur",
        what := "teljast hvers konar gæði, arður, laun og hagnaður sem metin verða til peningaverðs",
        quote := "Skattskyldar tekjur teljast með þeim undantekningum og takmörkunum, er síðar greinir, hvers konar gæði, arður, laun og hagnaður sem skattaðila hlotnast og metin verða til peningaverðs",
        basis := .extracted }
    ]⟩,
  ⟨⟨tekjuskattslog, "G31", some 123⟩, .read [
      { kind := .permission,
        subs := [.skattlagning],
        who := "Lögaðilar og menn í atvinnurekstri",
        what := "mega draga rekstrarkostnað frá tekjum",
        quote := "Frá tekjum lögaðila og þeim tekjum manna sem stafa af atvinnurekstri eða sjálfstæðri starfsemi eða eru tengdar slíkum rekstri má draga: 1. Rekstrarkostnað",
        basis := .extracted }
    ]⟩,
  ⟨⟨tekjuskattslog, "G49", some 165⟩, .read [
      { kind := .definition,
        subs := [.skattlagning],
        who := "Frádráttarbær vaxtagjöld",
        what := "teljast vextir af skuldum, afföll og gengistöp",
        refs := [⟨tekjuskattslog, "G31", some 123⟩],
        quote := "Til gjalda sem vextir, afföll og gengistöp af skuldum, sbr. 1. tölul. 31. gr., teljast: 1. Vextir af skuldum, föstum og lausum, þar með taldir dráttarvextir.",
        basis := .extracted },
      { kind := .definition,
        subs := [.skattlagning],
        who := "Vextir af eiginfjárgerningum fjármálafyrirtækja",
        what := "teljast frádráttarbærir ef þeir uppfylla kröfur til eiginfjárgrunns",
        scope := "Vísar til 84. gr. b laga nr. 161/2002, sem er ekki til í skyndimyndinni (sannað í kjarnanum í `IsLaw.Generated.Norms.Pilot`); næstu ákvæði í gildi eru 84. gr. og 84. gr. a.",
        refs := [⟨tekjuskattslog, "G31", some 123⟩],
        quote := "Til frádráttarbærra vaxta skv. 1. mgr. 1. tölul. 31. gr. teljast vextir af fjármálagerningum sem fara skal með sem fjárskuld í reikningsskilum og jafnframt uppfylla kröfur til myndunar eiginfjárgrunns fjármálafyrirtækis, skv. 84. gr. b laga um fjármálafyrirtæki, nr. 161/2002 .",
        basis := .extracted }
    ]⟩,
  ⟨⟨tekjuskattslog, "G61", some 254⟩, .read [
      { kind := .definition,
        subs := [.skattlagning],
        who := "Tekjuskattsstofn",
        what := "er sú fjárhæð sem skattur er reiknaður af",
        quote := "Tekjuskattsstofn er sú fjárhæð sem skattur er reiknaður af",
        basis := .extracted }
    ]⟩,
  ⟨⟨tekjuskattslog, "G66", some 272⟩, .read [
      { kind := .duty,
        subs := [.skattlagning],
        who := "Menn heimilisfastir allt tekjuárið",
        what := "greiða þrepaskiptan tekjuskatt af tekjuskattsstofni",
        refs := [⟨tekjuskattslog, "G1", some 0⟩, ⟨tekjuskattslog, "G61", some 254⟩],
        quote := "Tekjuskattur þeirra manna, sem skattskyldir eru skv. 1. gr. laga þessara og hafa verið heimilisfastir hér á landi allt tekjuárið, skal reiknast af tekjuskattsstofni þeirra skv. 1. og 3. tölul. 61. gr. sem hér segir",
        basis := .extracted }
    ]⟩,
  ⟨⟨tekjuskattslog, "G71", some 316⟩, .read [
      { kind := .duty,
        subs := [.skattlagning],
        who := "Hlutafélög og einkahlutafélög",
        what := "greiða 20% tekjuskatt af tekjuskattsstofni",
        refs := [⟨tekjuskattslog, "G2", some 3⟩, ⟨tekjuskattslog, "G61", some 254⟩],
        quote := "Tekjuskattur lögaðila skv. 1. og 2. tölul. 1. mgr. 2. gr. skal vera [20%] af tekjuskattsstofni, sbr. 2. tölul. 61. gr.",
        basis := .extracted }
    ]⟩,
  ⟨⟨tekjuskattslog, "G90", some 355⟩, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Skattskyldir aðilar",
        what := "skila skattframtali að viðlögðum drengskap",
        quote := "skýrslu í því formi sem ríkisskattstjóri ákveður þar sem greindar eru að viðlögðum drengskap tekjur á síðastliðnu ári og eignir í árslok",
        basis := .extracted }
    ]⟩,
  ⟨⟨tekjuskattslog, "G95", some 399⟩, .read [
      { kind := .procedure,
        subs := [.stjornvaldsakvordun, .skattlagning],
        who := "Ríkisskattstjóri",
        what := "leggur á tekjuskatt samkvæmt framtali",
        quote := "Þegar framtalsfrestur er liðinn skal [ríkisskattstjóri] leggja tekjuskatt … á skattaðila samkvæmt framtali hans.",
        basis := .extracted }
    ]⟩,
  ⟨⟨tekjuskattslog, "G96", some 402⟩, .read [
      { kind := .power,
        subs := [.stjornvaldsakvordun],
        who := "Ríkisskattstjóri",
        what := "skorar á framteljanda að bæta úr ófullnægjandi framtali og getur endurákvarðað skatt",
        quote := "skal hann skriflega skora á framteljanda að bæta úr því innan ákveðins tíma og láta í té skriflegar skýringar",
        basis := .extracted }
    ]⟩,
  ⟨⟨tekjuskattslog, "G99", some 416⟩, .read [
      { kind := .procedure,
        subs := [.kaeruheimild],
        who := "Skattaðili",
        what := "getur kært álagningu til ríkisskattstjóra innan kærufrests",
        quote := "Kærufrestur er þrír mánuðir í tilviki einstaklinga og einn mánuður í tilviki lögaðila frá dagsetningu auglýsingar ríkisskattstjóra um að álagningu skv. 1. mgr. 98. gr. sé lokið.",
        basis := .extracted }
    ]⟩,
  ⟨⟨tekjuskattslog, "G103", some 428⟩, .read [
      { kind := .power,
        subs := [.stjornvaldsakvordun],
        who := "Skattrannsóknarstjóri",
        what := "getur hafið rannsókn að eigin frumkvæði eða eftir kæru",
        quote := "getur að eigin frumkvæði eða eftir kæru hafið rannsókn á hverju því atriði er varðar skatta lagða á samkvæmt lögum þessum",
        basis := .extracted }
    ]⟩,
  ⟨⟨tekjuskattslog, "G108", some 445⟩, .read [
      { kind := .power,
        subs := [.stjornvaldssekt],
        who := "Ríkisskattstjóri",
        what := "getur bætt allt að 15% álagi við áætlaða skattstofna",
        quote := "Telji framtalsskyldur aðili ekki fram til skatts innan tilskilins frests má [ríkisskattstjóri] bæta allt að 15% álagi við þá skattstofna sem hann áætlar.",
        basis := .extracted }
    ]⟩,
  ⟨⟨tekjuskattslog, "G109", some 455⟩, .read [
      { kind := .penalty,
        subs := [.stjornvaldssekt, .refsiakvaedi],
        who := "Skattskyldur maður sem af ásetningi eða stórkostlegu hirðuleysi skýrir rangt frá",
        what := "greiðir fésekt allt að tífaldri skattfjárhæð",
        scope := "69. gr. stjskr.; 1. og 18. gr. alm. hgl.",
        quote := "skal hann greiða fésekt allt að tífaldri skattfjárhæð af þeim skattstofni sem undan var dreginn og aldrei lægri fésekt en nemur tvöfaldri skattfjárhæðinni.",
        basis := .extracted }
    ]⟩,
  ⟨⟨tekjuskattslog, "G110", some 464⟩, .read [
      { kind := .power,
        subs := [.stjornvaldssekt],
        who := "Skattrannsóknarstjóri",
        what := "leggur á sektir skv. 109. gr. nema máli sé vísað til lögreglu",
        refs := [⟨tekjuskattslog, "G109", some 455⟩],
        quote := "Skattrannsóknarstjóri leggur á sektir skv. 109. gr. nema máli sé vísað til meðferðar hjá lögreglu",
        basis := .extracted },
      { kind := .procedure,
        subs := [.kaeruheimild],
        who := "Aðili máls",
        what := "getur skotið sektarákvörðun til yfirskattanefndar",
        quote := "Skjóta má ákvörðun skattrannsóknarstjóra um sektir til yfirskattanefndar.",
        basis := .extracted }
    ]⟩,
  ⟨⟨tekjuskattslog, "G119", some 507⟩, .read [
      { kind := .power,
        subs := [.logfesting],
        who := "Ríkisstjórnin",
        what := "gerir tvísköttunarsamninga við önnur ríki",
        quote := "Ríkisstjórninni er heimilt að gera samninga við stjórnir annarra ríkja um gagnkvæmar ívilnanir á sköttum erlendra og íslenskra skattaðila",
        basis := .extracted }
    ]⟩,
  ⟨⟨tekjuskattslog, "G121", some 515⟩, .read [
      { kind := .power,
        subs := [.reglugerdarheimild],
        who := "Ráðherra",
        what := "setur reglugerð um framkvæmd laganna",
        quote := "setur með reglugerð nánari ákvæði um framkvæmd þessara laga",
        basis := .extracted },
      { kind := .power,
        subs := [.reglugerdarheimild],
        who := "Ríkissaksóknari",
        what := "setur fyrirmæli um hvaða málum skuli vísað til lögreglu",
        quote := "Ríkissaksóknari setur nánari fyrirmæli um hvaða málum skuli vísað til rannsóknar lögreglu.",
        basis := .extracted }
    ]⟩
]

/-- `Lög um tekjuskatt nr. 90/2003 — kjarnaákvæði`: gerð er grein fyrir 20 ákvæðum á greinastigi. -/
def tekjuskatturCoverage : Coverage :=
  { act := tekjuskattslog,
    items := List.flatten [tekjuskattur_items_p0],
    worded := List.flatten [[some 0, some 3, some 7, some 18, some 24, some 123, some 165, some 254, some 272, some 316, some 355, some 399, some 402, some 416, some 428, some 445, some 455, some 464, some 507, some 515]] }

def tekjuskatturLinks : List HierarchyEdge := [
  { id := "stjskr40_tsk1_skattlagning",
    kind := .constitutionalConstraint,
    upper := ⟨stjskr, "G40", some 100⟩,
    lower := ⟨tekjuskattslog, "G1", some 0⟩,
    upperQuote := "Engan skatt má á leggja né breyta né af taka nema með lögum.",
    lowerQuote := "Skylda til að greiða tekjuskatt af öllum tekjum sínum, hvar sem þeirra er aflað, … hvílir á þessum mönnum",
    rationale := "Tekjuskattsskylda er lögð á beint með lögum, eins og lögmætisregla 40. gr. stjórnarskrárinnar um skatta áskilur.",
    basis := .extracted },
  { id := "stjskr77_tsk1_skattlagning",
    kind := .constitutionalConstraint,
    upper := ⟨stjskr, "G77", some 201⟩,
    lower := ⟨tekjuskattslog, "G1", some 0⟩,
    upperQuote := "Ekki má fela stjórnvöldum ákvörðun um hvort leggja skuli á skatt, breyta honum eða afnema hann.",
    lowerQuote := "Skylda til að greiða tekjuskatt af öllum tekjum sínum, hvar sem þeirra er aflað, … hvílir á þessum mönnum: 1. Þeim sem heimilisfastir eru hér á landi.",
    rationale := "Skattaðilar og skattstofn eru ákveðnir í lögunum sjálfum en ekki faldir stjórnvöldum (77. gr. stjórnarskrárinnar).",
    basis := .extracted },
  { id := "stjskr77_tsk66_afturvirkni",
    kind := .constitutionalConstraint,
    upper := ⟨stjskr, "G77", some 201⟩,
    lower := ⟨tekjuskattslog, "G66", some 272⟩,
    upperQuote := "Enginn skattur verður lagður á nema heimild hafi verið fyrir honum í lögum þegar þau atvik urðu sem ráða skattskyldu.",
    lowerQuote := "skal reiknast af tekjuskattsstofni þeirra skv. 1. og 3. tölul. 61. gr. sem hér segir",
    rationale := "Skatthlutföll samkvæmt 66. gr. mega aðeins taka til tekjuára þar sem lagastoð var fyrir hendi þegar þau atvik urðu sem skattskylda er bundin við (bann við afturvirkum sköttum, 77. gr. stjórnarskrárinnar).",
    basis := .extracted },
  { id := "stjskr69_tsk109_refsing",
    kind := .constitutionalConstraint,
    upper := ⟨stjskr, "G69", some 173⟩,
    lower := ⟨tekjuskattslog, "G109", some 455⟩,
    upperQuote := "Engum verður gert að sæta refsingu nema hann hafi gerst sekur um háttsemi sem var refsiverð samkvæmt lögum á þeim tíma þegar hún átti sér stað",
    lowerQuote := "skal hann greiða fésekt allt að tífaldri skattfjárhæð af þeim skattstofni sem undan var dreginn",
    rationale := "Skattsektir samkvæmt 109. gr. eru refsingar sem lúta 69. gr. stjórnarskrárinnar (lagastoð, bann við afturvirkni).",
    basis := .extracted },
  { id := "hgl19_1_tsk109_refsiheimild",
    kind := .statutoryCrossLink,
    upper := ⟨hgl, "G1", some 0⟩,
    lower := ⟨tekjuskattslog, "G109", some 455⟩,
    upperQuote := "Eigi skal refsa manni, nema hann hafi gerst sekur um háttsemi, sem refsing er lögð við í lögum",
    lowerQuote := "Skýri skattskyldur maður af ásetningi eða stórkostlegu hirðuleysi rangt eða villandi frá einhverju því sem máli skiptir um tekjuskatt sinn",
    rationale := "109. gr. laga nr. 90/2003 er sú refsiheimild í sérlögum sem 1. gr. almennra hegningarlaga gerir ráð fyrir; skýrt ákvæði hennar um stórkostlegt gáleysi er sú sérstaka heimild sem 18. gr. almennra hegningarlaga áskilur til refsingar fyrir gáleysisbrot.",
    basis := .extracted },
  { id := "tsk49_fjm84A_dangling_84b_neighbor",
    kind := .statutoryCrossLink,
    upper := ⟨tekjuskattslog, "G49", some 165⟩,
    lower := ⟨fjarmalafyrirtaeki, "G84A", some 575⟩,
    upperQuote := "skv. 84. gr. b laga um fjármálafyrirtæki, nr. 161/2002",
    lowerQuote := "Verndunarauki skal nema 2,5% af áhættugrunni skv. 3. mgr. 92. gr. reglugerðar (ESB) nr. 575/2013",
    rationale := "Skráir ákvæði í gildi sem næst standa tilvísun í tómt: 49. gr. laga nr. 90/2003 vísar til 84. gr. b laga nr. 161/2002, sem er ekki til í skyndimyndinni (sannað í kjarnanum í einingunni `IsLaw.Generated.Norms.Pilot`). Næstu ákvæði í gildi eru 84. gr. og 84. gr. a (verndunarauki); kröfur um eiginfjárgrunn er nú að finna í reglugerð (ESB) nr. 575/2013, sem lögfest er með 1. gr. c.",
    basis := .extracted }
]

def tekjuskatturModule : CoreLawModule :=
  { name := "Lög um tekjuskatt nr. 90/2003 — kjarnaákvæði",
    act := tekjuskattslog,
    coverage := tekjuskatturCoverage,
    links := tekjuskatturLinks }

/-! ## Lög um almannatryggingar nr. 100/2007 — kjarnaákvæði -/

private def almannatryggingar_items_p0 : List NormItem := [
  ⟨⟨almannatryggingar, "G1", some 0⟩, .read [
      { kind := .purpose,
        subs := [.almennt],
        who := "Lög nr. 100/2007",
        what := "tryggja þeim sem þess þurfa bætur vegna elli, örorku og framfærslu barna",
        scope := "76. gr. stjskr.",
        quote := "Markmið laga þessara er að tryggja þeim sem lögin taka til og þess þurfa bætur og aðrar greiðslur vegna elli, örorku og framfærslu barna",
        basis := .extracted }
    ]⟩,
  ⟨⟨almannatryggingar, "G3", some 5⟩, .read [
      { kind := .other,
        subs := [.almennt],
        who := "Lög nr. 100/2007",
        what := "gilda um lífeyristryggingar almannatrygginga o.fl.",
        quote := "Lög þessi gilda um lífeyristryggingar almannatrygginga",
        basis := .extracted }
    ]⟩,
  ⟨⟨almannatryggingar, "G4", some 8⟩, .read [
      { kind := .right,
        subs := [.almennt],
        who := "Sá sem búsettur er á Íslandi",
        what := "telst tryggður að uppfylltum öðrum skilyrðum",
        exc := ["milliríkjasamningar, sbr. 59. og 64. gr."],
        refs := [⟨almannatryggingar, "G59", some 238⟩, ⟨almannatryggingar, "G64", some 250⟩],
        quote := "Sá sem búsettur er hér á landi, sbr. 5. tölul. 2. gr., telst tryggður að uppfylltum öðrum skilyrðum laga þessara",
        basis := .extracted },
      { kind := .power,
        subs := [.stjornvaldsakvordun],
        who := "Tryggingastofnun",
        what := "ákvarðar hvort einstaklingur telst tryggður",
        quote := "Tryggingastofnun ákvarðar hvort einstaklingur telst tryggður hér á landi samkvæmt lögum þessum.",
        basis := .extracted }
    ]⟩,
  ⟨⟨almannatryggingar, "G7", some 18⟩, .read [
      { kind := .power,
        subs := [.reglugerdarheimild],
        who := "Ráðherra",
        what := "setur reglugerðir um tryggingavernd o.fl.",
        quote := "Ráðherra er heimilt að setja reglugerðir um einstök ákvæði þessa kafla",
        basis := .extracted }
    ]⟩,
  ⟨⟨almannatryggingar, "G8", some 20⟩, .read [
      { kind := .power,
        subs := [.almennt],
        who := "Ráðherra",
        what := "fer með yfirstjórn lífeyristrygginga og Tryggingastofnunar",
        quote := "Ráðherra fer með yfirstjórn lífeyristrygginga og annarra málefna sem kveðið er á um í lögum þessum og markar stefnu innan ramma laganna.",
        basis := .extracted }
    ]⟩,
  ⟨⟨almannatryggingar, "G9", some 22⟩, .read [
      { kind := .establishment,
        subs := [.stjornvaldsakvordun],
        who := "Tryggingastofnun",
        what := "annast framkvæmd lífeyristrygginga",
        quote := "Tryggingastofnun annast framkvæmd lífeyristrygginga almannatrygginga og annarra málefna sem kveðið er á um í lögum þessum.",
        basis := .extracted }
    ]⟩,
  ⟨⟨almannatryggingar, "G13", some 34⟩, .read [
      { kind := .procedure,
        subs := [.kaeruheimild],
        who := "Úrskurðarnefnd velferðarmála",
        what := "úrskurðar um ágreining vegna ákvarðana á grundvelli laganna",
        quote := "Úrskurðarnefnd velferðarmála kveður upp úrskurði um ágreiningsefni vegna ákvarðana sem teknar eru á grundvelli laga þessara.",
        basis := .extracted },
      { kind := .procedure,
        subs := [.kaeruheimild],
        who := "Aðili máls",
        what := "kærir skriflega innan þriggja mánaða",
        quote := "Kæra til úrskurðarnefndar velferðarmála skal vera skrifleg og skal hún borin fram innan þriggja mánaða frá því að aðila máls var tilkynnt um ákvörðun.",
        basis := .extracted }
    ]⟩,
  ⟨⟨almannatryggingar, "G14", some 41⟩, .read [
      { kind := .procedure,
        subs := [.almennt],
        who := "Tryggingastofnun",
        what := "beitir stjórnsýslulögum nema betri réttur sé veittur",
        refs := [⟨stjsl, "G1", some 0⟩],
        quote := "Þegar teknar eru ákvarðanir um réttindi og skyldur samkvæmt lögum þessum gilda stjórnsýslulög nema umsækjanda eða greiðsluþega sé veittur betri réttur",
        basis := .extracted }
    ]⟩,
  ⟨⟨almannatryggingar, "G16", some 45⟩, .read [
      { kind := .right,
        subs := [.almennt],
        who := "Tryggðir einstaklingar 67 ára og eldri",
        what := "öðlast rétt til ellilífeyris",
        cond := ["a.m.k. þrjú almanaksár búseta frá 16 til 67 ára aldurs"],
        quote := "Rétt til ellilífeyris öðlast þeir sem náð hafa 67 ára aldri og hafa verið tryggðir hér á landi",
        basis := .extracted }
    ]⟩,
  ⟨⟨almannatryggingar, "G24", some 76⟩, .read [
      { kind := .right,
        subs := [.almennt],
        who := "Tryggðir einstaklingar 18 ára og eldri",
        what := "eiga rétt til örorkulífeyris ef starfsgeta er metin 25% eða minni",
        quote := "Réttur til örorkulífeyris er bundinn því skilyrði að geta umsækjanda til virkni á vinnumarkaði samkvæmt samþættu sérfræðimati sé metin 25% eða minni til langframa",
        basis := .extracted }
    ]⟩,
  ⟨⟨almannatryggingar, "G34", some 139⟩, .read [
      { kind := .power,
        subs := [.stjornvaldsakvordun],
        who := "Tryggingastofnun",
        what := "dregur ofgreiddar bætur frá síðari bótum og á endurkröfurétt",
        quote := "Hafi Tryggingastofnun ofgreitt bætur til greiðsluþega samkvæmt lögum þessum skal stofnunin draga ofgreiddar bætur frá bótum sem greiðsluþegi síðar kann að öðlast rétt til",
        basis := .extracted }
    ]⟩,
  ⟨⟨almannatryggingar, "G53", some 209⟩, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Tryggingastofnun",
        what := "sannreynir reglubundið réttmæti bóta og greiðslna",
        quote := "Tryggingastofnun skal reglubundið sannreyna réttmæti bóta, greiðslna og upplýsinga sem ákvörðun um réttindi byggist á.",
        basis := .extracted }
    ]⟩,
  ⟨⟨almannatryggingar, "G59", some 238⟩, .read [
      { kind := .power,
        subs := [.logfesting],
        who := "Ríkisstjórnin",
        what := "semur við erlend ríki um gagnkvæm almannatryggingaréttindi",
        quote := "Ríkisstjórninni er heimilt að semja við erlend ríki um gagnkvæm réttindi og skyldur samkvæmt lögum þessum",
        basis := .extracted }
    ]⟩,
  ⟨⟨almannatryggingar, "G63", some 248⟩, .read [
      { kind := .power,
        subs := [.reglugerdarheimild],
        who := "Ráðherra",
        what := "kveður á um nánari framkvæmd laganna í reglugerðum",
        quote := "Ráðherra er heimilt að kveða á um nánari framkvæmd laga þessara í reglugerðum.",
        basis := .extracted }
    ]⟩,
  ⟨⟨almannatryggingar, "G64", some 250⟩, .read [
      { kind := .power,
        subs := [.reglugerdarheimild, .innleidingarakvaedi],
        who := "Ráðherra",
        what := "innleiðir almannatryggingareglur ESB (883/2004, 987/2009) með reglugerð",
        refs := [⟨ees, "G2", some 2⟩],
        quote := "Ráðherra er heimilt að innleiða með reglugerð almannatryggingareglur Evrópusambandsins eins og þær eru felldar inn í viðauka VI við samninginn um Evrópska efnahagssvæðið",
        basis := .extracted }
    ]⟩
]

/-- `Lög um almannatryggingar nr. 100/2007 — kjarnaákvæði`: gerð er grein fyrir 15 ákvæðum á greinastigi. -/
def almannatryggingarCoverage : Coverage :=
  { act := almannatryggingar,
    items := List.flatten [almannatryggingar_items_p0],
    worded := List.flatten [[some 0, some 5, some 8, some 18, some 20, some 22, some 34, some 41, some 45, some 76, some 139, some 209, some 238, some 248, some 250]] }

def almannatryggingarLinks : List HierarchyEdge := [
  { id := "stjskr76_atl1_felagsleg_adstod",
    kind := .constitutionalConstraint,
    upper := ⟨stjskr, "G76", some 197⟩,
    lower := ⟨almannatryggingar, "G1", some 0⟩,
    upperQuote := "Öllum, sem þess þurfa, skal tryggður í lögum réttur til aðstoðar vegna sjúkleika, örorku, elli, atvinnuleysis, örbirgðar og sambærilegra atvika.",
    lowerQuote := "Markmið laga þessara er að tryggja þeim sem lögin taka til og þess þurfa bætur og aðrar greiðslur vegna elli, örorku og framfærslu barna",
    rationale := "Lög nr. 100/2007 eru meðal helstu laga sem löggjafinn hefur sett til að rækja þá skyldu samkvæmt 76. gr. stjórnarskrárinnar að tryggja með lögum aðstoð vegna elli og örorku.",
    basis := .extracted },
  { id := "stjskr76_atl16_ellilifeyrir",
    kind := .constitutionalConstraint,
    upper := ⟨stjskr, "G76", some 197⟩,
    lower := ⟨almannatryggingar, "G16", some 45⟩,
    upperQuote := "Öllum, sem þess þurfa, skal tryggður í lögum réttur til aðstoðar vegna sjúkleika, örorku, elli",
    lowerQuote := "Rétt til ellilífeyris öðlast þeir sem náð hafa 67 ára aldri og hafa verið tryggðir hér á landi",
    rationale := "Lögbundinn réttur til ellilífeyris útfærir tryggingu 76. gr. stjórnarskrárinnar vegna elli.",
    basis := .extracted },
  { id := "stjskr76_atl24_orokulifeyrir",
    kind := .constitutionalConstraint,
    upper := ⟨stjskr, "G76", some 197⟩,
    lower := ⟨almannatryggingar, "G24", some 76⟩,
    upperQuote := "Öllum, sem þess þurfa, skal tryggður í lögum réttur til aðstoðar vegna sjúkleika, örorku",
    lowerQuote := "Réttur til örorkulífeyris er bundinn því skilyrði",
    rationale := "Lögbundinn örorkulífeyrir útfærir tryggingu 76. gr. stjórnarskrárinnar vegna örorku; skilyrði réttinda verða að virða það lágmark sem stjórnarskráin tryggir.",
    basis := .extracted },
  { id := "ees2_2_atl64_ees_innleiding",
    kind := .internationalBridge,
    upper := ⟨ees, "G2", some 2⟩,
    lower := ⟨almannatryggingar, "G64", some 250⟩,
    upperQuote := "Meginmál EES-samningsins skal hafa lagagildi hér á landi.",
    lowerQuote := "Ráðherra er heimilt að innleiða með reglugerð almannatryggingareglur Evrópusambandsins eins og þær eru felldar inn í viðauka VI við samninginn um Evrópska efnahagssvæðið, sbr. lög nr. 2/1993",
    rationale := "Tenging samkvæmt tvíeðliskenningunni: reglur VI. viðauka EES-samningsins um samræmingu almannatryggingakerfa (reglugerðir (EB) nr. 883/2004 og 987/2009) verða hluti íslensks réttar á grundvelli heimildar í 64. gr. laga nr. 100/2007, auk laga nr. 2/1993 um Evrópska efnahagssvæðið.",
    basis := .extracted },
  { id := "stjsl37_1_atl14_stjornsyslulog",
    kind := .statutoryCrossLink,
    upper := ⟨stjsl, "G1", some 0⟩,
    lower := ⟨almannatryggingar, "G14", some 41⟩,
    upperQuote := "Lögin gilda þegar stjórnvöld, þar á meðal stjórnsýslunefndir, taka ákvarðanir um rétt eða skyldu manna.",
    lowerQuote := "Þegar teknar eru ákvarðanir um réttindi og skyldur samkvæmt lögum þessum gilda stjórnsýslulög",
    rationale := "Ákvarðanir um bætur eru stjórnvaldsákvarðanir sem lög nr. 37/1993 gilda um, en lög nr. 100/2007 geta einungis veitt umsækjendum ríkari rétt.",
    basis := .extracted }
]

def almannatryggingarModule : CoreLawModule :=
  { name := "Lög um almannatryggingar nr. 100/2007 — kjarnaákvæði",
    act := almannatryggingar,
    coverage := almannatryggingarCoverage,
    links := almannatryggingarLinks }

/-! ## Lög um hlutafélög nr. 2/1995 — kjarnaákvæði -/

private def hlutafelag_items_p0 : List NormItem := [
  ⟨⟨hlutafelog, "G1", some 0⟩, .read [
      { kind := .other,
        subs := [.almennt],
        who := "Lög nr. 2/1995",
        what := "gilda um öll hlutafélög",
        quote := "Lög þessi gilda um öll hlutafélög nema annað sé ákveðið í lögum.",
        basis := .extracted },
      { kind := .definition,
        subs := [.almennt],
        who := "Hlutafélag",
        what := "er félag þar sem enginn félagsmanna ber persónulega ábyrgð á heildarskuldbindingum",
        quote := "Hlutafélag merkir í lögum þessum félag þar sem enginn félagsmanna ber persónulega ábyrgð á heildarskuldbindingum félagsins.",
        basis := .extracted }
    ]⟩,
  ⟨⟨hlutafelog, "G3", some 14⟩, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Stofnendur hlutafélags",
        what := "gera og undirrita skriflegan stofnsamning",
        quote := "Stofnendur hlutafélags skulu gera og undirrita skriflegan stofnsamning (stofnskrá).",
        basis := .extracted },
      { kind := .other,
        subs := [.almennt],
        who := "Stofnendur hlutafélags",
        what := "skulu vera tveir hið fæsta",
        quote := "Stofnendur hlutafélags skulu vera tveir hið fæsta.",
        basis := .extracted }
    ]⟩,
  ⟨⟨hlutafelog, "G15", some 77⟩, .read [
      { kind := .effect,
        subs := [.almennt],
        who := "Óskráð félag",
        what := "getur hvorki öðlast réttindi né tekið á sig skyldur",
        quote := "Óskráð félag getur hvorki öðlast réttindi né tekið á sig skyldur.",
        basis := .extracted }
    ]⟩,
  ⟨⟨hlutafelog, "G20", some 94⟩, .read [
      { kind := .other,
        subs := [.almennt],
        who := "Hlutafélag",
        what := "skal hafa tvo hluthafa hið fæsta",
        quote := "Í hlutafélagi skulu jafnan vera tveir hluthafar hið fæsta",
        basis := .extracted },
      { kind := .right,
        subs := [.almennt],
        who := "Hluthafar",
        what := "allir hlutir hafa jafnan rétt nema samþykktir kveði á um hlutaflokka",
        quote := "Allir hlutir skulu hafa jafnan rétt í félaginu.",
        basis := .extracted }
    ]⟩,
  ⟨⟨hlutafelog, "G63", some 261⟩, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Hlutafélag",
        what := "skal hafa a.m.k. þrjá stjórnarmenn",
        quote := "Í stjórn hlutafélags skulu eiga sæti fæst þrír menn.",
        basis := .extracted },
      { kind := .duty,
        subs := [.almennt],
        who := "Opinber hlutafélög og hlutafélög með fleiri en 50 starfsmenn",
        what := "tryggja að hlutfall hvors kyns í stjórn sé ekki lægra en 40%",
        quote := "skal tryggt að hlutfall hvors kyns sé ekki lægra en 40%.",
        basis := .extracted }
    ]⟩,
  ⟨⟨hlutafelog, "G63A", some 271⟩, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Frambjóðendur til stjórnar í endurskoðunarskyldum og ríkisfélögum",
        what := "tilkynna framboð skriflega a.m.k. fimm dögum fyrir hluthafafund",
        quote := "Tilkynna skal skriflega skemmst fimm dögum fyrir hluthafafund, þar sem kjósa á félagsstjórn, um framboð til stjórnar",
        basis := .extracted },
      { kind := .other,
        subs := [.almennt],
        who := "Hlutafélög í meirihlutaeigu ríkissjóðs",
        what := "falla undir regluna ef þau lúta endurskoðun Ríkisendurskoðunar",
        scope := "Vísar til laga nr. 86/1997, sem eru fallin úr gildi (tilvísunin er meðal villna sem sannaðar eru í kjarnanum).",
        quote := "lýtur endurskoðun skv. 2. mgr. 6. gr. laga nr. 86/1997 , um Ríkisendurskoðun.",
        basis := .extracted }
    ]⟩,
  ⟨⟨hlutafelog, "G65", some 280⟩, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Stjórn hlutafélags",
        what := "ræður einn til þrjá framkvæmdastjóra",
        quote := "Stjórn skal ráða einn til þrjá framkvæmdastjóra nema kveðið sé á um fleiri framkvæmdastjóra í samþykktum félags.",
        basis := .extracted }
    ]⟩,
  ⟨⟨hlutafelog, "G68", some 289⟩, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Félagsstjórn",
        what := "fer með málefni félagsins og tryggir rétt og gott skipulag",
        quote := "Félagsstjórn fer með málefni félagsins og skal annast um að skipulag félags og starfsemi sé jafnan í réttu og góðu horfi.",
        basis := .extracted },
      { kind := .power,
        subs := [.almennt],
        who := "Framkvæmdastjóri",
        what := "annast daglegan rekstur",
        quote := "Framkvæmdastjóri annast daglegan rekstur félagsins",
        basis := .extracted }
    ]⟩,
  ⟨⟨hlutafelog, "G80", some 337⟩, .read [
      { kind := .power,
        subs := [.almennt],
        who := "Hluthafafundur",
        what := "fer með æðsta vald í málefnum hlutafélags",
        quote := "Hluthafafundur fer með æðsta vald í málefnum hlutafélags samkvæmt því sem lög og samþykktir þess ákveða.",
        basis := .extracted }
    ]⟩,
  ⟨⟨hlutafelog, "G98", some 444⟩, .read [
      { kind := .prohibition,
        subs := [.almennt],
        who := "Hlutafélag",
        what := "úthlutar ekki fjármunum til hluthafa nema eftir lögmæltum leiðum",
        quote := "Óheimilt er að úthluta af fjármunum félagsins til hluthafa nema það fari fram eftir reglum um úthlutun arðs",
        basis := .extracted }
    ]⟩,
  ⟨⟨hlutafelog, "G134", some 612⟩, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Stofnendur, stjórnarmenn, framkvæmdastjórar og endurskoðendur",
        what := "bæta félaginu tjón sem þeir valda af ásetningi eða gáleysi",
        quote := "eru skyldir að bæta hlutafélagi það tjón, er þeir hafa valdið félaginu í störfum sínum, hvort sem er af ásetningi eða gáleysi.",
        basis := .extracted }
    ]⟩,
  ⟨⟨hlutafelog, "G147", some 648⟩, .read [
      { kind := .establishment,
        subs := [.stjornvaldsakvordun],
        who := "Ríkisskattstjóri",
        what := "skráir hlutafélög og starfrækir hlutafélagaskrá",
        quote := "skráir íslensk hlutafélög og útibú erlendra hlutafélaga og starfrækir hlutafélagaskrá í því skyni.",
        basis := .extracted },
      { kind := .power,
        subs := [.reglugerdarheimild, .gjaldtokuheimild],
        who := "Ráðherra er fer með skráningu félaga",
        what := "setur reglugerð um skráningu og gjaldtöku",
        quote := "er heimilt að setja með reglugerð nánari ákvæði um skráningu hlutafélaga",
        basis := .extracted }
    ]⟩,
  ⟨⟨hlutafelog, "G153", some 683⟩, .read [
      { kind := .penalty,
        subs := [.refsiakvaedi],
        who := "Hver sem skýrir vísvitandi rangt frá högum hlutafélags",
        what := "sætir sektum eða fangelsi allt að tveimur árum",
        quote := "Það varðar sektum … eða fangelsi allt að tveimur árum: 1. Að skýra vísvitandi rangt eða villandi frá högum hlutafélags",
        basis := .extracted }
    ]⟩,
  ⟨⟨hlutafelog, "G158", some 694⟩, .read [
      { kind := .power,
        subs := [.reglugerdarheimild],
        who := "Ráðherra",
        what := "setur reglugerð um framkvæmd laganna",
        refs := [⟨hlutafelog, "G147", some 648⟩],
        quote := "Ráðherra getur með reglugerð sett nánari ákvæði um framkvæmd laga þessara",
        basis := .extracted }
    ]⟩,
  ⟨⟨hlutafelog, "G164", some 721⟩, .read [
      { kind := .other,
        subs := [.innleidingarakvaedi],
        who := "Lög nr. 2/1995",
        what := "innleiða tilskipun (ESB) 2017/1132 um félagarétt",
        quote := "Lög þessi fela í sér innleiðingu á ákvæðum tilskipunar Evrópuþingsins og ráðsins (ESB) 2017/1132",
        basis := .extracted }
    ]⟩
]

/-- `Lög um hlutafélög nr. 2/1995 — kjarnaákvæði`: gerð er grein fyrir 15 ákvæðum á greinastigi. -/
def hlutafelagCoverage : Coverage :=
  { act := hlutafelog,
    items := List.flatten [hlutafelag_items_p0],
    worded := List.flatten [[some 0, some 14, some 77, some 94, some 261, some 271, some 280, some 289, some 337, some 444, some 612, some 648, some 683, some 694, some 721]] }

def hlutafelagLinks : List HierarchyEdge := [
  { id := "stjskr75_hf1_atvinnufrelsi",
    kind := .constitutionalConstraint,
    upper := ⟨stjskr, "G75", some 194⟩,
    lower := ⟨hlutafelog, "G1", some 0⟩,
    upperQuote := "Öllum er frjálst að stunda þá atvinnu sem þeir kjósa.",
    lowerQuote := "Lög þessi gilda um öll hlutafélög nema annað sé ákveðið í lögum.",
    rationale := "Hlutafélagsformið er lögbundin leið til að neyta atvinnufrelsis; kröfur um stofnun, hlutafé og stjórnarhætti eru takmarkanir með lögum í skilningi 75. gr. stjórnarskrárinnar.",
    basis := .extracted },
  { id := "stjskr69_hf153_refsing",
    kind := .constitutionalConstraint,
    upper := ⟨stjskr, "G69", some 173⟩,
    lower := ⟨hlutafelog, "G153", some 683⟩,
    upperQuote := "Engum verður gert að sæta refsingu nema hann hafi gerst sekur um háttsemi sem var refsiverð samkvæmt lögum á þeim tíma þegar hún átti sér stað",
    lowerQuote := "Það varðar sektum … eða fangelsi allt að tveimur árum",
    rationale := "Brot samkvæmt 153. gr. lúta lögmætisreglu refsiréttar í 69. gr. stjórnarskrárinnar.",
    basis := .extracted },
  { id := "ees2_3_hf164_ees_skyring",
    kind := .internationalBridge,
    upper := ⟨ees, "G3", some 19⟩,
    lower := ⟨hlutafelog, "G164", some 721⟩,
    upperQuote := "Skýra skal lög og reglur, að svo miklu leyti sem við á, til samræmis við EES-samninginn og þær reglur sem á honum byggja.",
    lowerQuote := "Lög þessi fela í sér innleiðingu á ákvæðum tilskipunar Evrópuþingsins og ráðsins (ESB) 2017/1132",
    rationale := "Lög nr. 2/1995 innleiða tilskipun (ESB) 2017/1132 og ber að skýra þau til samræmis við EES-samninginn, sbr. 3. gr. laga nr. 2/1993.",
    basis := .extracted }
]

def hlutafelagModule : CoreLawModule :=
  { name := "Lög um hlutafélög nr. 2/1995 — kjarnaákvæði",
    act := hlutafelog,
    coverage := hlutafelagCoverage,
    links := hlutafelagLinks }

/-! ## Lög um fjármálafyrirtæki nr. 161/2002 — kjarnaákvæði -/

private def fjarmalafyrirtaeki_items_p0 : List NormItem := [
  ⟨⟨fjarmalafyrirtaeki, "G1", some 0⟩, .read [
      { kind := .purpose,
        subs := [.almennt],
        who := "Lög nr. 161/2002",
        what := "tryggja heilbrigðan og eðlilegan rekstur fjármálafyrirtækja",
        quote := "Tilgangur laga þessara er að tryggja að fjármálafyrirtæki séu rekin á heilbrigðan og eðlilegan hátt",
        basis := .extracted }
    ]⟩,
  ⟨⟨fjarmalafyrirtaeki, "G1A", some 3⟩, .read [
      { kind := .other,
        subs := [.almennt],
        who := "Lög nr. 161/2002",
        what := "gilda um innlend fjármálafyrirtæki og eignarhaldsfélög á fjármálasviði",
        quote := "Lög þessi gilda um innlend fjármálafyrirtæki, eignarhaldsfélög á fjármálasviði",
        basis := .extracted }
    ]⟩,
  ⟨⟨fjarmalafyrirtaeki, "G1C", some 10⟩, .read [
      { kind := .other,
        subs := [.logfesting],
        who := "Reglugerð (ESB) nr. 575/2013 (CRR)",
        what := "hefur lagagildi á Íslandi",
        quote := "Ákvæði reglugerðar Evrópuþingsins og ráðsins (ESB) nr. 575/2013 frá 26. júní 2013 um varfærniskröfur að því er varðar lánastofnanir og verðbréfafyrirtæki",
        basis := .extracted }
    ]⟩,
  ⟨⟨fjarmalafyrirtaeki, "G2", some 14⟩, .read [
      { kind := .power,
        subs := [.stjornvaldsakvordun],
        who := "Fjármálaeftirlitið",
        what := "veitir lánastofnunum starfsleyfi",
        quote := "Fjármálaeftirlitið veitir [lánastofnunum] starfsleyfi samkvæmt lögum þessum.",
        basis := .extracted },
      { kind := .permission,
        subs := [.stjornvaldsakvordun],
        who := "Lánastofnun",
        what := "má hefja starfsemi þegar starfsleyfi er fengið",
        quote := "er heimilt að hefja starfsemi þegar [hún] hefur fengið starfsleyfi Fjármálaeftirlitsins.",
        basis := .extracted }
    ]⟩,
  ⟨⟨fjarmalafyrirtaeki, "G3", some 20⟩, .read [
      { kind := .prohibition,
        subs := [.stjornvaldsakvordun],
        who := "Aðrir en lánastofnanir með starfsleyfi",
        what := "mega ekki taka við innlánum frá almenningi",
        quote := "Einungis lögaðilar sem hafa starfsleyfi sem lánastofnanir mega starfa við að taka við innlánum eða öðrum endurgreiðanlegum fjármunum frá almenningi.",
        basis := .extracted }
    ]⟩,
  ⟨⟨fjarmalafyrirtaeki, "G9", some 39⟩, .read [
      { kind := .power,
        subs := [.stjornvaldsakvordun],
        who := "Fjármálaeftirlitið",
        what := "getur afturkallað starfsleyfi lánastofnunar",
        quote := "Fjármálaeftirlitið getur afturkallað starfsleyfi [lánastofnunar] í heild eða að hluta",
        basis := .extracted }
    ]⟩,
  ⟨⟨fjarmalafyrirtaeki, "G17", some 90⟩, .noNorm "Brottfallin grein („…“); 17. gr. birtist aðeins sem úrfelldur texti í Lagasafni."⟩,
  ⟨⟨fjarmalafyrirtaeki, "G19", some 102⟩, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Fjármálafyrirtæki",
        what := "starfar í samræmi við eðlilega og heilbrigða viðskiptahætti",
        quote := "Fjármálafyrirtæki skal starfa í samræmi við eðlilega og heilbrigða viðskiptahætti og venjur á fjármálamarkaði.",
        basis := .extracted },
      { kind := .power,
        subs := [.reglugerdarheimild],
        who := "Seðlabanki Íslands",
        what := "setur reglur um eðlilega og heilbrigða viðskiptahætti",
        quote := "setur reglur um hvað teljist eðlilegir og heilbrigðir viðskiptahættir fjármálafyrirtækja samkvæmt lögum þessum.",
        basis := .extracted }
    ]⟩,
  ⟨⟨fjarmalafyrirtaeki, "G84", some 573⟩, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Fjármálafyrirtæki",
        what := "viðheldur verndunarauka",
        quote := "Fjármálafyrirtæki skal viðhalda eiginfjárauka sem nefnist verndunarauki.",
        basis := .extracted }
    ]⟩,
  ⟨⟨fjarmalafyrirtaeki, "G84A", some 575⟩, .read [
      { kind := .other,
        subs := [.almennt],
        who := "Verndunarauki",
        what := "nemur 2,5% af áhættugrunni",
        refs := [⟨fjarmalafyrirtaeki, "G84", some 573⟩, ⟨fjarmalafyrirtaeki, "G1C", some 10⟩],
        quote := "Verndunarauki skal nema 2,5% af áhættugrunni skv. 3. mgr. 92. gr. reglugerðar (ESB) nr. 575/2013",
        basis := .extracted }
    ]⟩,
  ⟨⟨fjarmalafyrirtaeki, "G107", some 803⟩, .read [
      { kind := .power,
        subs := [.stjornvaldsakvordun],
        who := "Fjármálaeftirlitið",
        what := "hefur eftirlit með framkvæmd laganna og starfsemi fjármálafyrirtækja",
        quote := "Fjármálaeftirlitið hefur eftirlit með [framkvæmd laga þessara, þar á meðal] starfsemi fjármálafyrirtækja",
        basis := .extracted }
    ]⟩,
  ⟨⟨fjarmalafyrirtaeki, "G110", some 1002⟩, .read [
      { kind := .power,
        subs := [.stjornvaldssekt],
        who := "Fjármálaeftirlitið",
        what := "leggur stjórnvaldssektir á hvern þann sem brýtur gegn tilgreindum ákvæðum",
        refs := [⟨fjarmalafyrirtaeki, "G3", some 20⟩],
        quote := "getur lagt stjórnvaldssektir á hvern þann sem brýtur gegn",
        basis := .extracted }
    ]⟩,
  ⟨⟨fjarmalafyrirtaeki, "G112B", some 1024⟩, .read [
      { kind := .penalty,
        subs := [.refsiakvaedi],
        who := "Hver sá sem brýtur gegn tilgreindum ákvæðum",
        what := "sætir sektum eða fangelsi allt að tveimur árum",
        quote := "Það varðar sektum eða fangelsi allt að tveimur árum, liggi þyngri refsing ekki við broti samkvæmt öðrum lögum, að brjóta gegn eftirtöldum ákvæðum laga þessara og reglum settum á grundvelli þeirra:",
        basis := .extracted },
      { kind := .penalty,
        subs := [.refsiakvaedi],
        who := "Hver sá sem stundar starfsleyfisskylda starfsemi án leyfis",
        what := "sætir refsingu",
        refs := [⟨fjarmalafyrirtaeki, "G3", some 20⟩],
        quote := "1. 3. gr. um að starfsleyfisskyld starfsemi skuli ekki stunduð án starfsleyfis",
        basis := .extracted }
    ]⟩,
  ⟨⟨fjarmalafyrirtaeki, "G117A", some 1061⟩, .read [
      { kind := .power,
        subs := [.reglugerdarheimild, .innleidingarakvaedi],
        who := "Ráðherra",
        what := "setur reglugerð til að innleiða framseldar reglugerðir og framkvæmdarreglugerðir ESB",
        quote := "Ráðherra setur reglugerð til að innleiða framseldar reglugerðir og framkvæmdarreglugerðir sem framkvæmdastjórn Evrópusambandsins samþykkir og varða efni laga þessara.",
        basis := .extracted }
    ]⟩,
  ⟨⟨fjarmalafyrirtaeki, "G117B", some 1064⟩, .read [
      { kind := .power,
        subs := [.reglugerdarheimild, .innleidingarakvaedi],
        who := "Seðlabanki Íslands",
        what := "setur reglur til að innleiða tæknilega eftirlits- og framkvæmdarstaðla",
        quote := "Seðlabanki Íslands setur reglur til að innleiða reglugerðir um tæknilega eftirlits- og framkvæmdarstaðla",
        basis := .extracted }
    ]⟩
]

/-- `Lög um fjármálafyrirtæki nr. 161/2002 — kjarnaákvæði`: gerð er grein fyrir 15 ákvæðum á greinastigi. -/
def fjarmalafyrirtaekiCoverage : Coverage :=
  { act := fjarmalafyrirtaeki,
    items := List.flatten [fjarmalafyrirtaeki_items_p0],
    worded := List.flatten [[some 0, some 3, some 10, some 14, some 20, some 39, some 90, some 102, some 573, some 575, some 803, some 1002, some 1024, some 1061, some 1064]] }

def fjarmalafyrirtaekiLinks : List HierarchyEdge := [
  { id := "stjskr75_fjm3_leyfisskylda",
    kind := .constitutionalConstraint,
    upper := ⟨stjskr, "G75", some 194⟩,
    lower := ⟨fjarmalafyrirtaeki, "G3", some 20⟩,
    upperQuote := "Þessu frelsi má þó setja skorður með lögum, enda krefjist almannahagsmunir þess.",
    lowerQuote := "Einungis lögaðilar sem hafa starfsleyfi sem lánastofnanir mega starfa við að taka við innlánum eða öðrum endurgreiðanlegum fjármunum frá almenningi.",
    rationale := "Einkaréttur leyfisskyldra fyrirtækja til að taka við innlánum takmarkar atvinnufrelsi með lögum í þágu almannahagsmuna af fjármálastöðugleika (75. gr. stjórnarskrárinnar).",
    basis := .extracted },
  { id := "stjskr75_fjm2_starfsleyfi",
    kind := .constitutionalConstraint,
    upper := ⟨stjskr, "G75", some 194⟩,
    lower := ⟨fjarmalafyrirtaeki, "G2", some 14⟩,
    upperQuote := "Öllum er frjálst að stunda þá atvinnu sem þeir kjósa.",
    lowerQuote := "Fjármálaeftirlitið veitir [lánastofnunum] starfsleyfi samkvæmt lögum þessum.",
    rationale := "Lögbundin leyfisveiting fjármálaeftirlits er lögmætt skilyrði þess að hefja starfsemi lánastofnunar í skilningi 75. gr. stjórnarskrárinnar.",
    basis := .extracted },
  { id := "stjskr69_fjm112B_refsing",
    kind := .constitutionalConstraint,
    upper := ⟨stjskr, "G69", some 173⟩,
    lower := ⟨fjarmalafyrirtaeki, "G112B", some 1024⟩,
    upperQuote := "Engum verður gert að sæta refsingu nema hann hafi gerst sekur um háttsemi sem var refsiverð samkvæmt lögum á þeim tíma þegar hún átti sér stað",
    lowerQuote := "Það varðar sektum eða fangelsi allt að tveimur árum",
    rationale := "Refsiábyrgð samkvæmt 112. gr. b, þ.m.t. vegna brota á reglum sem settar eru samkvæmt lögunum, lýtur 69. gr. stjórnarskrárinnar.",
    basis := .extracted },
  { id := "ees2_2_fjm1C_crr_logfesting",
    kind := .internationalBridge,
    upper := ⟨ees, "G2", some 2⟩,
    lower := ⟨fjarmalafyrirtaeki, "G1C", some 10⟩,
    upperQuote := "Meginmál EES-samningsins skal hafa lagagildi hér á landi.",
    lowerQuote := "hafa lagagildi hér á landi",
    rationale := "Tenging samkvæmt tvíeðliskenningunni: reglugerð (ESB) nr. 575/2013 hefur lagagildi hér á landi með beinni lögfestingu í 1. gr. c laga nr. 161/2002, samhliða lögum nr. 2/1993 um Evrópska efnahagssvæðið.",
    basis := .extracted }
]

def fjarmalafyrirtaekiModule : CoreLawModule :=
  { name := "Lög um fjármálafyrirtæki nr. 161/2002 — kjarnaákvæði",
    act := fjarmalafyrirtaeki,
    coverage := fjarmalafyrirtaekiCoverage,
    links := fjarmalafyrirtaekiLinks }

/-- Einingarnar sex um kjarnalöggjöf. -/
def coreSubstantiveModules : List CoreLawModule :=
  [mannvirkiModule, hegningarlogModule, tekjuskatturModule, almannatryggingarModule,
   hlutafelagModule, fjarmalafyrirtaekiModule]

/-- Formgerðarlegt réttmæti allra sex eininganna, sannreynt í kjarnanum (þekja, heildstæðni, tengsl í gildi). -/
theorem coreSubstantive_all_ok : coreSubstantiveModules.all CoreLawModule.ok = true := by
  decide +kernel

/-- Fjöldi greina sem gerð er grein fyrir, eftir einingum. -/
theorem coreSubstantive_article_counts :
    coreSubstantiveModules.map CoreLawModule.accountedCount = [57, 32, 20, 15, 15, 15] := by
  decide +kernel

/-- Fjöldi reglna eftir einingum. -/
theorem coreSubstantive_norm_counts :
    coreSubstantiveModules.map CoreLawModule.normCount = [79, 36, 24, 17, 22, 17] := by
  decide +kernel

/-- Fjöldi stigveldistengsla eftir einingum. -/
theorem coreSubstantive_edge_counts :
    coreSubstantiveModules.map (fun m => m.links.length) = [11, 2, 6, 5, 3, 4] := by
  decide +kernel

/-- Gerð er grein fyrir sérhverju ákvæði á greinastigi (stöðluð slóð jöfn HTML-akkeri, þ.e. engin `/M`-undirskipting)
    laga nr. 160/2010 í skyndimyndinni í `mannvirkiCoverage`, í réttri röð. -/
theorem mannvirki_all_articles_covered :
    (mannvirki.provisions.filter (fun p => p.path == p.markupId)).map (·.path) =
      mannvirkiCoverage.items.map (·.loc.path) := by
  decide +kernel

/-- Gerð er grein fyrir sérhverju ákvæði á greinastigi (slóð jöfn HTML-akkeri) í almennum hluta (`1.–25. gr.`,
    ákvæðahnútar `0–74`) laga nr. 19/1940 í `hegningarlogCoverage`, í réttri röð. -/
theorem hegningarlog_general_part_covered :
    ((hgl.provisions.filter (fun p => p.node ≤ 74 && p.path == p.markupId)).map (·.path)) =
      hegningarlogCoverage.items.map (·.loc.path) := by
  decide +kernel

/-- Nágrannar tilvísunarinnar í ákvæði sem ekki er til í 49. gr. laga nr. 90/2003: `84. gr.` og `84. gr. a`
    laga nr. 161/2002 eru í gildi, en `84. gr. b` (`G84B`) er ekki til. -/
theorem fjarmalafyrirtaeki_84_neighbours :
    fjarmalafyrirtaeki.live "G84" = true ∧ fjarmalafyrirtaeki.live "G84A" = true ∧
      fjarmalafyrirtaeki.has "G84B" = false := by
  decide +kernel

end IsLaw.Norms.CoreSubstantive
