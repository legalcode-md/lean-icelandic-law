import IsLaw.Kernel.Basic
import IsLaw.Kernel.Epistemic
import IsLaw.Kernel.Norm
import IsLaw.Kernel.Hierarchy
import IsLaw.Generated.Laws.S01
import IsLaw.Generated.Laws.S07
import IsLaw.Generated.Laws.S08
import IsLaw.Generated.Laws.S15

/-!
# IsLaw.Norms.RightsAndEea — Brýr til yfirþjóðlegs réttar og réttur til persónuverndar

Formfærir, með fullri þekju á greinastigi, þrjú kjarnalög Íslands um lögfestingu þjóðréttarskuldbindinga og
persónuvernd og tengir þau við stjórnarskrá nr. 33/1944 og stjórnsýslulög nr. 37/1993:

* Lög um Evrópska efnahagssvæðið nr. 2/1993 (5 greinar; `4. gr.` brottfallin).
* Lög um mannréttindasáttmála Evrópu nr. 62/1994 (3 greinar).
* Lög um persónuvernd og vinnslu persónuupplýsinga nr. 90/2018 (54 greinar; `54. gr.` úrfelld).

Sérhver `quote`, `upperQuote` og `lowerQuote` er tekin orðrétt úr texta viðkomandi
greinar; kjarninn ber þær ekki saman við textann. Efni reglna og lýsingar tengsla eru
túlkanir og eru því merktar `Basis.extracted`; það sem kjarninn sannar er eingöngu formgerðarlegt
(sérhver `Loc` er til, sérhver endapunktur tengsla er í gildi, gerð er grein fyrir sérhverri grein með texta).
-/

namespace IsLaw.Norms.RightsAndEea
open IsLaw

/-! ## Lög um Evrópska efnahagssvæðið nr. 2/1993 -/

def eesCoverage : Coverage :=
  { act := IsLaw.Generated.Laws.S07.act_IS_A_1993_0002,
    worded := [some 0, some 2, some 19, some 21, some 22],
    items := [
      ⟨⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0002, "G1", some 0⟩, .read [
        { kind := .power, subs := [.logfesting],
          who := "Íslenska ríkið (fyrir Íslands hönd)",
          what := "heimilt að fullgilda EES-samninginn, ESA/EFTA-dómstólssamninginn, fastanefndarsamninginn og síðari breytingar- og stækkunarsamninga",
          quote := "Heimilt er að fullgilda fyrir Íslands hönd: 1. Samning um Evrópska efnahagssvæðið (EES-samninginn)",
          basis := .extracted }
      ]⟩,
      ⟨⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0002, "G2", some 2⟩, .read [
        { kind := .effect, subs := [.logfesting],
          who := "Meginmál EES-samningsins",
          what := "hefur lagagildi hér á landi (tvíeðliskenning: lögfesting með almennum lögum)",
          quote := "Meginmál EES-samningsins skal hafa lagagildi hér á landi.",
          basis := .extracted },
        { kind := .effect, subs := [.logfesting],
          who := "Bókun 1, 9. tölul. VIII. viðauka og g-liður 1. tölul. XII. viðauka",
          what := "hafa sama lagagildi og meginmál samningsins",
          quote := "Sama gildir um ákvæði bókunar 1 við samninginn og ákvæði 9. tölul. VIII. viðauka og g-liðar 1. tölul. XII. viðauka við samninginn.",
          basis := .extracted },
        { kind := .procedure, subs := [.almennt],
          who := "Löggjafinn",
          what := "lögfest ákvæði eru prentuð sem fylgiskjöl með lögunum",
          quote := "eru prentuð sem fylgiskjöl I–IV með lögum þessum",
          basis := .extracted },
        { kind := .effect, subs := [.logfesting],
          who := "Inngangsorð og 1.–7. gr. breytingarbókunarinnar (4. tölul. 1. gr.)",
          what := "hafa lagagildi hér á landi",
          refs := [⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0002, "G1", some 0⟩],
          quote := "Inngangsorð og 1.–7. gr. bókunarinnar, sem vísað er til í 4. tölul. 1. gr., um breytingu á samningnum um Evrópska efnahagssvæðið, skulu hafa lagagildi hér á landi.",
          basis := .extracted },
        { kind := .effect, subs := [.logfesting],
          who := "Stækkunar- og fjármagnskerfissamningar (7.–12. tölul. 1. gr.)",
          what := "tilgreind ákvæði hafa lagagildi hér á landi",
          refs := [⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0002, "G1", some 0⟩],
          quote := "1. gr. samningsins, sem vísað er til í 12. tölul. 1. gr., skal hafa lagagildi hér á landi.",
          basis := .extracted }
      ]⟩,
      ⟨⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0002, "G3", some 19⟩, .read [
        { kind := .duty, subs := [.logfesting],
          who := "Dómstólar og stjórnvöld",
          what := "skulu skýra lög og reglur til samræmis við EES-samninginn og reglur sem á honum byggja (lögskýringarregla, sbr. bókun 35)",
          cond := ["að svo miklu leyti sem við á"],
          refs := [⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0002, "G2", some 2⟩],
          quote := "Skýra skal lög og reglur, að svo miklu leyti sem við á, til samræmis við EES-samninginn og þær reglur sem á honum byggja.",
          basis := .extracted }
      ]⟩,
      ⟨⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0002, "G4", some 21⟩,
        .noNorm "Felld úr gildi; Lagasafn sýnir aðeins `[4. gr. …]`."⟩,
      ⟨⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0002, "G5", some 22⟩, .read [
        { kind := .effect, subs := [.gildistaka],
          who := "1. gr. laganna", what := "öðlast þegar gildi",
          quote := "Ákvæði 1. gr. laga þessara öðlast þegar gildi.",
          basis := .extracted },
        { kind := .effect, subs := [.gildistaka],
          who := "Önnur ákvæði laganna",
          what := "öðlast gildi samtímis gildistöku EES-samningsins gagnvart Íslandi",
          quote := "Önnur ákvæði laganna öðlast gildi um leið og EES-samningurinn öðlast gildi að því er Ísland varðar.",
          basis := .extracted }
      ]⟩
    ] }

def eesLinks : List HierarchyEdge := [
  { id := "stjskr-2--ees-2",
    kind := .internationalBridge,
    upper := ⟨IsLaw.Generated.Laws.S01.act_IS_A_1944_0033, "G2", some 2⟩,
    lower := ⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0002, "G2", some 2⟩,
    upperQuote := "Alþingi og forseti Íslands fara saman með löggjafarvaldið.",
    lowerQuote := "Meginmál EES-samningsins skal hafa lagagildi hér á landi.",
    rationale := "Tvíeðliskenningin: EES-samningurinn öðlast lagagildi hér á landi aðeins með lögum sem handhafar löggjafarvalds (Alþingi og forseti) setja, en ekki með fullgildingu einni saman.",
    basis := .extracted },
  { id := "stjskr-21--ees-1",
    kind := .internationalBridge,
    upper := ⟨IsLaw.Generated.Laws.S01.act_IS_A_1944_0033, "G21", some 51⟩,
    lower := ⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0002, "G1", some 0⟩,
    upperQuote := "Forseti lýðveldisins gerir samninga við önnur ríki.",
    lowerQuote := "Heimilt er að fullgilda fyrir Íslands hönd: 1. Samning um Evrópska efnahagssvæðið (EES-samninginn)",
    rationale := "Heimildin til gerðar þjóðréttarsamninga samkvæmt 21. gr. er nýtt með lögbundnu samþykki Alþingis til fullgildingar EES-samningsins og fylgisamninga hans.",
    basis := .extracted }
]

def eesLogModule : CoreLawModule :=
  { name := "Lög um Evrópska efnahagssvæðið nr. 2/1993",
    act := IsLaw.Generated.Laws.S07.act_IS_A_1993_0002,
    coverage := eesCoverage,
    links := eesLinks }

/-! ## Lög um mannréttindasáttmála Evrópu nr. 62/1994 -/

def mseCoverage : Coverage :=
  { act := IsLaw.Generated.Laws.S08.act_IS_A_1994_0062,
    worded := [some 0, some 3, some 5],
    items := [
      ⟨⟨IsLaw.Generated.Laws.S08.act_IS_A_1994_0062, "G1", some 0⟩, .read [
        { kind := .effect, subs := [.logfesting],
          who := "Mannréttindasáttmáli Evrópu (sáttmálinn og samningsviðaukar nr. 1, 4, 6, 7 og 13)",
          what := "hefur lagagildi á Íslandi",
          quote := "Mannréttindasáttmáli Evrópu hefur lagagildi á Íslandi",
          basis := .extracted },
        { kind := .procedure, subs := [.almennt],
          who := "Löggjafinn",
          what := "sáttmálinn og samningsviðaukar eru birtir sem fylgiskjal með lögunum",
          quote := "eru birtir sem fylgiskjal með lögum þessum",
          basis := .extracted }
      ]⟩,
      ⟨⟨IsLaw.Generated.Laws.S08.act_IS_A_1994_0062, "G2", some 3⟩, .read [
        { kind := .effect, subs := [.logfesting],
          who := "Mannréttindanefnd Evrópu, Mannréttindadómstóll Evrópu og ráðherranefnd Evrópuráðsins",
          what := "úrlausnir þeirra eru ekki bindandi að íslenskum landsrétti (sáttmálinn hefur stöðu almennra laga; MDE-dómar eru leiðbeinandi)",
          quote := "Úrlausnir mannréttindanefndar Evrópu, mannréttindadómstóls Evrópu og ráðherranefndar Evrópuráðsins eru ekki bindandi að íslenskum landsrétti.",
          basis := .extracted }
      ]⟩,
      ⟨⟨IsLaw.Generated.Laws.S08.act_IS_A_1994_0062, "G3", some 5⟩, .read [
        { kind := .effect, subs := [.gildistaka],
          who := "Lög nr. 62/1994", what := "öðlast þegar gildi",
          quote := "Lög þessi öðlast þegar gildi.",
          basis := .extracted }
      ]⟩
    ] }

def mseLinks : List HierarchyEdge := [
  { id := "stjskr-65--mse-1",
    kind := .internationalBridge,
    upper := ⟨IsLaw.Generated.Laws.S01.act_IS_A_1944_0033, "G65", some 156⟩,
    lower := ⟨IsLaw.Generated.Laws.S08.act_IS_A_1994_0062, "G1", some 0⟩,
    upperQuote := "Allir skulu vera jafnir fyrir lögum og njóta mannréttinda",
    lowerQuote := "Mannréttindasáttmáli Evrópu hefur lagagildi á Íslandi",
    rationale := "Jafnræðisregla og bann við mismunun (65. gr.) fara saman við 14. gr. mannréttindasáttmála Evrópu, sem veitt var lagagildi með lögum nr. 62/1994; 12. samningsviðauki við sáttmálann hefur sambærilegt efni.",
    basis := .extracted },
  { id := "stjskr-70--mse-1",
    kind := .internationalBridge,
    upper := ⟨IsLaw.Generated.Laws.S01.act_IS_A_1944_0033, "G70", some 176⟩,
    lower := ⟨IsLaw.Generated.Laws.S08.act_IS_A_1994_0062, "G1", some 0⟩,
    upperQuote := "Öllum ber réttur til að fá úrlausn um réttindi sín og skyldur eða um ákæru á hendur sér um refsiverða háttsemi með réttlátri málsmeðferð innan hæfilegs tíma fyrir óháðum og óhlutdrægum dómstóli.",
    lowerQuote := "Mannréttindasáttmáli Evrópu hefur lagagildi á Íslandi",
    rationale := "Réttur til réttlátrar málsmeðferðar (70. gr.) samsvarar 6. gr. mannréttindasáttmála Evrópu, sem veitt var lagagildi með lögum nr. 62/1994.",
    basis := .extracted },
  { id := "stjskr-71--mse-1",
    kind := .internationalBridge,
    upper := ⟨IsLaw.Generated.Laws.S01.act_IS_A_1944_0033, "G71", some 179⟩,
    lower := ⟨IsLaw.Generated.Laws.S08.act_IS_A_1994_0062, "G1", some 0⟩,
    upperQuote := "Allir skulu njóta friðhelgi einkalífs, heimilis og fjölskyldu.",
    lowerQuote := "Mannréttindasáttmáli Evrópu hefur lagagildi á Íslandi",
    rationale := "Friðhelgi einkalífs, heimilis og fjölskyldu (71. gr.) samsvarar 8. gr. mannréttindasáttmála Evrópu, sem veitt var lagagildi með lögum nr. 62/1994.",
    basis := .extracted },
  { id := "stjskr-2--mse-2",
    kind := .internationalBridge,
    upper := ⟨IsLaw.Generated.Laws.S01.act_IS_A_1944_0033, "G2", some 2⟩,
    lower := ⟨IsLaw.Generated.Laws.S08.act_IS_A_1994_0062, "G2", some 3⟩,
    upperQuote := "Dómendur fara með dómsvaldið.",
    lowerQuote := "Úrlausnir mannréttindanefndar Evrópu, mannréttindadómstóls Evrópu og ráðherranefndar Evrópuráðsins eru ekki bindandi að íslenskum landsrétti.",
    rationale := "Staða sáttmálans að landsrétti samkvæmt tvíeðliskenningunni: dómsvaldið er áfram í höndum íslenskra dómstóla; dómar Mannréttindadómstóls Evrópu eru ekki bindandi að landsrétti en hafa leiðbeinandi gildi við lögskýringu.",
    basis := .extracted }
]

def mseLogModule : CoreLawModule :=
  { name := "Lög um mannréttindasáttmála Evrópu nr. 62/1994",
    act := IsLaw.Generated.Laws.S08.act_IS_A_1994_0062,
    coverage := mseCoverage,
    links := mseLinks }

/-! ## Lög um persónuvernd og vinnslu persónuupplýsinga nr. 90/2018 -/

/-- I.–IV. kafli (1.–27. gr.). -/
private def personuvernd_p0 : List NormItem := [
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G1", some 0⟩, .read [
    { kind := .purpose, subs := [.almennt],
      who := "Lög nr. 90/2018",
      what := "stuðla að vinnslu persónuupplýsinga í samræmi við grundvallarsjónarmið um persónuvernd og friðhelgi einkalífs",
      quote := "Markmið laga þessara er að stuðla að því að með persónuupplýsingar sé farið í samræmi við grundvallarsjónarmið og reglur um persónuvernd og friðhelgi einkalífs",
      basis := .extracted },
    { kind := .establishment, subs := [.almennt],
      who := "Persónuvernd",
      what := "annast eftirlit með framkvæmd reglugerðar (ESB) 2016/679 og laganna",
      quote := "Sérstök stofnun, Persónuvernd, annast eftirlit með framkvæmd reglugerðar Evrópuþingsins og ráðsins (ESB) 2016/679",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G2", some 3⟩, .read [
    { kind := .effect, subs := [.logfesting, .innleidingarakvaedi],
      who := "Almenna persónuverndarreglugerðin (ESB) 2016/679",
      what := "hefur lagagildi hér á landi eins og hún er tekin upp í EES-samninginn",
      quote := "eins og hún er tekin upp í samninginn um Evrópska efnahagssvæðið skulu hafa lagagildi hér á landi",
      basis := .extracted },
    { kind := .procedure, subs := [.almennt],
      who := "Löggjafinn", what := "reglugerðin er birt sem fylgiskjal með lögunum",
      quote := "Reglugerðin er birt sem fylgiskjal með lögum þessum.",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G3", some 5⟩, .read [
    { kind := .definition, subs := [.almennt],
      who := "Lög nr. 90/2018", what := "skilgreining á persónuupplýsingum",
      quote := "Persónuupplýsingar: Upplýsingar um persónugreindan eða persónugreinanlegan einstakling",
      basis := .extracted },
    { kind := .definition, subs := [.almennt],
      who := "Lög nr. 90/2018", what := "skilgreining á viðkvæmum persónuupplýsingum (m.a. heilsufars-, erfða- og lífkennaupplýsingar)",
      quote := "Viðkvæmar persónuupplýsingar: a. Upplýsingar um kynþátt, þjóðernislegan uppruna, stjórnmálaskoðanir, trúarbrögð, lífsskoðun eða aðild að stéttarfélagi.",
      basis := .extracted },
    { kind := .definition, subs := [.almennt],
      who := "Lög nr. 90/2018", what := "skilgreining á ábyrgðaraðila",
      quote := "Ábyrgðaraðili: Einstaklingur, lögaðili, stjórnvald eða annar aðili sem ákveður einn eða í samvinnu við aðra tilgang og aðferðir við vinnslu persónuupplýsinga.",
      basis := .extracted },
    { kind := .definition, subs := [.almennt],
      who := "Lög nr. 90/2018", what := "skilgreining á samþykki",
      quote := "Samþykki: Óþvinguð, sértæk, upplýst og ótvíræð viljayfirlýsing hins skráða",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G4", some 7⟩, .read [
    { kind := .other, subs := [.almennt],
      who := "Lög nr. 90/2018 og reglugerðin", what := "efnislegt gildissvið: sjálfvirk vinnsla og vinnsla í skrár",
      quote := "Lög þessi og reglugerðin gilda um vinnslu persónuupplýsinga sem er sjálfvirk að hluta eða í heild",
      basis := .extracted },
    { kind := .exemption, subs := [.almennt],
      who := "Einstaklingar", what := "meðferð í einkaþágu fellur utan gildissviðs",
      quote := "Lög þessi og reglugerðin gilda ekki um meðferð einstaklings á persónuupplýsingum sem eingöngu varða einkahagi hans eða fjölskyldu hans",
      basis := .extracted },
    { kind := .exemption, subs := [.almennt],
      who := "Dómstólar", what := "vinnsla við meðferð dómsvalds fellur utan gildissviðs",
      quote := "Lög þessi og reglugerðin gilda ekki um vinnslu persónuupplýsinga sem fer fram þegar dómstólar fara með dómsvald sitt.",
      basis := .extracted },
    { kind := .exemption, subs := [.almennt],
      who := "Alþingi og stofnanir þess", what := "vinnsla í tengslum við störf Alþingis fellur utan gildissviðs",
      quote := "Lög þessi og reglugerðin gilda ekki um vinnslu persónuupplýsinga sem fram fer í tengslum við störf Alþingis og stofnana og rannsóknarnefnda þess.",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G5", some 15⟩, .read [
    { kind := .effect, subs := [.almennt],
      who := "Sérákvæði annarra laga", what := "ganga framar lögunum ef sett innan ramma reglugerðarinnar",
      quote := "Sérákvæði annarra laga um vinnslu persónuupplýsinga sem sett eru innan ramma reglugerðarinnar ganga framar ákvæðum laga þessara.",
      basis := .extracted },
    { kind := .effect, subs := [.almennt],
      who := "Upplýsingalög og stjórnsýslulög", what := "aðgangsréttur samkvæmt þeim helst óskertur",
      refs := [⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0037, "", none⟩],
      quote := "Lög þessi takmarka ekki þann rétt til aðgangs að gögnum sem mælt er fyrir um í upplýsingalögum og stjórnsýslulögum.",
      basis := .extracted },
    { kind := .effect, subs := [.innleidingarakvaedi],
      who := "Reglugerð (ESB) 2016/679", what := "gengur framar ákvæðum laganna",
      quote := "Ákvæði reglugerðarinnar ganga framar ákvæðum laga þessara.",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G6", some 19⟩, .read [
    { kind := .exemption, subs := [.almennt],
      who := "Fjölmiðlar, listamenn og rithöfundar",
      what := "víkja má frá lögunum og reglugerðinni til að samræma einkalífsvernd og tjáningarfrelsi",
      quote := "má víkja frá ákvæðum laga þessara og reglugerðarinnar í þágu fjölmiðlunar, lista eða bókmennta",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G7", some 22⟩, .read [
    { kind := .other, subs := [.almennt],
      who := "Ábyrgðaraðilar og vinnsluaðilar með staðfestu á Íslandi", what := "landfræðilegt gildissvið",
      quote := "Lög þessi og reglugerðin gilda um vinnslu persónuupplýsinga í tengslum við starfsemi ábyrgðaraðila eða vinnsluaðila með staðfestu hér á landi",
      basis := .extracted },
    { kind := .duty, subs := [.almennt],
      who := "Ábyrgðaraðili eða vinnsluaðili utan EES", what := "skal tilnefna fulltrúa innan EES eða EFTA",
      quote := "skal ábyrgðaraðili eða vinnsluaðili tilnefna fulltrúa sinn innan Evrópska efnahagssvæðisins",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G8", some 26⟩, .read [
    { kind := .duty, subs := [.almennt],
      who := "Ábyrgðaraðili", what := "skal gæta meginreglna um lögmæti, tilgang, lágmörkun, áreiðanleika, varðveislu og öryggi",
      quote := "Við vinnslu persónuupplýsinga skal allra eftirfarandi þátta gætt eftir því sem nánar er lýst í 5. gr. reglugerðarinnar",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G9", some 29⟩, .read [
    { kind := .permission, subs := [.almennt],
      who := "Ábyrgðaraðili", what := "vinnsla er heimil aðeins á grundvelli einhverrar af sex vinnsluheimildum",
      quote := "Vinnsla persónuupplýsinga er því aðeins heimil að einhver eftirfarandi þátta sé fyrir hendi",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G10", some 31⟩, .read [
    { kind := .duty, subs := [.almennt],
      who := "Ábyrgðaraðili", what := "skal geta sýnt fram á samþykki hins skráða",
      quote := "skal ábyrgðaraðilinn geta sýnt fram á að skráður einstaklingur hafi samþykkt vinnslu persónuupplýsinga sinna",
      basis := .extracted },
    { kind := .right, subs := [.almennt],
      who := "Skráður einstaklingur", what := "á rétt á að afturkalla samþykki hvenær sem er",
      quote := "Skráður einstaklingur á rétt á að draga samþykki sitt til baka hvenær sem er.",
      basis := .extracted },
    { kind := .effect, subs := [.almennt],
      who := "Börn í upplýsingasamfélaginu", what := "samþykki barns er aðeins gilt frá 13 ára aldri",
      quote := "telst vinnslan því aðeins lögmæt ef barnið hefur náð 13 ára aldri",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G11", some 37⟩, .read [
    { kind := .prohibition, subs := [.almennt],
      who := "Ábyrgðaraðili", what := "vinnsla viðkvæmra persónuupplýsinga er óheimil nema skilyrði 9. gr. og 11. gr. séu uppfyllt",
      refs := [⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G3", some 5⟩,
               ⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G9", some 29⟩],
      quote := "Vinnsla viðkvæmra persónuupplýsinga skv. 3. tölul. 3. gr. laga þessara er óheimil nema uppfyllt sé eitthvert af skilyrðum 9. gr. laga þessara",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G12", some 40⟩, .read [
    { kind := .prohibition, subs := [.almennt],
      who := "Stjórnvöld", what := "mega ekki vinna með upplýsingar um refsiverða háttsemi nema í þágu lögbundinna verkefna",
      quote := "Stjórnvöld mega ekki vinna með upplýsingar um refsiverða háttsemi nema það sé nauðsynlegt í þágu lögbundinna verkefna þeirra.",
      basis := .extracted },
    { kind := .prohibition, subs := [.almennt],
      who := "Einkaaðilar", what := "mega ekki vinna með upplýsingar um refsiverða háttsemi nema með samþykki eða vegna yfirgnæfandi lögmætra hagsmuna",
      quote := "Einkaaðilar mega ekki vinna með upplýsingar um refsiverða háttsemi nema hinn skráði hafi veitt til þess afdráttarlaust samþykki sitt",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G13", some 46⟩, .read [
    { kind := .permission, subs := [.almennt],
      who := "Ábyrgðaraðili", what := "notkun kennitölu er heimil í málefnalegum tilgangi og ef nauðsynleg",
      quote := "Notkun kennitölu er heimil eigi hún sér málefnalegan tilgang og sé nauðsynleg til að tryggja örugga persónugreiningu.",
      basis := .extracted },
    { kind := .power, subs := [.stjornvaldsakvordun],
      who := "Persónuvernd", what := "getur bannað eða fyrirskipað notkun kennitölu",
      quote := "Persónuvernd getur bannað eða fyrirskipað notkun kennitölu.",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G14", some 48⟩, .read [
    { kind := .duty, subs := [.almennt],
      who := "Sá sem viðhefur rafræna vöktun", what := "vöktun skal fara fram í málefnalegum tilgangi",
      quote := "Rafræn vöktun er ávallt háð því skilyrði að hún fari fram í málefnalegum tilgangi.",
      basis := .extracted },
    { kind := .duty, subs := [.almennt],
      who := "Sá sem viðhefur rafræna vöktun á vinnustað eða almannafæri", what := "skal gera glögglega viðvart um vöktunina og ábyrgðaraðila",
      quote := "skal með merki eða á annan áberandi hátt gera glögglega viðvart um þá vöktun og hver sé ábyrgðaraðili",
      basis := .extracted },
    { kind := .power, subs := [.reglugerdarheimild],
      who := "Persónuvernd", what := "setur reglur og gefur fyrirmæli um rafræna vöktun",
      quote := "Persónuvernd setur reglur og gefur fyrirmæli um rafræna vöktun",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G15", some 54⟩, .read [
    { kind := .duty, subs := [.stjornvaldsakvordun],
      who := "Fjárhagsupplýsingastofur", what := "starfsemin er bundin leyfi Persónuverndar",
      quote := "skal bundin leyfi Persónuverndar",
      basis := .extracted },
    { kind := .power, subs := [.reglugerdarheimild],
      who := "Ráðherra", what := "skal setja reglugerð um skilyrði fyrir vinnslu fjárhagsupplýsinga",
      quote := "Ráðherra skal setja reglugerð þar sem nánar er mælt fyrir um skilyrði fyrir vinnslu skv. 1. mgr.",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G16", some 57⟩, .read [
    { kind := .effect, subs := [.innleidingarakvaedi],
      who := "Ákvarðanir framkvæmdastjórnar ESB um fullnægjandi vernd", what := "gilda hér á landi í samræmi við ákvörðun sameiginlegu EES-nefndarinnar",
      quote := "Ákvarðanir framkvæmdastjórnarinnar um miðlun upplýsinga til þriðja lands eða alþjóðastofnunar skv. 45. gr. reglugerðarinnar gilda hér á landi í samræmi við ákvörðun sameiginlegu EES-nefndarinnar.",
      basis := .extracted },
    { kind := .duty, subs := [.almennt],
      who := "Ráðherra", what := "skal staðfesta ákvarðanirnar og birta auglýsingu í Stjórnartíðindum",
      quote := "Skal ráðherra staðfesta slíkar ákvarðanir og birta auglýsingu þar um í Stjórnartíðindum.",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G17", some 59⟩, .read [
    { kind := .duty, subs := [.almennt],
      who := "Ábyrgðaraðili", what := "skal tryggja gagnsæi upplýsinga og tilkynninga til hins skráða",
      quote := "Ábyrgðaraðili skal gera viðeigandi ráðstafanir til að tryggja gagnsæi upplýsinga",
      basis := .extracted },
    { kind := .right, subs := [.almennt],
      who := "Hinn skráði", what := "á rétt til upplýsinga um vinnslu og aðgangs að eigin persónuupplýsingum",
      quote := "Hinn skráði á rétt til upplýsinga um vinnslu",
      basis := .extracted },
    { kind := .exemption, subs := [.almennt],
      who := "Löggjafinn", what := "má með lögum takmarka réttindi skv. 13.–15. gr. reglugerðarinnar ef nauðsynlegt og hóflegt",
      quote := "Heimilt er með lögum að takmarka rétt sem veittur er með 13.–15. gr. reglugerðarinnar",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G18", some 67⟩, .read [
    { kind := .duty, subs := [.almennt],
      who := "Ábyrgðaraðili rannsókna, tölfræði eða skjalavistunar", what := "skal viðhafa viðeigandi verndarráðstafanir",
      quote := "skal vera háð viðeigandi ráðstöfunum, þar á meðal tæknilegum og skipulagslegum, til verndar réttindum og frelsi skráðra einstaklinga",
      basis := .extracted },
    { kind := .exemption, subs := [.almennt],
      who := "Vísinda-, sagnfræði- og tölfræðivinnsla", what := "tiltekin réttindi hins skráða gilda ekki",
      quote := "Ákvæði 15., 16., 18. og 21. gr. reglugerðarinnar um réttindi hins skráða gilda ekki þegar vinnsla persónuupplýsinga fer aðeins fram í þágu vísinda eða sagnfræði",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G19", some 72⟩, .read [
    { kind := .exemption, subs := [.almennt],
      who := "Stjórnvöld", what := "upplýsingaskylda gildir ekki við lögbundna miðlun milli stjórnvalda",
      quote := "Upplýsingaskyldan skv. 3. mgr. 13. gr. og 4. mgr. 14. gr. reglugerðarinnar gildir ekki þegar stjórnvald miðlar persónuupplýsingum til annars stjórnvalds",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G20", some 74⟩, .read [
    { kind := .right, subs := [.almennt],
      who := "Hinn skráði", what := "réttur til leiðréttingar",
      quote := "Hinn skráði á rétt á að fá óáreiðanlegar persónuupplýsingar um sig leiðréttar",
      basis := .extracted },
    { kind := .right, subs := [.almennt],
      who := "Hinn skráði", what := "réttur til eyðingar (réttur til að gleymast)",
      quote := "rétt til að ábyrgðaraðilinn eyði persónuupplýsingum um hann án ótilhlýðilegrar tafar (réttur til að gleymast)",
      basis := .extracted },
    { kind := .right, subs := [.almennt],
      who := "Hinn skráði", what := "réttur til að flytja eigin gögn",
      quote := "Skráður einstaklingur skal eiga rétt á að fá persónuupplýsingar um sig, sem hann hefur sjálfur látið ábyrgðaraðila í té, á skipulegu, algengu, tölvulesanlegu sniði",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G21", some 77⟩, .read [
    { kind := .right, subs := [.almennt],
      who := "Hinn skráði", what := "réttur til að andmæla vinnslu skv. e- eða f-lið 1. mgr. 6. gr. reglugerðarinnar",
      quote := "Hinum skráða er heimilt að andmæla vinnslu persónuupplýsinga um sig sem byggist á e- eða f-lið 1. mgr. 6. gr. reglugerðarinnar",
      basis := .extracted },
    { kind := .prohibition, subs := [.almennt],
      who := "Ábyrgðaraðili", what := "óheimil frekari vinnsla ef andmæli eiga rétt á sér",
      quote := "Eigi andmælin rétt á sér er ábyrgðaraðila óheimil frekari vinnsla umræddra upplýsinga.",
      basis := .extracted },
    { kind := .duty, subs := [.almennt],
      who := "Sendandi markpósts", what := "nafn ábyrgðaraðila skal koma fram á áberandi stað",
      quote := "Skylt er að nafn ábyrgðaraðila komi fram á áberandi stað á útsendum markpósti",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G22", some 85⟩, .read [
    { kind := .right, subs := [.almennt],
      who := "Skráður einstaklingur", what := "réttur til að sæta ekki ákvörðun sem byggist eingöngu á sjálfvirkri vinnslu",
      quote := "Skráður einstaklingur skal eiga rétt á því að ekki sé tekin ákvörðun eingöngu á grundvelli sjálfvirkrar gagnavinnslu",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G23", some 87⟩, .read [
    { kind := .duty, subs := [.almennt],
      who := "Ábyrgðaraðili", what := "skal gera viðeigandi tæknilegar og skipulagslegar ráðstafanir (ábyrgðarskylda)",
      quote := "Ábyrgðaraðili skal gera viðeigandi tæknilegar og skipulagslegar ráðstafanir sem taka mið af eðli, umfangi, samhengi og tilgangi vinnslunnar",
      basis := .extracted },
    { kind := .other, subs := [.almennt],
      who := "Sameiginlegir ábyrgðaraðilar", what := "skyldur fara eftir 26. gr. reglugerðarinnar",
      quote := "Þegar tveir eða fleiri eru sameiginlegir ábyrgðaraðilar fer um skyldur þeirra eftir 26. gr. reglugerðarinnar.",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G24", some 89⟩, .read [
    { kind := .duty, subs := [.almennt],
      who := "Ábyrgðaraðili", what := "innbyggð persónuvernd",
      quote := "fella nauðsynlegar verndarráðstafanir inn í vinnsluna",
      basis := .extracted },
    { kind := .duty, subs := [.almennt],
      who := "Ábyrgðaraðili", what := "sjálfgefin persónuvernd",
      quote := "til að tryggja að sjálfgefið sé að einungis þær persónuupplýsingar séu unnar sem nauðsynlegar eru vegna tilgangs vinnslunnar hverju sinni",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G25", some 92⟩, .read [
    { kind := .duty, subs := [.almennt],
      who := "Ábyrgðaraðili", what := "skal einungis nota vinnsluaðila sem veita nægilegar tryggingar",
      quote := "skal ábyrgðaraðili einungis leita til vinnsluaðila sem veita nægilegar tryggingar",
      basis := .extracted },
    { kind := .prohibition, subs := [.almennt],
      who := "Vinnsluaðili", what := "má ekki ráða undirvinnsluaðila án skriflegrar heimildar",
      quote := "Vinnsluaðili skal ekki ráða annan vinnsluaðila nema hafa til þess sértæka eða almenna skriflega heimild ábyrgðaraðila.",
      basis := .extracted },
    { kind := .duty, subs := [.almennt],
      who := "Ábyrgðaraðili og vinnsluaðili", what := "vinnsla skal byggjast á vinnslusamningi",
      quote := "Vinnsla af hálfu vinnsluaðila skal byggjast á samningi eða annarri réttargerð",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G26", some 96⟩, .read [
    { kind := .duty, subs := [.almennt],
      who := "Ábyrgðaraðili og vinnsluaðili", what := "skal halda skrá yfir vinnslustarfsemi",
      quote := "Sérhver ábyrgðaraðili og vinnsluaðili og, eftir atvikum, fulltrúi þeirra skal halda skrá yfir vinnslustarfsemi sína.",
      basis := .extracted },
    { kind := .exemption, subs := [.almennt],
      who := "Fyrirtæki og stofnanir með færri en 250 starfsmenn", what := "undanþegin skrárhaldi nema vinnsla sé áhættusöm, reglubundin eða viðkvæm",
      refs := [⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G11", some 37⟩,
               ⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G12", some 40⟩],
      quote := "Skyldur skv. 1. mgr. eiga ekki við um fyrirtæki eða stofnun sem hefur færri en 250 starfsmenn",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G27", some 99⟩, .read [
    { kind := .duty, subs := [.almennt],
      who := "Ábyrgðaraðili og vinnsluaðili", what := "skulu tryggja viðunandi öryggi persónuupplýsinga",
      quote := "Ábyrgðaraðili og vinnsluaðili skulu gera viðeigandi tæknilegar og skipulagslegar ráðstafanir til að tryggja viðunandi öryggi persónuupplýsinga",
      basis := .extracted },
    { kind := .duty, subs := [.almennt],
      who := "Ábyrgðaraðili", what := "skal tilkynna Persónuvernd um öryggisbrest innan 72 klst.",
      when_ := "eigi síðar en 72 klst. eftir að brestsins verður vart",
      quote := "eigi síðar en 72 klst. eftir að hann verður brestsins var, tilkynna um hann til Persónuverndar",
      basis := .extracted },
    { kind := .duty, subs := [.almennt],
      who := "Ábyrgðaraðili", what := "skal tilkynna hinum skráða um öryggisbrest sem leiðir af sér mikla áhættu",
      quote := "skal ábyrgðaraðili tilkynna skráðum einstaklingi um brestinn án ótilhlýðilegrar tafar",
      basis := .extracted }
  ]⟩
]

/-- V.–VIII. kafli (28.–54. gr.). -/
private def personuvernd_p1 : List NormItem := [
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G28", some 103⟩, .read [
    { kind := .duty, subs := [.almennt],
      who := "Ábyrgðaraðili og vinnsluaðili", what := "skulu hafa samvinnu við Persónuvernd að fenginni beiðni",
      quote := "skulu, að fenginni beiðni Persónuverndar, hafa samvinnu við stofnunina við framkvæmd verkefna hennar",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G29", some 105⟩, .read [
    { kind := .duty, subs := [.almennt],
      who := "Ábyrgðaraðili", what := "skal framkvæma mat á áhrifum á persónuvernd áður en áhættusöm vinnsla hefst",
      quote := "skal ábyrgðaraðili láta fara fram mat á áhrifum fyrirhugaðra vinnsluaðgerða á vernd persónuupplýsinga áður en vinnslan hefst",
      basis := .extracted },
    { kind := .duty, subs := [.almennt],
      who := "Persónuvernd", what := "birtir skrá yfir vinnsluaðgerðir sem krefjast mats á áhrifum",
      quote := "Persónuvernd birtir skrá yfir þær tegundir vinnsluaðgerða þar sem krafist er mats á áhrifum á persónuvernd skv. 1. mgr.",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G30", some 109⟩, .read [
    { kind := .duty, subs := [.almennt],
      who := "Ábyrgðaraðili", what := "skal hafa fyrirframsamráð við Persónuvernd ef mat sýnir mikla áhættu",
      quote := "skal hann hafa samráð við Persónuvernd áður en vinnslan hefst",
      basis := .extracted },
    { kind := .procedure, subs := [.stjornvaldsakvordun],
      who := "Persónuvernd", what := "skal veita skriflega ráðgjöf innan átta vikna og getur beitt valdheimildum 41.–43. gr.",
      when_ := "innan átta vikna, framlengjanlegt um sex vikur",
      refs := [⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G41", some 150⟩,
               ⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G42", some 155⟩,
               ⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G43", some 157⟩],
      quote := "skal stofnunin, innan átta vikna frá því að henni berst beiðni um samráð, veita ábyrgðaraðila og, eftir atvikum, vinnsluaðila skriflega ráðgjöf",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G31", some 112⟩, .read [
    { kind := .power, subs := [.stjornvaldsakvordun],
      who := "Persónuvernd", what := "getur gert vinnslu í þágu almannahagsmuna leyfisskylda",
      quote := "getur Persónuvernd ákveðið að vinnslan megi ekki hefjast fyrr en hún hefur verið athuguð af stofnuninni og samþykkt með útgáfu sérstakrar heimildar",
      basis := .extracted },
    { kind := .power, subs := [.reglugerdarheimild],
      who := "Persónuvernd", what := "setur reglur um leyfisskyldu",
      quote := "Persónuvernd setur reglur um leyfisskyldu skv. 1. mgr.",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G32", some 115⟩, .read [
    { kind := .power, subs := [.stjornvaldsakvordun],
      who := "Persónuvernd", what := "má aðeins veita leyfi ef líklegt er að ábyrgðaraðili fullnægi skyldum sínum",
      refs := [⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G31", some 112⟩],
      quote := "Ábyrgðaraðila má aðeins veita leyfi skv. 31. gr. laga þessara ef líklegt er að hann geti fullnægt skyldum sínum",
      basis := .extracted },
    { kind := .duty, subs := [.almennt],
      who := "Persónuvernd", what := "skal vega saman hagsmuni af vinnslu og hagsmuni hins skráða",
      quote := "skal Persónuvernd meta hvort hagsmunir sem mæla með vinnslunni vegi þyngra en hagsmunir hins skráða",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G33", some 118⟩, .read [
    { kind := .power, subs := [.stjornvaldsakvordun],
      who := "Persónuvernd", what := "skal binda leyfi nauðsynlegum skilyrðum (skilmálum)",
      refs := [⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G31", some 112⟩],
      quote := "skal Persónuvernd binda það þeim skilyrðum sem hún metur nauðsynleg hverju sinni",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G34", some 121⟩, .read [
    { kind := .other, subs := [.almennt],
      who := "Vísindarannsóknir á heilbrigðissviði", what := "leyfi fara eftir sérlögum um vísindarannsóknir á heilbrigðissviði",
      quote := "Um leyfi fyrir vísindarannsóknum á heilbrigðissviði fer samkvæmt lögum um vísindarannsóknir á heilbrigðissviði.",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G35", some 123⟩, .read [
    { kind := .duty, subs := [.almennt],
      who := "Ábyrgðaraðili og vinnsluaðili (m.a. öll stjórnvöld)", what := "skulu tilnefna persónuverndarfulltrúa",
      quote := "Ábyrgðaraðili og vinnsluaðili skulu tilnefna persónuverndarfulltrúa í sérhverju tilviki þar sem: 1. vinnsla er í höndum stjórnvalds",
      basis := .extracted },
    { kind := .permission, subs := [.almennt],
      who := "Fyrirtækjasamstæða", what := "má tilnefna einn sameiginlegan persónuverndarfulltrúa",
      quote := "Fyrirtækjasamstæðu er heimilt að tilnefna einn persónuverndarfulltrúa",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G36", some 127⟩, .read [
    { kind := .prohibition, subs := [.almennt],
      who := "Persónuverndarfulltrúi", what := "þagnarskylda um það sem leynt á að fara",
      refs := [⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0037, "", none⟩],
      quote := "Persónuverndarfulltrúa er óheimilt að segja frá nokkru því sem hann hefur fengið vitneskju um í starfi sínu og leynt á að fara.",
      basis := .extracted },
    { kind := .exemption, subs := [.almennt],
      who := "Persónuverndarfulltrúi", what := "þagnarskylda víkur við samþykki hins skráða eða starfsnauðsyn",
      quote := "Þagnarskylda gildir þó ekki hafi hinn skráði veitt samþykki sitt til þess að leynd sé aflétt",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G37", some 130⟩, .read [
    { kind := .power, subs := [.stjornvaldsakvordun],
      who := "Faggildingarsvið Hugverkastofunnar", what := "faggildir vottunaraðila að fenginni umsögn Persónuverndar",
      quote := "hefur heimild til að faggilda vottunaraðila sem gefur út vottun skv. 42. gr. reglugerðarinnar",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G38", some 133⟩, .read [
    { kind := .establishment, subs := [.almennt],
      who := "Persónuvernd", what := "sjálfstæð stofnun með sérstaka stjórn, óháð fyrirmælum",
      quote := "Persónuvernd er sjálfstæð stofnun með sérstaka stjórn. Hún tekur ekki við fyrirmælum frá stjórnvöldum eða öðrum aðilum.",
      basis := .extracted },
    { kind := .effect, subs := [.kaeruheimild],
      who := "Aðilar máls", what := "ákvörðunum verður ekki skotið til æðra stjórnvalds en bera má ágreining undir dómstóla",
      refs := [⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0037, "G26", some 83⟩],
      quote := "Ákvörðunum Persónuverndar samkvæmt lögum þessum verður ekki skotið til annarra stjórnvalda, en aðilum máls er heimilt að leggja ágreining sinn fyrir dómstóla með venjubundnum hætti.",
      basis := .extracted },
    { kind := .power, subs := [.almennt],
      who := "Ráðherra", what := "skipar fimm manna stjórn Persónuverndar til fimm ára",
      quote := "Ráðherra skipar fimm menn í stjórn Persónuverndar og jafnmarga til vara til fimm ára í senn.",
      basis := .extracted },
    { kind := .power, subs := [.stjornvaldssekt, .stjornvaldsakvordun],
      who := "Stjórn Persónuverndar", what := "tekur meiri háttar ákvarðanir, þ.m.t. um dagsektir og stjórnvaldssektir",
      quote := "Þá tekur stjórn meiri háttar efnislegar eða stefnumótandi ákvarðanir í málum sem stofnunin hefur til meðferðar, þar á meðal um álagningu dagsekta og stjórnvaldssekta.",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G39", some 142⟩, .read [
    { kind := .establishment, subs := [.almennt],
      who := "Persónuvernd", what := "er eftirlitsstjórnvald skv. VI. kafla reglugerðarinnar",
      quote := "Persónuvernd er eftirlitsstjórnvald skv. VI. kafla reglugerðarinnar",
      basis := .extracted },
    { kind := .right, subs := [.kaeruheimild],
      who := "Skráður einstaklingur eða fulltrúi hans", what := "réttur til að leggja fram kvörtun hjá Persónuvernd",
      quote := "Sérhver skráður einstaklingur eða fulltrúi hans hefur rétt til að leggja fram kvörtun hjá Persónuvernd",
      basis := .extracted },
    { kind := .power, subs := [.stjornvaldsakvordun],
      who := "Persónuvernd", what := "ákveður hvort kvörtun verði rannsökuð og úrskurðar um brot",
      quote := "Persónuvernd ákveður hvort kvörtun sem berst gefur nægar ástæður til rannsóknar og getur úrskurðað um hvort brot hefur átt sér stað.",
      basis := .extracted },
    { kind := .right, subs := [.kaeruheimild],
      who := "Aðilar máls", what := "ákvarðanir og málsmeðferð Persónuverndar má bera undir dómstóla",
      quote := "Ákvarðanir Persónuverndar, þ.m.t. ákvarðanir um að taka kvartanir ekki til rannsóknar að hluta til eða öllu leyti, og aðra málsmeðferð stofnunarinnar má bera undir dómstóla með venjubundnum hætti.",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G40", some 148⟩, .read [
    { kind := .power, subs := [.gjaldtokuheimild, .reglugerdarheimild],
      who := "Ráðherra", what := "getur sett gjaldskrá um eftirlitsgjald ábyrgðaraðila",
      quote := "Ráðherra getur sett gjaldskrá sem mælir fyrir um gjald sem ábyrgðaraðili skal greiða Persónuvernd",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G41", some 150⟩, .read [
    { kind := .power, subs := [.stjornvaldsakvordun],
      who := "Persónuvernd", what := "rannsóknarheimildir skv. 1. mgr. 58. gr. reglugerðarinnar (upplýsingar, úttektir, aðgangur)",
      quote := "Persónuvernd fer með valdheimildir skv. 1. mgr. 58. gr. reglugerðarinnar við eftirlitsstörf sín",
      basis := .extracted },
    { kind := .power, subs := [.stjornvaldsakvordun],
      who := "Persónuvernd", what := "getur falið lögreglustjóra að stöðva starfsemi og innsigla starfsstöð til bráðabirgða",
      quote := "er Persónuvernd heimilt að fela lögreglustjóra að stöðva til bráðabirgða starfsemi viðkomandi og innsigla starfsstöð hans þegar í stað",
      basis := .extracted },
    { kind := .effect, subs := [.almennt],
      who := "Persónuvernd", what := "þagnarskyldureglur takmarka ekki upplýsinga- og aðgangsrétt",
      quote := "Réttur Persónuverndar til að krefjast upplýsinga eða aðgangs að starfsstöðvum og tækjabúnaði verður ekki takmarkaður með vísan til reglna um þagnarskyldu.",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G42", some 155⟩, .read [
    { kind := .power, subs := [.stjornvaldsakvordun],
      who := "Persónuvernd", what := "getur mælt fyrir um ráðstafanir til úrbóta skv. 2. mgr. 58. gr. reglugerðarinnar",
      quote := "Persónuvernd getur mælt fyrir um ráðstafanir til úrbóta eftir því sem nánar segir í 2. mgr. 58. gr. reglugerðarinnar",
      basis := .extracted },
    { kind := .power, subs := [.stjornvaldsakvordun],
      who := "Persónuvernd", what := "getur takmarkað eða bannað vinnslu",
      quote := "6. takmarkað eða bannað vinnslu tímabundið eða til frambúðar",
      basis := .extracted },
    { kind := .power, subs := [.stjornvaldsakvordun],
      who := "Persónuvernd", what := "getur stöðvað gagnaflæði til þriðja lands",
      quote := "9. gefið fyrirmæli um tímabundna stöðvun gagnaflæðis til viðtakanda í þriðja landi eða til alþjóðastofnunar.",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G43", some 157⟩, .read [
    { kind := .power, subs := [.stjornvaldsakvordun],
      who := "Persónuvernd", what := "heimildir til leyfisveitinga og ráðgjafar",
      quote := "Persónuvernd hefur eftirtaldar heimildir tengdar leyfisveitingum og ráðgjöf",
      basis := .extracted },
    { kind := .power, subs := [.stjornvaldsakvordun],
      who := "Persónuvernd", what := "getur samþykkt bindandi fyrirtækjareglur",
      quote := "9. til að samþykkja bindandi fyrirtækjareglur skv. 47. gr. reglugerðarinnar.",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G44", some 159⟩, .read [
    { kind := .duty, subs := [.almennt],
      who := "Stjórnarmenn og starfsmenn Persónuverndar", what := "þagnarskylda skv. X. kafla stjórnsýslulaga",
      refs := [⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0037, "", none⟩],
      quote := "Á stjórnarmönnum og starfsmönnum Persónuverndar hvílir þagnarskylda skv. X. kafla stjórnsýslulaga.",
      basis := .extracted },
    { kind := .exemption, subs := [.almennt],
      who := "Persónuvernd", what := "má miðla upplýsingum til erlendra persónuverndarstofnana",
      quote := "Ákvæði um þagnarskyldu standa því ekki í vegi að Persónuvernd veiti erlendum persónuverndarstofnunum upplýsingar",
      basis := .extracted },
    { kind := .effect, subs := [.almennt],
      who := "Þagnarskyldir", what := "þagnarskylda helst eftir starfslok",
      quote := "Þagnarskylda skv. 1. og 3. mgr. helst þótt látið sé af starfi.",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G45", some 164⟩, .read [
    { kind := .penalty, subs := [.stjornvaldssekt, .stjornvaldsakvordun],
      who := "Persónuvernd", what := "getur lagt á dagsektir allt að 200.000 kr. á dag vegna fyrirmæla skv. 6., 7. og 9. tölul. 42. gr.",
      refs := [⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G42", some 155⟩,
               ⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G46", some 167⟩],
      quote := "Sektir geta numið allt að 200.000 kr. fyrir hvern dag sem líður eða byrjar að líða án þess að fyrirmælunum sé fylgt.",
      basis := .extracted },
    { kind := .effect, subs := [.kaeruheimild],
      who := "Aðili sem dagsektir beinast að", what := "dagsektir falla ekki á meðan mál er fyrir dómstólum",
      quote := "Ef ákvörðun Persónuverndar um dagsektir er skotið til dómstóla byrja dagsektir ekki að falla á fyrr en dómur er endanlegur.",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G46", some 167⟩, .read [
    { kind := .penalty, subs := [.stjornvaldssekt],
      who := "Persónuvernd", what := "getur lagt stjórnvaldssektir á ábyrgðaraðila og vinnsluaðila",
      quote := "Persónuvernd getur lagt stjórnvaldssektir á hvern þann ábyrgðaraðila eða vinnsluaðila",
      basis := .extracted },
    { kind := .penalty, subs := [.stjornvaldssekt],
      who := "Persónuvernd", what := "hámark 2,4 milljarðar kr. eða 4% af árlegri heildarveltu fyrir alvarlegri brot",
      quote := "Stjórnvaldssektir geta numið frá 100 þús. kr. til 2,4 milljarða kr.",
      basis := .extracted },
    { kind := .penalty, subs := [.stjornvaldssekt],
      who := "Einstaklingar, lögaðilar og stjórnvöld", what := "geta sætt stjórnvaldssektum",
      quote := "Heimilt er að leggja sektir á einstaklinga og lögaðila, þar á meðal stjórnvöld og stofnanir sem falla undir gildissvið stjórnsýslulaga.",
      basis := .extracted },
    { kind := .effect, subs := [.stjornvaldssekt],
      who := "Persónuvernd", what := "hlutlæg ábyrgð: sektir óháðar ásetningi eða gáleysi",
      quote := "Stjórnvaldssektum verður beitt óháð því hvort lögbrot eru framin af ásetningi eða gáleysi.",
      basis := .extracted },
    { kind := .procedure, subs := [.stjornvaldssekt],
      who := "Persónuvernd", what := "sektarheimild fyrnist á fimm árum",
      quote := "Heimild Persónuverndar til að leggja á stjórnvaldssektir samkvæmt lögum þessum fellur niður þegar fimm ár eru liðin frá því að háttsemi lauk.",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G47", some 175⟩, .read [
    { kind := .procedure, subs := [.stjornvaldssekt],
      who := "Persónuvernd", what := "skal taka tillit til tilgreindra atriða við ákvörðun sektar og fjárhæðar",
      quote := "Þegar ákveðið er hvort beita skuli stjórnvaldssekt og fjárhæð sektarinnar er ákveðin í hverju tilviki skal taka tilhlýðilegt tillit til eftirfarandi",
      basis := .extracted },
    { kind := .procedure, subs := [.stjornvaldssekt],
      who := "Persónuvernd", what := "heildarsekt fer ekki yfir hámark alvarlegasta brotsins",
      quote := "skal heildarfjárhæð sektarinnar ekki vera hærri en fjárhæðin sem er tilgreind fyrir alvarlegasta brotið",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G48", some 178⟩, .read [
    { kind := .penalty, subs := [.refsiakvaedi],
      who := "Einstaklingur", what := "stórfellt brot varðar fangelsi allt að þremur árum",
      quote := "Ef brot einstaklings er stórfellt getur það varðað fangelsi allt að þremur árum.",
      basis := .extracted },
    { kind := .penalty, subs := [.refsiakvaedi],
      who := "Einstaklingur", what := "brot á þagnarskyldu skv. 36. og 44. gr. varðar sektum eða fangelsi allt að einu ári",
      refs := [⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G36", some 127⟩,
               ⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G44", some 159⟩],
      quote := "Brot einstaklings á þagnarskyldu skv. 36. og 44. gr. laga þessara varðar sektum eða fangelsi allt að einu ári.",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G49", some 183⟩, .read [
    { kind := .power, subs := [.stjornvaldsakvordun],
      who := "Persónuvernd", what := "metur hvort brot skv. 48. gr. skuli kært til lögreglu",
      refs := [⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G48", some 178⟩],
      quote := "Persónuvernd metur hvort meint brot einstaklings skv. 48. gr. laga þessara skuli kært til lögreglu",
      basis := .extracted },
    { kind := .exemption, subs := [.almennt],
      who := "Persónuvernd", what := "IV.–VII. kafli stjórnsýslulaga gildir ekki um ákvörðun um kæru til lögreglu",
      refs := [⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0037, "", none⟩],
      quote := "Ákvæði IV.–VII. kafla stjórnsýslulaga gilda ekki um ákvörðun Persónuverndar um að kæra mál til lögreglu.",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G50", some 188⟩, .read [
    { kind := .right, subs := [.almennt],
      who := "Grunaður einstaklingur", what := "réttur til að fella ekki á sig sök",
      quote := "hefur maður sem rökstuddur grunur leikur á að hafi gerst sekur um brot á lögunum rétt til að neita að svara spurningum eða afhenda gögn eða muni",
      basis := .extracted },
    { kind := .duty, subs := [.almennt],
      who := "Persónuvernd", what := "skal leiðbeina hinum grunaða um réttinn",
      quote := "Persónuvernd skal leiðbeina hinum grunaða um þennan rétt.",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G51", some 190⟩, .read [
    { kind := .duty, subs := [.almennt],
      who := "Ábyrgðaraðili eða vinnsluaðili", what := "skal bæta hinum skráða fjárhagslegt tjón af ólögmætri vinnslu",
      quote := "skal hann bæta hinum skráða það fjárhagslega tjón sem sá síðarnefndi hefur orðið fyrir af þeim völdum",
      basis := .extracted },
    { kind := .exemption, subs := [.almennt],
      who := "Ábyrgðaraðili eða vinnsluaðili", what := "laus undan bótaábyrgð ef sannað er að tjón verði hvorki rakið til mistaka né vanrækslu",
      quote := "Ábyrgðaraðila eða vinnsluaðila verður þó ekki gert að bæta tjón sem hann sannar að hvorki verður rakið til mistaka né vanrækslu af hans hálfu.",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G52", some 193⟩, .read [
    { kind := .power, subs := [.reglugerdarheimild],
      who := "Ráðherra", what := "getur sett reglugerð um vinnslu og öryggisráðstafanir í tiltekinni starfsemi",
      quote := "Með reglugerð má mæla fyrir um vinnslu persónuupplýsinga og öryggisráðstafanir í tiltekinni starfsemi eða hjá einstökum starfsstéttum.",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G53", some 195⟩, .read [
    { kind := .effect, subs := [.gildistaka],
      who := "Lög nr. 90/2018", what := "öðlast gildi 15. júlí 2018",
      when_ := "2018-07-15",
      quote := "Lög þessi öðlast gildi 15. júlí 2018.",
      basis := .extracted }
  ]⟩,
  ⟨⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G54", some 197⟩,
    .noNorm "Breytingar á öðrum lögum; efnið er fellt út í Lagasafni (`…`)."⟩
]

def personuverndCoverage : Coverage :=
  { act := IsLaw.Generated.Laws.S15.act_IS_A_2018_0090,
    worded := [some 0, some 3, some 5, some 7, some 15, some 19, some 22, some 26, some 29,
               some 31, some 37, some 40, some 46, some 48, some 54, some 57, some 59, some 67,
               some 72, some 74, some 77, some 85, some 87, some 89, some 92, some 96, some 99,
               some 103, some 105, some 109, some 112, some 115, some 118, some 121, some 123,
               some 127, some 130, some 133, some 142, some 148, some 150, some 155, some 157,
               some 159, some 164, some 167, some 175, some 178, some 183, some 188, some 190,
               some 193, some 195, some 197],
    items := List.flatten [personuvernd_p0, personuvernd_p1] }

def personuverndLinks : List HierarchyEdge := [
  { id := "stjskr-71--pv-1",
    kind := .constitutionalConstraint,
    upper := ⟨IsLaw.Generated.Laws.S01.act_IS_A_1944_0033, "G71", some 179⟩,
    lower := ⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G1", some 0⟩,
    upperQuote := "Allir skulu njóta friðhelgi einkalífs, heimilis og fjölskyldu.",
    lowerQuote := "Markmið laga þessara er að stuðla að því að með persónuupplýsingar sé farið í samræmi við grundvallarsjónarmið og reglur um persónuvernd og friðhelgi einkalífs",
    rationale := "Lög nr. 90/2018 útfæra stjórnarskrárvarinn rétt til friðhelgi einkalífs samkvæmt 71. gr. stjórnarskrárinnar; ákvæði þeirra ber að skýra innan þeirra marka og þau mega ekki veita lakari vernd en stjórnarskráin.",
    basis := .extracted },
  { id := "stjskr-71-3--pv-17",
    kind := .constitutionalConstraint,
    upper := ⟨IsLaw.Generated.Laws.S01.act_IS_A_1944_0033, "G71", some 179⟩,
    lower := ⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G17", some 59⟩,
    upperQuote := "Þrátt fyrir ákvæði 1. mgr. má með sérstakri lagaheimild takmarka á annan hátt friðhelgi einkalífs, heimilis eða fjölskyldu ef brýna nauðsyn ber til vegna réttinda annarra.",
    lowerQuote := "Heimilt er með lögum að takmarka rétt sem veittur er með 13.–15. gr. reglugerðarinnar virði slík takmörkun eðli grundvallarréttinda og mannfrelsis",
    rationale := "Takmarkanir á réttindum skráðra einstaklinga krefjast lagastoðar og nauðsynjar, í samræmi við kröfur 3. mgr. 71. gr. stjórnarskrárinnar um lagaheimild og nauðsyn.",
    basis := .extracted },
  { id := "stjskr-73--pv-6",
    kind := .constitutionalConstraint,
    upper := ⟨IsLaw.Generated.Laws.S01.act_IS_A_1944_0033, "G73", some 186⟩,
    lower := ⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G6", some 19⟩,
    upperQuote := "Tjáningarfrelsi má aðeins setja skorður með lögum",
    lowerQuote := "Að því marki sem það er nauðsynlegt til að samræma sjónarmið um rétt til einkalífs annars vegar og tjáningarfrelsis hins vegar",
    rationale := "Undanþágan vegna fréttamennsku og lista vegur friðhelgi einkalífs samkvæmt 71. gr. á móti tjáningarfrelsi samkvæmt 73. gr., svo að reglur um persónuvernd feli ekki í sér takmörkun á tjáningarfrelsi sem fer í bága við stjórnarskrána.",
    basis := .extracted },
  { id := "stjskr-69--pv-48",
    kind := .constitutionalConstraint,
    upper := ⟨IsLaw.Generated.Laws.S01.act_IS_A_1944_0033, "G69", some 173⟩,
    lower := ⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G48", some 178⟩,
    upperQuote := "Engum verður gert að sæta refsingu nema hann hafi gerst sekur um háttsemi sem var refsiverð samkvæmt lögum á þeim tíma þegar hún átti sér stað",
    lowerQuote := "Ef brot einstaklings er stórfellt getur það varðað fangelsi allt að þremur árum.",
    rationale := "Refsingar samkvæmt 48. gr. lúta kröfu 69. gr. stjórnarskrárinnar um skýra refsiheimild í lögum (nullum crimen, nulla poena sine lege).",
    basis := .extracted },
  { id := "stjskr-70--pv-50",
    kind := .constitutionalConstraint,
    upper := ⟨IsLaw.Generated.Laws.S01.act_IS_A_1944_0033, "G70", some 176⟩,
    lower := ⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G50", some 188⟩,
    upperQuote := "Hver sá sem er borinn sökum um refsiverða háttsemi skal talinn saklaus þar til sekt hans hefur verið sönnuð.",
    lowerQuote := "hefur maður sem rökstuddur grunur leikur á að hafi gerst sekur um brot á lögunum rétt til að neita að svara spurningum eða afhenda gögn eða muni",
    rationale := "Réttur manns til að fella ekki á sig sök í málum um stjórnvaldssektir, sem eru refsikennd, útfærir kröfur 70. gr. stjórnarskrárinnar um réttláta málsmeðferð og um að hver maður skuli talinn saklaus uns sekt hans hefur verið sönnuð.",
    basis := .extracted },
  { id := "ees-2--pv-2",
    kind := .internationalBridge,
    upper := ⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0002, "G2", some 2⟩,
    lower := ⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G2", some 3⟩,
    upperQuote := "Meginmál EES-samningsins skal hafa lagagildi hér á landi.",
    lowerQuote := "eins og hún er tekin upp í samninginn um Evrópska efnahagssvæðið skulu hafa lagagildi hér á landi",
    rationale := "Almenna persónuverndarreglugerðin, sem tekin var upp í EES-samninginn með ákvörðun sameiginlegu EES-nefndarinnar, öðlast lagagildi hér á landi aðeins með beinni lögfestingu, með sama hætti og samkvæmt lögum nr. 2/1993.",
    basis := .extracted },
  { id := "ees-3--pv-5",
    kind := .internationalBridge,
    upper := ⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0002, "G3", some 19⟩,
    lower := ⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G5", some 15⟩,
    upperQuote := "Skýra skal lög og reglur, að svo miklu leyti sem við á, til samræmis við EES-samninginn og þær reglur sem á honum byggja.",
    lowerQuote := "Ákvæði reglugerðarinnar ganga framar ákvæðum laga þessara.",
    rationale := "Reglan um EES-samræmda lögskýringu (bókun 35) er styrkt með beinu lagaákvæði um forgang lögfestrar persónuverndarreglugerðar gagnvart innlendum ákvæðum laga nr. 90/2018.",
    basis := .extracted },
  { id := "mse-1--pv-17",
    kind := .internationalBridge,
    upper := ⟨IsLaw.Generated.Laws.S08.act_IS_A_1994_0062, "G1", some 0⟩,
    lower := ⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G17", some 59⟩,
    upperQuote := "Mannréttindasáttmáli Evrópu hefur lagagildi á Íslandi",
    lowerQuote := "teljist nauðsynleg og hófleg ráðstöfun í lýðræðisþjóðfélagi",
    rationale := "Mælikvarðinn „nauðsynlegt í lýðræðisþjóðfélagi“ fyrir takmörkun á réttindum skráðra einstaklinga fylgir 2. mgr. 8. gr. mannréttindasáttmála Evrópu, sem veitt var lagagildi með lögum nr. 62/1994.",
    basis := .extracted },
  { id := "ssl-1--pv-39",
    kind := .statutoryCrossLink,
    upper := ⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0037, "G1", some 0⟩,
    lower := ⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G39", some 142⟩,
    upperQuote := "Lögin gilda þegar stjórnvöld, þar á meðal stjórnsýslunefndir, taka ákvarðanir um rétt eða skyldu manna.",
    lowerQuote := "Persónuvernd ákveður hvort kvörtun sem berst gefur nægar ástæður til rannsóknar og getur úrskurðað um hvort brot hefur átt sér stað.",
    rationale := "Úrskurðir Persónuverndar í kvörtunarmálum eru stjórnvaldsákvarðanir og um þá gilda því stjórnsýslulög (rannsóknarregla, meðalhófsregla, andmælaréttur og rökstuðningur).",
    basis := .extracted },
  { id := "ssl-26--pv-38",
    kind := .statutoryCrossLink,
    upper := ⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0037, "G26", some 83⟩,
    lower := ⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G38", some 133⟩,
    upperQuote := "Aðila máls er heimilt að kæra stjórnvaldsákvörðun til æðra stjórnvalds til þess að fá hana fellda úr gildi eða henni breytt nema annað leiði af lögum eða venju.",
    lowerQuote := "Ákvörðunum Persónuverndar samkvæmt lögum þessum verður ekki skotið til annarra stjórnvalda",
    rationale := "Sérregla (lex specialis): almennri kæruheimild 26. gr. stjórnsýslulaga er vikið til hliðar („nema annað leiði af lögum“) þegar í hlut á sjálfstætt eftirlitsstjórnvald; endurskoðun er í höndum dómstóla.",
    basis := .extracted },
  { id := "ssl-1--pv-44",
    kind := .statutoryCrossLink,
    upper := ⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0037, "G1", some 0⟩,
    lower := ⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G44", some 159⟩,
    upperQuote := "Þá gilda ákvæði X. kafla um tjáningarfrelsi, þagnarskyldu o.fl. um alla stjórnsýslu sem fram fer á vegum ríkis og sveitarfélaga.",
    lowerQuote := "Á stjórnarmönnum og starfsmönnum Persónuverndar hvílir þagnarskylda skv. X. kafla stjórnsýslulaga.",
    rationale := "Þagnarskylda stjórnar og starfsmanna Persónuverndar er hin almenna þagnarskylda samkvæmt X. kafla stjórnsýslulaga, sem beinlínis er vísað til.",
    basis := .extracted },
  { id := "ssl-1--pv-49",
    kind := .statutoryCrossLink,
    upper := ⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0037, "G1", some 0⟩,
    lower := ⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G49", some 183⟩,
    upperQuote := "Lögin gilda þegar stjórnvöld, þar á meðal stjórnsýslunefndir, taka ákvarðanir um rétt eða skyldu manna.",
    lowerQuote := "Ákvæði IV.–VII. kafla stjórnsýslulaga gilda ekki um ákvörðun Persónuverndar um að kæra mál til lögreglu.",
    rationale := "Bein undantekning sem staðfestir meginregluna: stjórnsýslulög gilda almennt um Persónuvernd, að undanskildum IV.–VII. kafla þeirra um ákvörðun um að vísa máli til lögreglu.",
    basis := .extracted },
  { id := "ssl-12--pv-47",
    kind := .statutoryCrossLink,
    upper := ⟨IsLaw.Generated.Laws.S07.act_IS_A_1993_0037, "G12", some 36⟩,
    lower := ⟨IsLaw.Generated.Laws.S15.act_IS_A_2018_0090, "G47", some 175⟩,
    upperQuote := "Stjórnvald skal því aðeins taka íþyngjandi ákvörðun þegar lögmætu markmiði, sem að er stefnt, verður ekki náð með öðru og vægara móti.",
    lowerQuote := "Þegar ákveðið er hvort beita skuli stjórnvaldssekt og fjárhæð sektarinnar er ákveðin í hverju tilviki skal taka tilhlýðilegt tillit til eftirfarandi",
    rationale := "Viðmið 47. gr. um ákvörðun sekta útfæra meðalhófsreglu 12. gr. stjórnsýslulaga að því er varðar stjórnvaldssektir.",
    basis := .extracted }
]

def personuverndModule : CoreLawModule :=
  { name := "Lög um persónuvernd og vinnslu persónuupplýsinga nr. 90/2018",
    act := IsLaw.Generated.Laws.S15.act_IS_A_2018_0090,
    coverage := personuverndCoverage,
    links := personuverndLinks }

/-! ## Útflutningur og kjarnavottorð -/

def rightsAndEeaModules : List CoreLawModule := [eesLogModule, mseLogModule, personuverndModule]

theorem rightsAndEea_all_ok : rightsAndEeaModules.all CoreLawModule.ok = true := by decide +kernel

/-- 5 + 3 + 54 = 62 greinar, hver með skýra ráðstöfun. -/
theorem rightsAndEea_article_counts :
    rightsAndEeaModules.map CoreLawModule.accountedCount = [5, 3, 54] := by decide +kernel

end IsLaw.Norms.RightsAndEea
