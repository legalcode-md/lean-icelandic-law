import IsLaw.Kernel.Basic
import IsLaw.Kernel.Epistemic
import IsLaw.Kernel.Norm
import IsLaw.Kernel.Hierarchy
import IsLaw.Generated.Laws.S01

/-!
# IsLaw.Norms.Stjornarskra — Stjórnarskrá lýðveldisins Íslands, nr. 33/1944

Full formfærsla stjórnarskrár lýðveldisins Íslands á greinastigi í festu skyndimyndinni af Lagasafni:

1. `coverage` gerir grein fyrir öllum 81 grein (`1.–81. gr.`) `IS.A.1944.0033`:
   sérhver grein í gildi ber 1–3 túlkanir reglna í skilningi Hohfelds, `Norm`, þar sem `quote` er tekinn orðrétt
   úr texta greinarinnar, og brottfallin `80. gr.` (úrfelld `…`) er skráð sem `noNorm`.
2. `constAnchors` festir stoðir stjórnarskrárinnar (lýðveldi, þrígreiningu ríkisvalds,
   undirritun og birtingu laga, bráðabirgðalög, lögmæti skattlagningar, sjálfstæði dómstóla,
   mannréttindakafla, sjálfstjórn sveitarfélaga, breytingar á stjórnarskrá) við `Loc` í gildi.
3. `stjornarskraModule` tengir þekjuna við innri tengsl stjórnarskrárinnar
   (`40. ↔ 77. gr.`, `2. ↔ 61. gr.`, `27. ↔ 28. gr.`, ...).

Það sem kjarninn sannreynir (`decide +kernel`): sérhver `Loc` er til við skráðan vísi, sérhvert akkeri
og endapunktur tengsla er í gildi, sérhver tilvitnun reglu er ekki tóm, og gerð er grein fyrir yfirlýstum
lista greina með texta að fullu. Kjarninn ber tilvitnanir ekki saman við texta greinanna. Lagatúlkanirnar sjálfar eru túlkanir merktar `Basis.extracted`, ekki
lagaleg merking sönnuð í kjarnanum.
-/

namespace IsLaw.Norms.Stjornarskra
open IsLaw

/-- Stjórnarskrá lýðveldisins Íslands, nr. 33/1944 (skyndimynd Lagasafns). -/
abbrev act : Act := IsLaw.Generated.Laws.S01.act_IS_A_1944_0033

/-! ## Staðsetningar greina (`loc_G<n>`), ein fyrir hverja grein í röð skyndimyndarinnar -/

/-- 1. gr. (í gildi) -/
def loc_G1 : Loc := ⟨act, "G1", some 0⟩
/-- 2. gr. (í gildi) -/
def loc_G2 : Loc := ⟨act, "G2", some 2⟩
/-- 3. gr. (í gildi) -/
def loc_G3 : Loc := ⟨act, "G3", some 4⟩
/-- 4. gr. (í gildi) -/
def loc_G4 : Loc := ⟨act, "G4", some 6⟩
/-- 5. gr. (í gildi) -/
def loc_G5 : Loc := ⟨act, "G5", some 8⟩
/-- 6. gr. (í gildi) -/
def loc_G6 : Loc := ⟨act, "G6", some 11⟩
/-- 7. gr. (í gildi) -/
def loc_G7 : Loc := ⟨act, "G7", some 13⟩
/-- 8. gr. (í gildi) -/
def loc_G8 : Loc := ⟨act, "G8", some 15⟩
/-- 9. gr. (í gildi) -/
def loc_G9 : Loc := ⟨act, "G9", some 17⟩
/-- 10. gr. (í gildi) -/
def loc_G10 : Loc := ⟨act, "G10", some 20⟩
/-- 11. gr. (í gildi) -/
def loc_G11 : Loc := ⟨act, "G11", some 22⟩
/-- 12. gr. (í gildi) -/
def loc_G12 : Loc := ⟨act, "G12", some 27⟩
/-- 13. gr. (í gildi) -/
def loc_G13 : Loc := ⟨act, "G13", some 29⟩
/-- 14. gr. (í gildi) -/
def loc_G14 : Loc := ⟨act, "G14", some 32⟩
/-- 15. gr. (í gildi) -/
def loc_G15 : Loc := ⟨act, "G15", some 34⟩
/-- 16. gr. (í gildi) -/
def loc_G16 : Loc := ⟨act, "G16", some 36⟩
/-- 17. gr. (í gildi) -/
def loc_G17 : Loc := ⟨act, "G17", some 39⟩
/-- 18. gr. (í gildi) -/
def loc_G18 : Loc := ⟨act, "G18", some 41⟩
/-- 19. gr. (í gildi) -/
def loc_G19 : Loc := ⟨act, "G19", some 43⟩
/-- 20. gr. (í gildi) -/
def loc_G20 : Loc := ⟨act, "G20", some 45⟩
/-- 21. gr. (í gildi) -/
def loc_G21 : Loc := ⟨act, "G21", some 51⟩
/-- 22. gr. (í gildi) -/
def loc_G22 : Loc := ⟨act, "G22", some 53⟩
/-- 23. gr. (í gildi) -/
def loc_G23 : Loc := ⟨act, "G23", some 55⟩
/-- 24. gr. (í gildi) -/
def loc_G24 : Loc := ⟨act, "G24", some 58⟩
/-- 25. gr. (í gildi) -/
def loc_G25 : Loc := ⟨act, "G25", some 60⟩
/-- 26. gr. (í gildi) -/
def loc_G26 : Loc := ⟨act, "G26", some 62⟩
/-- 27. gr. (í gildi) -/
def loc_G27 : Loc := ⟨act, "G27", some 64⟩
/-- 28. gr. (í gildi) -/
def loc_G28 : Loc := ⟨act, "G28", some 66⟩
/-- 29. gr. (í gildi) -/
def loc_G29 : Loc := ⟨act, "G29", some 70⟩
/-- 30. gr. (í gildi) -/
def loc_G30 : Loc := ⟨act, "G30", some 72⟩
/-- 31. gr. (í gildi) -/
def loc_G31 : Loc := ⟨act, "G31", some 74⟩
/-- 32. gr. (í gildi) -/
def loc_G32 : Loc := ⟨act, "G32", some 81⟩
/-- 33. gr. (í gildi) -/
def loc_G33 : Loc := ⟨act, "G33", some 83⟩
/-- 34. gr. (í gildi) -/
def loc_G34 : Loc := ⟨act, "G34", some 86⟩
/-- 35. gr. (í gildi) -/
def loc_G35 : Loc := ⟨act, "G35", some 89⟩
/-- 36. gr. (í gildi) -/
def loc_G36 : Loc := ⟨act, "G36", some 92⟩
/-- 37. gr. (í gildi) -/
def loc_G37 : Loc := ⟨act, "G37", some 94⟩
/-- 38. gr. (í gildi) -/
def loc_G38 : Loc := ⟨act, "G38", some 96⟩
/-- 39. gr. (í gildi) -/
def loc_G39 : Loc := ⟨act, "G39", some 98⟩
/-- 40. gr. (í gildi) -/
def loc_G40 : Loc := ⟨act, "G40", some 100⟩
/-- 41. gr. (í gildi) -/
def loc_G41 : Loc := ⟨act, "G41", some 102⟩
/-- 42. gr. (í gildi) -/
def loc_G42 : Loc := ⟨act, "G42", some 104⟩
/-- 43. gr. (í gildi) -/
def loc_G43 : Loc := ⟨act, "G43", some 107⟩
/-- 44. gr. (í gildi) -/
def loc_G44 : Loc := ⟨act, "G44", some 109⟩
/-- 45. gr. (í gildi) -/
def loc_G45 : Loc := ⟨act, "G45", some 111⟩
/-- 46. gr. (í gildi) -/
def loc_G46 : Loc := ⟨act, "G46", some 113⟩
/-- 47. gr. (í gildi) -/
def loc_G47 : Loc := ⟨act, "G47", some 115⟩
/-- 48. gr. (í gildi) -/
def loc_G48 : Loc := ⟨act, "G48", some 117⟩
/-- 49. gr. (í gildi) -/
def loc_G49 : Loc := ⟨act, "G49", some 120⟩
/-- 50. gr. (í gildi) -/
def loc_G50 : Loc := ⟨act, "G50", some 123⟩
/-- 51. gr. (í gildi) -/
def loc_G51 : Loc := ⟨act, "G51", some 125⟩
/-- 52. gr. (í gildi) -/
def loc_G52 : Loc := ⟨act, "G52", some 127⟩
/-- 53. gr. (í gildi) -/
def loc_G53 : Loc := ⟨act, "G53", some 129⟩
/-- 54. gr. (í gildi) -/
def loc_G54 : Loc := ⟨act, "G54", some 131⟩
/-- 55. gr. (í gildi) -/
def loc_G55 : Loc := ⟨act, "G55", some 133⟩
/-- 56. gr. (í gildi) -/
def loc_G56 : Loc := ⟨act, "G56", some 135⟩
/-- 57. gr. (í gildi) -/
def loc_G57 : Loc := ⟨act, "G57", some 137⟩
/-- 58. gr. (í gildi) -/
def loc_G58 : Loc := ⟨act, "G58", some 139⟩
/-- 59. gr. (í gildi) -/
def loc_G59 : Loc := ⟨act, "G59", some 141⟩
/-- 60. gr. (í gildi) -/
def loc_G60 : Loc := ⟨act, "G60", some 143⟩
/-- 61. gr. (í gildi) -/
def loc_G61 : Loc := ⟨act, "G61", some 145⟩
/-- 62. gr. (í gildi) -/
def loc_G62 : Loc := ⟨act, "G62", some 147⟩
/-- 63. gr. (í gildi) -/
def loc_G63 : Loc := ⟨act, "G63", some 150⟩
/-- 64. gr. (í gildi) -/
def loc_G64 : Loc := ⟨act, "G64", some 152⟩
/-- 65. gr. (í gildi) -/
def loc_G65 : Loc := ⟨act, "G65", some 156⟩
/-- 66. gr. (í gildi) -/
def loc_G66 : Loc := ⟨act, "G66", some 159⟩
/-- 67. gr. (í gildi) -/
def loc_G67 : Loc := ⟨act, "G67", some 164⟩
/-- 68. gr. (í gildi) -/
def loc_G68 : Loc := ⟨act, "G68", some 170⟩
/-- 69. gr. (í gildi) -/
def loc_G69 : Loc := ⟨act, "G69", some 173⟩
/-- 70. gr. (í gildi) -/
def loc_G70 : Loc := ⟨act, "G70", some 176⟩
/-- 71. gr. (í gildi) -/
def loc_G71 : Loc := ⟨act, "G71", some 179⟩
/-- 72. gr. (í gildi) -/
def loc_G72 : Loc := ⟨act, "G72", some 183⟩
/-- 73. gr. (í gildi) -/
def loc_G73 : Loc := ⟨act, "G73", some 186⟩
/-- 74. gr. (í gildi) -/
def loc_G74 : Loc := ⟨act, "G74", some 190⟩
/-- 75. gr. (í gildi) -/
def loc_G75 : Loc := ⟨act, "G75", some 194⟩
/-- 76. gr. (í gildi) -/
def loc_G76 : Loc := ⟨act, "G76", some 197⟩
/-- 77. gr. (í gildi) -/
def loc_G77 : Loc := ⟨act, "G77", some 201⟩
/-- 78. gr. (í gildi) -/
def loc_G78 : Loc := ⟨act, "G78", some 204⟩
/-- 79. gr. (í gildi) -/
def loc_G79 : Loc := ⟨act, "G79", some 207⟩
/-- 80. gr. (brottfallin) -/
def loc_G80 : Loc := ⟨act, "G80", some 210⟩
/-- 81. gr. (í gildi) -/
def loc_G81 : Loc := ⟨act, "G81", some 211⟩

/-! ## Þekja: túlkanir reglna fyrir allar 81 grein -/

private def items_p0 : List NormItem := [
  ⟨loc_G1, .read [
      { kind := .establishment,
        subs := [.almennt],
        who := "Ísland",
        what := "er lýðveldi með þingbundinni stjórn",
        quote := "Ísland er lýðveldi með þingbundinni stjórn." }
    ]⟩,
  ⟨loc_G2, .read [
      { kind := .power,
        subs := [.almennt],
        who := "Alþingi og forseti Íslands",
        what := "fara saman með löggjafarvaldið",
        quote := "Alþingi og forseti Íslands fara saman með löggjafarvaldið." },
      { kind := .power,
        subs := [.stjornvaldsakvordun],
        who := "Forseti og önnur stjórnarvöld",
        what := "fara með framkvæmdarvaldið samkvæmt stjórnarskrá og landslögum",
        quote := "Forseti og önnur stjórnarvöld samkvæmt stjórnarskrá þessari og öðrum landslögum fara með framkvæmdarvaldið." },
      { kind := .power,
        subs := [.almennt],
        who := "Dómendur",
        what := "fara með dómsvaldið",
        quote := "Dómendur fara með dómsvaldið." }
    ]⟩,
  ⟨loc_G3, .read [
      { kind := .procedure,
        subs := [.almennt],
        who := "Forseti Íslands",
        what := "skal vera þjóðkjörinn",
        quote := "Forseti Íslands skal vera þjóðkjörinn." }
    ]⟩,
  ⟨loc_G4, .read [
      { kind := .right,
        subs := [.almennt],
        who := "Hver 35 ára gamall maður",
        what := "er kjörgengur til forseta",
        cond := ["fullnægir skilyrðum kosningarréttar til Alþingis"],
        exc := ["búsetuskilyrði gildir ekki"],
        quote := "Kjörgengur til forseta er hver 35 ára gamall maður, sem fullnægir skilyrðum kosningarréttar til Alþingis, að fráskildu búsetuskilyrðinu." }
    ]⟩,
  ⟨loc_G5, .read [
      { kind := .procedure,
        subs := [.almennt],
        who := "Kjósendur með kosningarrétt til Alþingis",
        what := "kjósa forseta beinum, leynilegum kosningum",
        quote := "Forseti skal kjörinn beinum, leynilegum kosningum af þeim, er kosningarrétt hafa til Alþingis." },
      { kind := .duty,
        subs := [.almennt],
        who := "Forsetaefni",
        what := "skal hafa meðmæli minnst 1500 og mest 3000 kosningarbærra manna",
        quote := "Forsetaefni skal hafa meðmæli minnst 1500 kosningarbærra manna og mest 3000." },
      { kind := .effect,
        subs := [.almennt],
        who := "Frambjóðandi",
        what := "er rétt kjörinn forseti án atkvæðagreiðslu ef aðeins einn er í kjöri",
        cond := ["aðeins einn maður í kjöri"],
        quote := "Ef aðeins einn maður er í kjöri, þá er hann rétt kjörinn án atkvæðagreiðslu." }
    ]⟩,
  ⟨loc_G6, .read [
      { kind := .procedure,
        subs := [.almennt],
        who := "Forseti",
        what := "kjörtímabil hefst 1. ágúst og endar 31. júlí að 4 árum liðnum",
        quote := "Kjörtímabil forseta hefst 1. ágúst og endar 31. júlí að 4 árum liðnum." },
      { kind := .procedure,
        subs := [.almennt],
        who := "Forsetakjör",
        what := "fer fram í júní eða júlí það ár er kjörtímabil endar",
        quote := "Forsetakjör fer fram í júní- eða júlímánuði það ár, er kjörtímabil endar." }
    ]⟩,
  ⟨loc_G7, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Kjósendur",
        what := "skulu kjósa nýjan forseta til 31. júlí á fjórða ári frá kosningu",
        cond := ["forseti deyr eða lætur af störfum áður en kjörtíma hans er lokið"],
        quote := "skal þá kjósa nýjan forseta til 31. júlí á fjórða ári frá kosningu." }
    ]⟩,
  ⟨loc_G8, .read [
      { kind := .power,
        subs := [.almennt],
        who := "Forsætisráðherra, forseti Alþingis og forseti hæstaréttar",
        what := "fara með forsetavald",
        cond := ["sæti forseta er laust eða hann getur ekki gegnt störfum um sinn"],
        quote := "og forseti hæstaréttar fara með forsetavald." },
      { kind := .procedure,
        subs := [.almennt],
        who := "Handhafar forsetavalds",
        what := "meiri hluti ræður við ágreining",
        quote := "Ef ágreiningur er þeirra í milli, ræður meiri hluti." }
    ]⟩,
  ⟨loc_G9, .read [
      { kind := .prohibition,
        subs := [.almennt],
        who := "Forseti lýðveldisins",
        what := "má ekki vera alþingismaður né gegna launuðum störfum",
        quote := "Forseti lýðveldisins má ekki vera alþingismaður né hafa með höndum launuð störf í þágu opinberra stofnana eða einkaatvinnufyrirtækja." },
      { kind := .appropriation,
        subs := [.almennt],
        who := "Löggjafinn",
        what := "ákveður greiðslur af ríkisfé til forseta og handhafa forsetavalds",
        quote := "Ákveða skal með lögum greiðslur af ríkisfé til forseta og þeirra, sem fara með forsetavald." },
      { kind := .prohibition,
        subs := [.almennt],
        who := "Löggjafinn",
        what := "má ekki lækka greiðslur til forseta á kjörtímabili hans",
        quote := "Óheimilt skal að lækka greiðslur þessar til forseta kjörtímabil hans." }
    ]⟩,
  ⟨loc_G10, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Forsetinn",
        what := "vinnur eið eða drengskaparheit að stjórnarskránni við embættistöku",
        quote := "Forsetinn vinnur eið eða drengskaparheit að stjórnarskránni, er hann tekur við störfum." },
      { kind := .procedure,
        subs := [.almennt],
        who := "Alþingi og þjóðskjalasafnið",
        what := "geyma sitt hvort frumrit eiðstafsins",
        quote := "Geymir Alþingi annað, en þjóðskjalasafnið hitt." }
    ]⟩,
  ⟨loc_G11, .read [
      { kind := .exemption,
        subs := [.almennt],
        who := "Forseti lýðveldisins",
        what := "er ábyrgðarlaus á stjórnarathöfnum",
        quote := "Forseti lýðveldisins er ábyrgðarlaus á stjórnarathöfnum." },
      { kind := .exemption,
        subs := [.almennt],
        who := "Forseti",
        what := "verður ekki sóttur til refsingar nema með samþykki Alþingis",
        quote := "Forseti verður ekki sóttur til refsingar, nema með samþykki Alþingis." },
      { kind := .procedure,
        subs := [.almennt],
        who := "Alþingi og kjósendur",
        what := "geta leyst forseta frá embætti með þjóðaratkvæðagreiðslu að kröfu Alþingis",
        quote := "Forseti verður leystur frá embætti, áður en kjörtíma hans er lokið, ef það er samþykkt með meiri hluta atkvæða við þjóðaratkvæðagreiðslu, sem til er stofnað að kröfu Alþingis" }
    ]⟩,
  ⟨loc_G12, .read [
      { kind := .other,
        subs := [.almennt],
        who := "Forseti lýðveldisins",
        what := "hefur aðsetur í Reykjavík eða nágrenni",
        quote := "Forseti lýðveldisins hefur aðsetur í Reykjavík eða nágrenni." }
    ]⟩,
  ⟨loc_G13, .read [
      { kind := .power,
        subs := [.almennt],
        who := "Forsetinn",
        what := "lætur ráðherra framkvæma vald sitt",
        quote := "Forsetinn lætur ráðherra framkvæma vald sitt." },
      { kind := .other,
        subs := [.almennt],
        who := "Ráðuneytið",
        what := "hefur aðsetur í Reykjavík",
        quote := "Ráðuneytið hefur aðsetur í Reykjavík." }
    ]⟩,
  ⟨loc_G14, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Ráðherrar",
        what := "bera ábyrgð á stjórnarframkvæmdum öllum",
        quote := "Ráðherrar bera ábyrgð á stjórnarframkvæmdum öllum." },
      { kind := .power,
        subs := [.almennt],
        who := "Alþingi",
        what := "getur kært ráðherra fyrir embættisrekstur þeirra",
        quote := "Alþingi getur kært ráðherra fyrir embættisrekstur þeirra." },
      { kind := .establishment,
        subs := [.almennt],
        who := "Landsdómur",
        what := "dæmir mál vegna ráðherraábyrgðar",
        quote := "Landsdómur dæmir þau mál." }
    ]⟩,
  ⟨loc_G15, .read [
      { kind := .power,
        subs := [.stjornvaldsakvordun],
        who := "Forsetinn",
        what := "skipar ráðherra og veitir þeim lausn",
        quote := "Forsetinn skipar ráðherra og veitir þeim lausn." },
      { kind := .power,
        subs := [.almennt],
        who := "Forsetinn",
        what := "ákveður tölu ráðherra og skiptir störfum með þeim",
        quote := "Hann ákveður tölu þeirra og skiptir störfum með þeim." }
    ]⟩,
  ⟨loc_G16, .read [
      { kind := .establishment,
        subs := [.almennt],
        who := "Forseti lýðveldisins og ráðherrar",
        what := "skipa ríkisráð undir forsæti forseta",
        quote := "Forseti lýðveldisins og ráðherrar skipa ríkisráð, og hefur forseti þar forsæti." },
      { kind := .procedure,
        subs := [.almennt],
        who := "Ráðherrar",
        what := "skulu bera lög og mikilvægar stjórnarráðstafanir upp fyrir forseta í ríkisráði",
        quote := "Lög og mikilvægar stjórnarráðstafanir skal bera upp fyrir forseta í ríkisráði." }
    ]⟩,
  ⟨loc_G17, .read [
      { kind := .procedure,
        subs := [.almennt],
        who := "Ráðherrar",
        what := "skulu halda ráðherrafundi um nýmæli í lögum og mikilvæg stjórnarmálefni",
        quote := "Ráðherrafundi skal halda um nýmæli í lögum og um mikilvæg stjórnarmálefni." },
      { kind := .right,
        subs := [.almennt],
        who := "Hver ráðherra",
        what := "getur krafist ráðherrafundar til að bera upp mál",
        quote := "Svo skal og ráðherrafund halda, ef einhver ráðherra óskar að bera þar upp mál." },
      { kind := .definition,
        subs := [.almennt],
        who := "Forsætisráðherra",
        what := "er sá ráðherra sem forseti hefur kvatt til forsætis á ráðherrafundum",
        quote := "Fundunum stjórnar sá ráðherra, er forseti lýðveldisins hefur kvatt til forsætis, og nefnist hann forsætisráðherra." }
    ]⟩,
  ⟨loc_G18, .read [
      { kind := .procedure,
        subs := [.almennt],
        who := "Ráðherra sem undirritað hefur mál",
        what := "ber það að jafnaði upp fyrir forseta",
        quote := "Sá ráðherra, sem mál hefur undirritað, ber það að jafnaði upp fyrir forseta." }
    ]⟩,
  ⟨loc_G19, .read [
      { kind := .effect,
        subs := [.almennt],
        who := "Undirskrift forseta lýðveldisins",
        what := "veitir löggjafarmálum og stjórnarerindum gildi ef ráðherra meðundirritar",
        cond := ["ráðherra ritar undir með forseta"],
        quote := "Undirskrift forseta lýðveldisins undir löggjafarmál eða stjórnarerindi veitir þeim gildi, er ráðherra ritar undir þau með honum." }
    ]⟩,
  ⟨loc_G20, .read [
      { kind := .power,
        subs := [.stjornvaldsakvordun],
        who := "Forseti lýðveldisins",
        what := "veitir þau embætti er lög mæla",
        quote := "Forseti lýðveldisins veitir þau embætti, er lög mæla." },
      { kind := .prohibition,
        subs := [.almennt],
        who := "Veitingarvald",
        what := "má ekki skipa embættismann án íslensks ríkisborgararéttar",
        quote := "Engan má skipa embættismann, nema hann hafi íslenskan ríkisborgararétt." },
      { kind := .permission,
        subs := [.almennt],
        who := "Löggjafinn",
        what := "má undanskilja embættismannaflokka frá flutnings- og lausnarheimildum",
        refs := [loc_G61],
        quote := "Með lögum má undanskilja ákveðna embættismannaflokka auk embættismanna þeirra, sem taldir eru í 61. gr." }
    ]⟩,
  ⟨loc_G21, .read [
      { kind := .power,
        subs := [.almennt],
        who := "Forseti lýðveldisins",
        what := "gerir samninga við önnur ríki",
        quote := "Forseti lýðveldisins gerir samninga við önnur ríki." },
      { kind := .prohibition,
        subs := [.almennt],
        who := "Forseti lýðveldisins",
        what := "getur ekki gert samninga um afsal, kvaðir eða breytingar á stjórnarhögum án samþykkis Alþingis",
        exc := ["samþykki Alþingis komi til"],
        quote := "Þó getur hann enga slíka samninga gert, ef þeir hafa í sér fólgið afsal eða kvaðir á landi eða landhelgi eða ef þeir horfa til breytinga á stjórnarhögum ríkisins, nema samþykki Alþingis komi til." }
    ]⟩,
  ⟨loc_G22, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Forseti lýðveldisins",
        what := "stefnir saman Alþingi eigi síðar en tíu vikum eftir alþingiskosningar",
        quote := "Forseti lýðveldisins stefnir saman Alþingi eigi síðar en tíu vikum eftir almennar alþingiskosningar." },
      { kind := .duty,
        subs := [.almennt],
        who := "Forsetinn",
        what := "setur reglulegt Alþingi ár hvert",
        quote := "Forsetinn setur reglulegt Alþingi ár hvert." }
    ]⟩,
  ⟨loc_G23, .read [
      { kind := .power,
        subs := [.almennt],
        who := "Forseti lýðveldisins",
        what := "getur frestað fundum Alþingis í mest tvær vikur einu sinni á ári",
        quote := "Forseti lýðveldisins getur frestað fundum Alþingis tiltekinn tíma, þó ekki lengur en tvær vikur og ekki nema einu sinni á ári." },
      { kind := .power,
        subs := [.almennt],
        who := "Forseti lýðveldisins",
        what := "getur kvatt frestað Alþingi saman ef nauðsyn ber til",
        quote := "Hafi Alþingi verið frestað getur forseti lýðveldisins eigi að síður kvatt Alþingi saman til funda ef nauðsyn ber til." },
      { kind := .duty,
        subs := [.almennt],
        who := "Forseti lýðveldisins",
        what := "er skylt að kveðja Alþingi saman að ósk meiri hluta alþingismanna",
        quote := "Forseta er það og skylt ef ósk berst um það frá meiri hluta alþingismanna." }
    ]⟩,
  ⟨loc_G24, .read [
      { kind := .power,
        subs := [.almennt],
        who := "Forseti lýðveldisins",
        what := "getur rofið Alþingi og skal þá stofnað til nýrra kosninga",
        quote := "Forseti lýðveldisins getur rofið Alþingi, og skal þá stofnað til nýrra kosninga," },
      { kind := .effect,
        subs := [.almennt],
        who := "Alþingismenn",
        what := "halda umboði sínu til kjördags eftir þingrof",
        quote := "Alþingismenn skulu halda umboði sínu til kjördags." }
    ]⟩,
  ⟨loc_G25, .read [
      { kind := .power,
        subs := [.almennt],
        who := "Forseti lýðveldisins",
        what := "getur látið leggja frumvörp fyrir Alþingi",
        quote := "Forseti lýðveldisins getur látið leggja fyrir Alþingi frumvörp til laga og annarra samþykkta." }
    ]⟩,
  ⟨loc_G26, .read [
      { kind := .procedure,
        subs := [.almennt],
        who := "Alþingi / ráðherra",
        what := "skal leggja samþykkt lagafrumvarp fyrir forseta til staðfestingar innan tveggja vikna",
        quote := "Ef Alþingi hefur samþykkt lagafrumvarp, skal það lagt fyrir forseta lýðveldisins til staðfestingar eigi síðar en tveim vikum eftir að það var samþykkt, og veitir staðfestingin því lagagildi." },
      { kind := .procedure,
        subs := [.almennt],
        who := "Forseti lýðveldisins / kjósendur",
        what := "synjun staðfestingar leiðir til þjóðaratkvæðagreiðslu en frumvarpið fær samt lagagildi",
        quote := "Nú synjar forseti lagafrumvarpi staðfestingar, og fær það þó engu að síður lagagildi, en leggja skal það þá svo fljótt sem kostur er undir atkvæði allra kosningarbærra manna í landinu til samþykktar eða synjunar með leynilegri atkvæðagreiðslu." },
      { kind := .effect,
        subs := [.almennt],
        who := "Lög sem forseti synjaði staðfestingar",
        what := "falla úr gildi ef kjósendur synja þeim",
        quote := "Lögin falla úr gildi, ef samþykkis er synjað, en ella halda þau gildi sínu." }
    ]⟩,
  ⟨loc_G27, .read [
      { kind := .duty,
        subs := [.gildistaka],
        who := "Ríkisvaldið",
        what := "skal birta lög",
        quote := "Birta skal lög." },
      { kind := .other,
        subs := [.almennt],
        who := "Löggjafinn",
        what := "ákveður birtingarháttu og framkvæmd laga með landslögum",
        quote := "Um birtingarháttu og framkvæmd laga fer að landslögum." }
    ]⟩
]

private def items_p1 : List NormItem := [
  ⟨loc_G28, .read [
      { kind := .power,
        subs := [.almennt],
        who := "Forsetinn",
        what := "getur gefið út bráðabirgðalög þegar brýna nauðsyn ber til og Alþingi er ekki að störfum",
        cond := ["brýn nauðsyn", "Alþingi er ekki að störfum"],
        quote := "Þegar brýna nauðsyn ber til, getur forsetinn gefið út bráðabirgðalög [er Alþingi er ekki að störfum]." },
      { kind := .prohibition,
        subs := [.almennt],
        who := "Bráðabirgðalög",
        what := "mega ekki ríða í bág við stjórnarskrána",
        quote := "Ekki mega þau þó ríða í bág við stjórnarskrána." },
      { kind := .effect,
        subs := [.almennt],
        who := "Bráðabirgðalög",
        what := "falla úr gildi ef Alþingi samþykkir þau ekki innan sex vikna frá samkomu",
        quote := "Samþykki Alþingi ekki bráðabirgðalög, eða ljúki ekki afgreiðslu þeirra innan sex vikna frá því að þingið kom saman, falla þau úr gildi." }
    ]⟩,
  ⟨loc_G29, .read [
      { kind := .power,
        subs := [.almennt],
        who := "Forsetinn",
        what := "getur fellt niður saksókn ef ríkar ástæður eru til",
        quote := "Forsetinn getur ákveðið, að saksókn fyrir afbrot skuli niður falla, ef ríkar ástæður eru til." },
      { kind := .power,
        subs := [.almennt],
        who := "Forsetinn",
        what := "náðar menn og veitir almenna uppgjöf saka",
        quote := "Hann náðar menn og veitir almenna uppgjöf saka." },
      { kind := .prohibition,
        subs := [.almennt],
        who := "Forsetinn",
        what := "getur ekki leyst ráðherra undan saksókn eða refsingu landsdóms án samþykkis Alþingis",
        quote := "Ráðherra getur hann þó eigi leyst undan saksókn né refsingu, sem landsdómur hefur dæmt, nema með samþykki Alþingis." }
    ]⟩,
  ⟨loc_G30, .read [
      { kind := .power,
        subs := [.stjornvaldsakvordun],
        who := "Forsetinn eða stjórnvöld í umboði hans",
        what := "veitir undanþágur frá lögum samkvæmt hefðbundnum reglum",
        quote := "Forsetinn veitir, annaðhvort sjálfur eða með því að fela það öðrum stjórnvöldum, undanþágur frá lögum samkvæmt reglum, sem farið hefur verið eftir hingað til." }
    ]⟩,
  ⟨loc_G31, .read [
      { kind := .establishment,
        subs := [.almennt],
        who := "Alþingi",
        what := "63 þjóðkjörnir þingmenn kosnir leynilegri hlutbundinni kosningu til fjögurra ára",
        quote := "Á Alþingi eiga sæti 63 þjóðkjörnir þingmenn, kosnir leynilegri hlutbundinni kosningu til fjögurra ára." },
      { kind := .procedure,
        subs := [.almennt],
        who := "Landskjörstjórn",
        what := "skal breyta fjölda þingsæta ef misvægi atkvæða nær helmingi",
        quote := "Ef kjósendur á kjörskrá að baki hverju þingsæti, að meðtöldum jöfnunarsætum, eru eftir alþingiskosningar helmingi færri í einu kjördæmi en einhverju öðru kjördæmi skal landskjörstjórn breyta fjölda þingsæta í kjördæmum í því skyni að draga úr þeim mun." },
      { kind := .procedure,
        subs := [.almennt],
        who := "Alþingi",
        what := "breytingar á kjördæmamörkum og úthlutun þingsæta þurfa samþykki 2/3 atkvæða",
        quote := "Breytingar á kjördæmamörkum og tilhögun á úthlutun þingsæta, sem fyrir er mælt í lögum, verða aðeins gerðar með samþykki / 3 atkvæða á Alþingi." }
    ]⟩,
  ⟨loc_G32, .read [
      { kind := .establishment,
        subs := [.almennt],
        who := "Alþingi",
        what := "starfar í einni málstofu",
        quote := "Alþingi starfar í einni málstofu." }
    ]⟩,
  ⟨loc_G33, .read [
      { kind := .right,
        subs := [.almennt],
        who := "Íslenskir ríkisborgarar 18 ára og eldri",
        what := "hafa kosningarrétt til Alþingis",
        quote := "Kosningarrétt við kosningar til Alþingis hafa allir sem eru 18 ára eða eldri þegar kosning fer fram og hafa íslenskan ríkisborgararétt." },
      { kind := .procedure,
        subs := [.almennt],
        who := "Kjósendur",
        what := "lögheimili á Íslandi er skilyrði kosningarréttar nema lög kveði á um undantekningar",
        exc := ["undantekningar ákveðnar í lögum um kosningar til Alþingis"],
        quote := "Lögheimili á Íslandi, þegar kosning fer fram, er einnig skilyrði kosningarréttar, nema undantekningar frá þeirri reglu verði ákveðnar í lögum um kosningar til Alþingis." },
      { kind := .duty,
        subs := [.almennt],
        who := "Löggjafinn",
        what := "skal setja nánari reglur um alþingiskosningar í kosningalögum",
        quote := "Nánari reglur um alþingiskosningar skulu settar í kosningalögum." }
    ]⟩,
  ⟨loc_G34, .read [
      { kind := .right,
        subs := [.almennt],
        who := "Ríkisborgari með kosningarrétt og óflekkað mannorð",
        what := "er kjörgengur til Alþingis",
        quote := "Kjörgengur við kosningar til Alþingis er hver sá ríkisborgari sem kosningarrétt á til þeirra og hefur óflekkað mannorð." },
      { kind := .prohibition,
        subs := [.almennt],
        who := "Hæstaréttardómarar",
        what := "eru ekki kjörgengir til Alþingis",
        quote := "Hæstaréttardómarar eru þó ekki kjörgengir." }
    ]⟩,
  ⟨loc_G35, .read [
      { kind := .procedure,
        subs := [.almennt],
        who := "Reglulegt Alþingi",
        what := "kemur saman 1. október ár hvert eða næsta virkan dag",
        quote := "Reglulegt Alþingi skal koma saman ár hvert hinn fyrsta dag októbermánaðar eða næsta virkan dag ef helgidagur er" },
      { kind := .permission,
        subs := [.almennt],
        who := "Löggjafinn",
        what := "má breyta samkomudegi reglulegs Alþingis með lögum",
        quote := "Samkomudegi reglulegs Alþingis má breyta með lögum." }
    ]⟩,
  ⟨loc_G36, .read [
      { kind := .right,
        subs := [.almennt],
        who := "Alþingi",
        what := "er friðheilagt",
        quote := "Alþingi er friðheilagt." },
      { kind := .prohibition,
        subs := [.almennt],
        who := "Enginn",
        what := "má raska friði eða frelsi Alþingis",
        quote := "Enginn má raska friði þess né frelsi." }
    ]⟩,
  ⟨loc_G37, .read [
      { kind := .other,
        subs := [.almennt],
        who := "Alþingi",
        what := "kemur jafnaðarlega saman í Reykjavík",
        quote := "Samkomustaður Alþingis er jafnaðarlega í Reykjavík." },
      { kind := .power,
        subs := [.almennt],
        who := "Forseti lýðveldisins",
        what := "getur ákveðið annan samkomustað Alþingis á Íslandi þegar sérstaklega er ástatt",
        quote := "Þegar sérstaklega er ástatt, getur forseti lýðveldisins skipað fyrir um, að Alþingi skuli koma saman á öðrum stað á Íslandi." }
    ]⟩,
  ⟨loc_G38, .read [
      { kind := .right,
        subs := [.almennt],
        who := "Alþingismenn og ráðherrar",
        what := "eiga rétt til að flytja frumvörp og þingsályktunartillögur",
        quote := "Rétt til að flytja frumvörp til laga og tillögur til ályktana hafa alþingismenn og ráðherrar." }
    ]⟩,
  ⟨loc_G39, .read [
      { kind := .power,
        subs := [.almennt],
        who := "Alþingi",
        what := "getur skipað rannsóknarnefndir alþingismanna um mikilvæg mál",
        quote := "getur skipað nefndir [alþingismanna] til að rannsaka mikilvæg mál, er almenning varða." },
      { kind := .power,
        subs := [.almennt],
        who := "Alþingi",
        what := "getur veitt rannsóknarnefndum rétt til að heimta skýrslur",
        quote := "getur veitt nefndum þessum rétt til að heimta skýrslur, munnlegar og bréflegar, bæði af embættismönnum og einstökum mönnum." }
    ]⟩,
  ⟨loc_G40, .read [
      { kind := .prohibition,
        subs := [.skattlagning],
        who := "Ríkisvaldið",
        what := "má ekki leggja á, breyta eða afnema skatt nema með lögum",
        quote := "Engan skatt má á leggja né breyta né af taka nema með lögum." },
      { kind := .prohibition,
        subs := [.almennt],
        who := "Ríkisvaldið",
        what := "má ekki taka lán eða láta af hendi fasteignir ríkisins nema samkvæmt lagaheimild",
        quote := "Ekki má heldur taka lán, er skuldbindi ríkið, né selja eða með öðru móti láta af hendi neina af fasteignum landsins né afnotarétt þeirra nema samkvæmt lagaheimild." }
    ]⟩,
  ⟨loc_G41, .read [
      { kind := .prohibition,
        subs := [.almennt],
        who := "Ríkisvaldið",
        what := "má ekki greiða gjald án heimildar í fjárlögum eða fjáraukalögum",
        quote := "Ekkert gjald má greiða af hendi, nema heimild sé til þess í fjárlögum eða fjáraukalögum." }
    ]⟩,
  ⟨loc_G42, .read [
      { kind := .appropriation,
        subs := [.almennt],
        who := "Ríkisstjórnin",
        what := "skal leggja fjárlagafrumvarp fyrir hvert reglulegt Alþingi",
        quote := "Fyrir hvert reglulegt Alþingi skal, þegar er það er saman komið, leggja frumvarp til fjárlaga fyrir það fjárhagsár, sem í hönd fer" },
      { kind := .duty,
        subs := [.almennt],
        who := "Ríkisstjórnin",
        what := "skal láta fylgja greinargerð um tekjur og gjöld ríkisins",
        quote := "skal í frumvarpinu fólgin greinargerð um tekjur ríkisins og gjöld." }
    ]⟩,
  ⟨loc_G43, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Alþingi",
        what := "lætur endurskoða fjárreiður ríkisins, stofnana þess og ríkisfyrirtækja",
        quote := "Endurskoðun á fjárreiðum ríkisins, stofnana þess og ríkisfyrirtækja skal fara fram á vegum Alþingis og í umboði þess eftir nánari fyrirmælum í lögum." }
    ]⟩,
  ⟨loc_G44, .read [
      { kind := .procedure,
        subs := [.almennt],
        who := "Alþingi",
        what := "samþykkir ekki lagafrumvarp fyrr en eftir þrjár umræður",
        quote := "Ekkert lagafrumvarp má samþykkja fyrr en það hefur verið rætt við þrjár umræður á Alþingi." }
    ]⟩,
  ⟨loc_G45, .read [
      { kind := .procedure,
        subs := [.almennt],
        who := "Alþingiskosningar",
        what := "skulu fara fram eigi síðar en við lok kjörtímabils",
        quote := "Reglulegar alþingiskosningar skulu fara fram eigi síðar en við lok kjörtímabils." },
      { kind := .procedure,
        subs := [.almennt],
        who := "Kjörtímabil",
        what := "upphaf og lok miðast við sama vikudag í mánuði",
        quote := "Upphaf og lok kjörtímabils miðast við sama vikudag í mánuði, talið frá mánaðamótum." }
    ]⟩,
  ⟨loc_G46, .read [
      { kind := .power,
        subs := [.almennt],
        who := "Alþingi",
        what := "sker sjálft úr um lögmæti kosningar þingmanna og missi kjörgengis",
        quote := "Alþingi sker sjálft úr, hvort þingmenn þess séu löglega kosnir, svo og úr því, hvort þingmaður hafi misst kjörgengi." }
    ]⟩,
  ⟨loc_G47, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Sérhver nýr þingmaður",
        what := "skal vinna drengskaparheit að stjórnarskránni",
        quote := "Sérhver nýr þingmaður skal vinna … drengskaparheit að stjórnarskránni, þegar er kosning hans hefur verið tekin gild." }
    ]⟩,
  ⟨loc_G48, .read [
      { kind := .right,
        subs := [.almennt],
        who := "Alþingismenn",
        what := "eru eingöngu bundnir við sannfæringu sína",
        quote := "Alþingismenn eru eingöngu bundnir við sannfæringu sína og eigi við neinar reglur frá kjósendum sínum." }
    ]⟩,
  ⟨loc_G49, .read [
      { kind := .exemption,
        subs := [.almennt],
        who := "Alþingismenn",
        what := "verða ekki settir í gæsluvarðhald eða lögsóttir meðan þing starfar án samþykkis þess",
        exc := ["staðinn að glæp"],
        quote := "Meðan Alþingi er að störfum má ekki setja neinn alþingismann í gæsluvarðhald eða höfða mál á móti honum án samþykkis þingsins nema hann sé staðinn að glæp." },
      { kind := .exemption,
        subs := [.almennt],
        who := "Alþingismenn",
        what := "verða ekki krafðir reikningsskapar utan þings fyrir ummæli í þinginu",
        quote := "Enginn alþingismaður verður krafinn reikningsskapar utan þings fyrir það sem hann hefur sagt í þinginu nema Alþingi leyfi." }
    ]⟩,
  ⟨loc_G50, .read [
      { kind := .effect,
        subs := [.almennt],
        who := "Alþingismaður sem glatar kjörgengi",
        what := "missir þingsæti sitt",
        quote := "Nú glatar alþingismaður kjörgengi, og missir hann þá rétt þann, er þingkosningin hafði veitt honum." }
    ]⟩,
  ⟨loc_G51, .read [
      { kind := .right,
        subs := [.almennt],
        who := "Ráðherrar",
        what := "eiga sæti á Alþingi og rétt til þátttöku í umræðum",
        quote := "Ráðherrar eiga samkvæmt embættisstöðu sinni sæti á Alþingi, og eiga þeir rétt á að taka þátt í umræðunum eins oft og þeir vilja, en gæta verða þeir þingskapa." },
      { kind := .right,
        subs := [.almennt],
        who := "Ráðherrar",
        what := "hafa atkvæðisrétt aðeins ef þeir eru jafnframt alþingismenn",
        quote := "Atkvæðisrétt eiga þeir þó því aðeins, að þeir séu jafnframt alþingismenn." }
    ]⟩,
  ⟨loc_G52, .read [
      { kind := .power,
        subs := [.almennt],
        who := "Alþingi",
        what := "kýs sér forseta sem stýrir störfum þess",
        quote := "Alþingi kýs sér forseta og stýrir hann störfum þess." }
    ]⟩,
  ⟨loc_G53, .read [
      { kind := .procedure,
        subs := [.almennt],
        who := "Alþingi",
        what := "ályktunarhæfi krefst að meira en helmingur þingmanna sé á fundi og greiði atkvæði",
        quote := "Eigi getur Alþingi gert samþykkt um mál nema meira en helmingur þingmanna sé á fundi og taki þátt í atkvæðagreiðslu." }
    ]⟩,
  ⟨loc_G54, .read [
      { kind := .right,
        subs := [.almennt],
        who := "Alþingismenn",
        what := "geta með leyfi Alþingis beint fyrirspurnum til ráðherra eða beðið um skýrslu",
        quote := "Heimilt er alþingismönnum, með leyfi Alþingis, að óska upplýsinga ráðherra eða svars um opinbert málefni með því að bera fram fyrirspurn um málið eða beiðast um það skýrslu." }
    ]⟩
]

private def items_p2 : List NormItem := [
  ⟨loc_G55, .read [
      { kind := .procedure,
        subs := [.almennt],
        who := "Alþingi",
        what := "tekur ekki við málefni nema þingmaður eða ráðherra flytji það",
        quote := "Eigi má Alþingi taka við neinu málefni nema einhver þingmanna eða ráðherra flytji það." }
    ]⟩,
  ⟨loc_G56, .read [
      { kind := .power,
        subs := [.almennt],
        who := "Alþingi",
        what := "getur vísað máli til ráðherra",
        quote := "Þyki Alþingi ekki ástæða til að gera aðra ályktun um eitthvert mál getur það vísað því til ráðherra." }
    ]⟩,
  ⟨loc_G57, .read [
      { kind := .procedure,
        subs := [.almennt],
        who := "Alþingi",
        what := "fundir skulu haldnir í heyranda hljóði",
        quote := "Alþingis skulu haldnir í heyranda hljóði." },
      { kind := .power,
        subs := [.almennt],
        who := "Forseti Alþingis eða tilskilinn fjöldi þingmanna",
        what := "getur krafist lokaðs fundar og þingfundur sker úr",
        quote := "Þó getur forseti eða svo margir þingmenn, sem til er tekið í þingsköpum, krafist, að öllum utanþingsmönnum sé vísað burt" }
    ]⟩,
  ⟨loc_G58, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Löggjafinn",
        what := "skal setja þingsköp Alþingis með lögum",
        quote := "Þingsköp Alþingis skulu sett með lögum." }
    ]⟩,
  ⟨loc_G59, .read [
      { kind := .procedure,
        subs := [.almennt],
        who := "Löggjafinn",
        what := "skipun dómsvaldsins verður aðeins ákveðin með lögum",
        quote := "Skipun dómsvaldsins verður eigi ákveðin nema með lögum." }
    ]⟩,
  ⟨loc_G60, .read [
      { kind := .power,
        subs := [.almennt],
        who := "Dómendur",
        what := "skera úr ágreiningi um embættistakmörk yfirvalda",
        quote := "Dómendur skera úr öllum ágreiningi um embættistakmörk yfirvalda." },
      { kind := .duty,
        subs := [.almennt],
        who := "Sá sem leitar úrskurðar dómstóla",
        what := "skal hlýða yfirvaldsboði í bráð",
        quote := "Þó getur enginn, sem um þau leitar úrskurðar, komið sér hjá að hlýða yfirvaldsboði í bráð með því að skjóta málinu til dóms." }
    ]⟩,
  ⟨loc_G61, .read [
      { kind := .duty,
        subs := [.almennt],
        who := "Dómendur",
        what := "fara einungis eftir lögunum í embættisverkum sínum",
        quote := "Dómendur skulu í embættisverkum sínum fara einungis eftir lögunum." },
      { kind := .right,
        subs := [.almennt],
        who := "Dómendur án umboðsstarfa",
        what := "verða ekki vikið úr embætti nema með dómi né fluttir gegn vilja sínum",
        exc := ["ný skipun dómstólanna"],
        quote := "Þeim dómendum, sem ekki hafa að auk umboðsstörf á hendi, verður ekki vikið úr embætti nema með dómi" },
      { kind := .permission,
        subs := [.almennt],
        who := "Veitingarvald",
        what := "má veita 65 ára dómara lausn en hæstaréttardómarar halda launum",
        quote := "Þó má veita þeim dómara, sem orðinn er fullra 65 ára gamall, lausn frá embætti, en hæstaréttardómarar skulu eigi missa neins í af launum sínum." }
    ]⟩,
  ⟨loc_G62, .read [
      { kind := .establishment,
        subs := [.almennt],
        who := "Hin evangeliska lúterska kirkja",
        what := "er þjóðkirkja sem ríkisvaldið styður og verndar",
        quote := "Hin evangeliska lúterska kirkja skal vera þjóðkirkja á Íslandi, og skal ríkisvaldið að því leyti styðja hana og vernda." },
      { kind := .permission,
        subs := [.almennt],
        who := "Löggjafinn",
        what := "má breyta kirkjuskipan með lögum (sbr. þjóðaratkvæði skv. 79. gr.)",
        refs := [loc_G79],
        quote := "Breyta má þessu með lögum." }
    ]⟩,
  ⟨loc_G63, .read [
      { kind := .right,
        subs := [.almennt],
        who := "Allir",
        what := "eiga rétt á að stofna trúfélög og iðka trú sína",
        quote := "Allir eiga rétt á að stofna trúfélög og iðka trú sína í samræmi við sannfæringu hvers og eins." },
      { kind := .prohibition,
        subs := [.almennt],
        who := "Allir",
        what := "mega ekki kenna eða fremja neitt gagnstætt góðu siðferði eða allsherjarreglu",
        quote := "Þó má ekki kenna eða fremja neitt sem er gagnstætt góðu siðferði eða allsherjarreglu." }
    ]⟩,
  ⟨loc_G64, .read [
      { kind := .prohibition,
        subs := [.almennt],
        who := "Ríkisvaldið",
        what := "má ekki svipta neinn borgaralegum eða þjóðlegum réttindum vegna trúarbragða",
        quote := "Enginn má neins í missa af borgaralegum og þjóðlegum réttindum fyrir sakir trúarbragða sinna" },
      { kind := .right,
        subs := [.almennt],
        who := "Allir",
        what := "er frjálst að standa utan trúfélaga",
        quote := "Öllum er frjálst að standa utan trúfélaga." },
      { kind := .exemption,
        subs := [.gjaldtokuheimild],
        who := "Hver maður",
        what := "er ekki skyldur að greiða persónuleg gjöld til trúfélags sem hann á ekki aðild að",
        quote := "Enginn er skyldur til að inna af hendi persónuleg gjöld til trúfélags sem hann á ekki aðild að." }
    ]⟩,
  ⟨loc_G65, .read [
      { kind := .right,
        subs := [.almennt],
        who := "Allir",
        what := "eru jafnir fyrir lögum og njóta mannréttinda án mismununar",
        quote := "Allir skulu vera jafnir fyrir lögum og njóta mannréttinda án tillits til kynferðis, trúarbragða, skoðana, þjóðernisuppruna, kynþáttar, litarháttar, efnahags, ætternis og stöðu að öðru leyti." },
      { kind := .right,
        subs := [.almennt],
        who := "Konur og karlar",
        what := "njóta jafns réttar í hvívetna",
        quote := "Konur og karlar skulu njóta jafns réttar í hvívetna." }
    ]⟩,
  ⟨loc_G66, .read [
      { kind := .prohibition,
        subs := [.almennt],
        who := "Ríkisvaldið",
        what := "má engan svipta íslenskum ríkisborgararétti",
        exc := ["missir réttar við öflun ríkisfangs í öðru ríki með samþykki, ef lög ákveða"],
        quote := "Engan má svipta íslenskum ríkisborgararétti." },
      { kind := .right,
        subs := [.almennt],
        who := "Íslenskir ríkisborgarar",
        what := "verður ekki meinað að koma til landsins né vísað úr landi",
        quote := "Íslenskum ríkisborgara verður ekki meinað að koma til landsins né verður honum vísað úr landi." },
      { kind := .right,
        subs := [.almennt],
        who := "Allir sem dveljast löglega í landinu",
        what := "ráða búsetu sinni og eru frjálsir ferða sinna",
        quote := "Allir, sem dveljast löglega í landinu, skulu ráða búsetu sinni og vera frjálsir ferða sinna með þeim takmörkunum sem eru settar með lögum." }
    ]⟩,
  ⟨loc_G67, .read [
      { kind := .prohibition,
        subs := [.almennt],
        who := "Ríkisvaldið",
        what := "má engan svipta frelsi nema samkvæmt heimild í lögum",
        quote := "Engan má svipta frelsi nema samkvæmt heimild í lögum." },
      { kind := .procedure,
        subs := [.almennt],
        who := "Lögregla / ákæruvald",
        what := "skal leiða handtekinn mann án undandráttar fyrir dómara",
        quote := "Hvern þann sem er handtekinn vegna gruns um refsiverða háttsemi skal án undandráttar leiða fyrir dómara." },
      { kind := .right,
        subs := [.almennt],
        who := "Sá sem sviptur hefur verið frelsi að ósekju",
        what := "á rétt til skaðabóta",
        quote := "Hafi maður verið sviptur frelsi að ósekju skal hann eiga rétt til skaðabóta." }
    ]⟩,
  ⟨loc_G68, .read [
      { kind := .prohibition,
        subs := [.almennt],
        who := "Ríkisvaldið",
        what := "má engan beita pyndingum eða ómannúðlegri eða vanvirðandi meðferð eða refsingu",
        quote := "Engan má beita pyndingum né annarri ómannúðlegri eða vanvirðandi meðferð eða refsingu." },
      { kind := .prohibition,
        subs := [.almennt],
        who := "Ríkisvaldið",
        what := "má engum gera að leysa af hendi nauðungarvinnu",
        quote := "Nauðungarvinnu skal engum gert að leysa af hendi." }
    ]⟩,
  ⟨loc_G69, .read [
      { kind := .prohibition,
        subs := [.refsiakvaedi],
        who := "Ríkisvaldið",
        what := "má engum refsa nema háttsemi hafi verið refsiverð samkvæmt lögum er hún átti sér stað",
        quote := "Engum verður gert að sæta refsingu nema hann hafi gerst sekur um háttsemi sem var refsiverð samkvæmt lögum á þeim tíma þegar hún átti sér stað eða má fullkomlega jafna til slíkrar háttsemi." },
      { kind := .prohibition,
        subs := [.refsiakvaedi],
        who := "Ríkisvaldið",
        what := "viðurlög mega ekki verða þyngri en heimiluð voru þegar háttsemin átti sér stað",
        quote := "Viðurlög mega ekki verða þyngri en heimiluð voru í lögum þá er háttsemin átti sér stað." },
      { kind := .prohibition,
        subs := [.refsiakvaedi],
        who := "Löggjafinn",
        what := "má aldrei mæla fyrir um dauðarefsingu",
        quote := "Í lögum má aldrei mæla fyrir um dauðarefsingu." }
    ]⟩,
  ⟨loc_G70, .read [
      { kind := .right,
        subs := [.almennt],
        who := "Allir",
        what := "eiga rétt á réttlátri málsmeðferð innan hæfilegs tíma fyrir óháðum og óhlutdrægum dómstóli",
        quote := "Öllum ber réttur til að fá úrlausn um réttindi sín og skyldur eða um ákæru á hendur sér um refsiverða háttsemi með réttlátri málsmeðferð innan hæfilegs tíma fyrir óháðum og óhlutdrægum dómstóli." },
      { kind := .procedure,
        subs := [.almennt],
        who := "Dómstólar",
        what := "dómþing skal háð í heyranda hljóði nema dómari ákveði annað lögum samkvæmt",
        quote := "Dómþing skal háð í heyranda hljóði nema dómari ákveði annað lögum samkvæmt til að gæta velsæmis, allsherjarreglu, öryggis ríkisins eða hagsmuna málsaðila." },
      { kind := .right,
        subs := [.almennt],
        who := "Sá sem borinn er sökum um refsiverða háttsemi",
        what := "skal talinn saklaus þar til sekt er sönnuð",
        quote := "Hver sá sem er borinn sökum um refsiverða háttsemi skal talinn saklaus þar til sekt hans hefur verið sönnuð." }
    ]⟩,
  ⟨loc_G71, .read [
      { kind := .right,
        subs := [.almennt],
        who := "Allir",
        what := "njóta friðhelgi einkalífs, heimilis og fjölskyldu",
        quote := "Allir skulu njóta friðhelgi einkalífs, heimilis og fjölskyldu." },
      { kind := .prohibition,
        subs := [.almennt],
        who := "Ríkisvaldið",
        what := "má ekki gera líkamsrannsókn eða leit nema samkvæmt dómsúrskurði eða sérstakri lagaheimild",
        quote := "Ekki má gera líkamsrannsókn eða leit á manni, leit í húsakynnum hans eða munum, nema samkvæmt dómsúrskurði eða sérstakri lagaheimild." },
      { kind := .permission,
        subs := [.almennt],
        who := "Löggjafinn",
        what := "má með sérstakri lagaheimild takmarka friðhelgi einkalífs vegna réttinda annarra",
        cond := ["brýn nauðsyn vegna réttinda annarra"],
        quote := "Þrátt fyrir ákvæði 1. mgr. má með sérstakri lagaheimild takmarka á annan hátt friðhelgi einkalífs, heimilis eða fjölskyldu ef brýna nauðsyn ber til vegna réttinda annarra." }
    ]⟩,
  ⟨loc_G72, .read [
      { kind := .right,
        subs := [.almennt],
        who := "Eigendur",
        what := "eignarrétturinn er friðhelgur",
        quote := "Eignarrétturinn er friðhelgur." },
      { kind := .prohibition,
        subs := [.almennt],
        who := "Ríkisvaldið",
        what := "má engan skylda til að láta af hendi eign sína nema almenningsþörf krefji",
        quote := "Engan má skylda til að láta af hendi eign sína nema almenningsþörf krefji." },
      { kind := .procedure,
        subs := [.almennt],
        who := "Löggjafinn / eignarnemi",
        what := "eignarnám þarf lagafyrirmæli og fullt verð",
        quote := "Þarf til þess lagafyrirmæli og komi fullt verð fyrir." }
    ]⟩,
  ⟨loc_G73, .read [
      { kind := .right,
        subs := [.almennt],
        who := "Hver maður",
        what := "á rétt á að láta í ljós hugsanir sínar en ábyrgist þær fyrir dómi",
        quote := "Hver maður á rétt á að láta í ljós hugsanir sínar, en ábyrgjast verður hann þær fyrir dómi." },
      { kind := .prohibition,
        subs := [.almennt],
        who := "Löggjafinn",
        what := "má aldrei leiða í lög ritskoðun eða sambærilegar tálmanir",
        quote := "Ritskoðun og aðrar sambærilegar tálmanir á tjáningarfrelsi má aldrei í lög leiða." },
      { kind := .permission,
        subs := [.almennt],
        who := "Löggjafinn",
        what := "má setja tjáningarfrelsi skorður með lögum í tilgreindu skyni ef nauðsynlegt og samrýmist lýðræðishefðum",
        cond := ["nauðsynlegar", "samrýmist lýðræðishefðum"],
        quote := "Tjáningarfrelsi má aðeins setja skorður með lögum í þágu allsherjarreglu eða öryggis ríkisins, til verndar heilsu eða siðgæði manna eða vegna réttinda eða mannorðs annarra, enda teljist þær nauðsynlegar og samrýmist lýðræðishefðum." }
    ]⟩,
  ⟨loc_G74, .read [
      { kind := .right,
        subs := [.almennt],
        who := "Allir",
        what := "eiga rétt á að stofna félög í löglegum tilgangi án leyfis",
        quote := "Rétt eiga menn á að stofna félög í sérhverjum löglegum tilgangi, þar með talin stjórnmálafélög og stéttarfélög, án þess að sækja um leyfi til þess." },
      { kind := .prohibition,
        subs := [.almennt],
        who := "Stjórnvöld",
        what := "mega ekki leysa upp félag með stjórnvaldsráðstöfun",
        quote := "Félag má ekki leysa upp með ráðstöfun stjórnvalds." },
      { kind := .right,
        subs := [.almennt],
        who := "Allir",
        what := "eiga rétt á að safnast saman vopnlausir",
        quote := "Rétt eiga menn á að safnast saman vopnlausir." }
    ]⟩,
  ⟨loc_G75, .read [
      { kind := .right,
        subs := [.almennt],
        who := "Allir",
        what := "er frjálst að stunda þá atvinnu sem þeir kjósa",
        quote := "Öllum er frjálst að stunda þá atvinnu sem þeir kjósa." },
      { kind := .permission,
        subs := [.almennt],
        who := "Löggjafinn",
        what := "má setja atvinnufrelsi skorður með lögum ef almannahagsmunir krefjast",
        cond := ["almannahagsmunir krefjist"],
        quote := "Þessu frelsi má þó setja skorður með lögum, enda krefjist almannahagsmunir þess." },
      { kind := .duty,
        subs := [.almennt],
        who := "Löggjafinn",
        what := "skal kveða á um rétt manna til að semja um starfskjör",
        quote := "Í lögum skal kveða á um rétt manna til að semja um starfskjör sín og önnur réttindi tengd vinnu." }
    ]⟩,
  ⟨loc_G76, .read [
      { kind := .right,
        subs := [.almennt],
        who := "Allir sem þess þurfa",
        what := "eiga lögtryggðan rétt til aðstoðar vegna sjúkleika, örorku, elli, atvinnuleysis og örbirgðar",
        quote := "Öllum, sem þess þurfa, skal tryggður í lögum réttur til aðstoðar vegna sjúkleika, örorku, elli, atvinnuleysis, örbirgðar og sambærilegra atvika." },
      { kind := .right,
        subs := [.almennt],
        who := "Allir",
        what := "eiga lögtryggðan rétt til almennrar menntunar og fræðslu",
        quote := "Öllum skal tryggður í lögum réttur til almennrar menntunar og fræðslu við sitt hæfi." },
      { kind := .right,
        subs := [.almennt],
        who := "Börn",
        what := "eiga lögtryggða vernd og umönnun sem velferð þeirra krefst",
        quote := "Börnum skal tryggð í lögum sú vernd og umönnun sem velferð þeirra krefst." }
    ]⟩,
  ⟨loc_G77, .read [
      { kind := .duty,
        subs := [.skattlagning],
        who := "Löggjafinn",
        what := "skal skipa skattamálum með lögum",
        quote := "Skattamálum skal skipað með lögum." },
      { kind := .prohibition,
        subs := [.skattlagning],
        who := "Löggjafinn",
        what := "má ekki fela stjórnvöldum ákvörðun um álagningu, breytingu eða afnám skatts",
        quote := "Ekki má fela stjórnvöldum ákvörðun um hvort leggja skuli á skatt, breyta honum eða afnema hann." },
      { kind := .prohibition,
        subs := [.skattlagning],
        who := "Ríkisvaldið",
        what := "má ekki leggja á skatt afturvirkt",
        quote := "Enginn skattur verður lagður á nema heimild hafi verið fyrir honum í lögum þegar þau atvik urðu sem ráða skattskyldu." }
    ]⟩,
  ⟨loc_G78, .read [
      { kind := .right,
        subs := [.almennt],
        who := "Sveitarfélög",
        what := "ráða sjálf málefnum sínum eftir því sem lög ákveða",
        quote := "Sveitarfélög skulu sjálf ráða málefnum sínum eftir því sem lög ákveða." },
      { kind := .duty,
        subs := [.skattlagning, .gjaldtokuheimild],
        who := "Löggjafinn",
        what := "skal ákveða tekjustofna sveitarfélaga og nýtingarrétt þeirra með lögum",
        quote := "Tekjustofnar sveitarfélaga skulu ákveðnir með lögum, svo og réttur þeirra til að ákveða hvort og hvernig þeir eru nýttir." }
    ]⟩,
  ⟨loc_G79, .read [
      { kind := .power,
        subs := [.almennt],
        who := "Alþingi",
        what := "getur borið upp tillögur um breytingar eða viðauka á stjórnarskrá",
        quote := "Tillögur, hvort sem eru til breytinga eða viðauka á stjórnarskrá þessari, má bera upp bæði á reglulegu Alþingi og auka-Alþingi." },
      { kind := .procedure,
        subs := [.almennt],
        who := "Alþingi / forseti lýðveldisins",
        what := "samþykkt tillaga leiðir til þingrofs, nýrra kosninga og staðfestingar nýs þings",
        quote := "skal rjúfa Alþingi þá þegar og stofna til almennra kosninga af nýju." },
      { kind := .procedure,
        subs := [.almennt],
        who := "Kjósendur",
        what := "breyting á kirkjuskipun samkvæmt 62. gr. fer í leynilega þjóðaratkvæðagreiðslu",
        refs := [loc_G62],
        quote := "Nú samþykkir Alþingi breytingu á kirkjuskipun ríkisins samkvæmt 62. gr., og skal þá leggja það mál undir atkvæði allra kosningarbærra manna í landinu til samþykktar eða synjunar" }
    ]⟩,
  ⟨loc_G80, .noNorm "Brottfallin grein („…“)"⟩,
  ⟨loc_G81, .read [
      { kind := .effect,
        subs := [.gildistaka],
        who := "Stjórnarskipunarlög þessi",
        what := "öðlast gildi við ályktun Alþingis eftir samþykki meiri hluta kjósenda",
        quote := "Stjórnarskipunarlög þessi öðlast gildi, þegar Alþingi gerir um það ályktun, enda hafi meiri hluti allra kosningarbærra manna í landinu með leynilegri atkvæðagreiðslu samþykkt þau." },
      { kind := .right,
        subs := [.lagaskil],
        who := "Erlendir ríkisborgarar með áunninn kosningarrétt, kjörgengi eða embættisgengi",
        what := "halda þeim réttindum",
        quote := "Þeir erlendir ríkisborgarar, sem öðlast hafa kosningarrétt og kjörgengi til Alþingis eða embættisgengi, áður en stjórnarskipunarlög þessi koma til framkvæmda, skulu halda þeim réttindum." },
      { kind := .procedure,
        subs := [.lagaskil],
        who := "Alþingi / kjósendur",
        what := "tímabundin undanþága frá 79. gr. (runnin út 30. apríl 2017)",
        scope := "Ákvæði um stundarsakir; heimildin rann út 30. apríl 2017",
        refs := [loc_G79],
        quote := "Þrátt fyrir ákvæði 1. mgr. 79. gr. er heimilt, fram til 30. apríl 2017, að breyta stjórnarskránni með eftirfarandi hætti" }
    ]⟩
]

private def worded_p0 : List (Option Nat) :=
  [some 0, some 2, some 4, some 6, some 8, some 11, some 13, some 15, some 17, some 20, some 22, some 27, some 29, some 32, some 34, some 36, some 39, some 41, some 43, some 45, some 51, some 53, some 55, some 58, some 60, some 62, some 64]
private def worded_p1 : List (Option Nat) :=
  [some 66, some 70, some 72, some 74, some 81, some 83, some 86, some 89, some 92, some 94, some 96, some 98, some 100, some 102, some 104, some 107, some 109, some 111, some 113, some 115, some 117, some 120, some 123, some 125, some 127, some 129, some 131]
private def worded_p2 : List (Option Nat) :=
  [some 133, some 135, some 137, some 139, some 141, some 143, some 145, some 147, some 150, some 152, some 156, some 159, some 164, some 170, some 173, some 176, some 179, some 183, some 186, some 190, some 194, some 197, some 201, some 204, some 207, some 210, some 211]

/-- Þekja allra 81 greinar Stjórnarskrár 33/1944 á greinastigi. -/
def coverage : Coverage :=
  { act := act,
    items := List.flatten [items_p0, items_p1, items_p2],
    worded := List.flatten [worded_p0, worded_p1, worded_p2] }

/-! ## Stjórnarskrárakkeri -/

def anchor_republic_1 : Loc := loc_G1
def anchor_separationOfPowers_2 : Loc := loc_G2
def anchor_presidentSignature_19 : Loc := loc_G19
def anchor_promulgation_27 : Loc := loc_G27
def anchor_provisionalLaws_28 : Loc := loc_G28
def anchor_taxationLegality_40 : Loc := loc_G40
def anchor_judicialIndependence_61 : Loc := loc_G61
def anchor_equality_65 : Loc := loc_G65
def anchor_personalLiberty_67 : Loc := loc_G67
def anchor_criminalLegality_69 : Loc := loc_G69
def anchor_fairTrial_70 : Loc := loc_G70
def anchor_privacy_71 : Loc := loc_G71
def anchor_property_72 : Loc := loc_G72
def anchor_expression_73 : Loc := loc_G73
def anchor_occupation_75 : Loc := loc_G75
def anchor_socialSecurity_76 : Loc := loc_G76
def anchor_taxationPrinciples_77 : Loc := loc_G77
def anchor_municipalAutonomy_78 : Loc := loc_G78
def anchor_constitutionalAmendment_79 : Loc := loc_G79

def republic_1 : ConstAnchor :=
  { name := "republic_1", loc := anchor_republic_1,
    quote := "Ísland er lýðveldi með þingbundinni stjórn." }
def separationOfPowers_2 : ConstAnchor :=
  { name := "separationOfPowers_2", loc := anchor_separationOfPowers_2,
    quote := "Alþingi og forseti Íslands fara saman með löggjafarvaldið." }
def presidentSignature_19 : ConstAnchor :=
  { name := "presidentSignature_19", loc := anchor_presidentSignature_19,
    quote := "Undirskrift forseta lýðveldisins undir löggjafarmál eða stjórnarerindi veitir þeim gildi, er ráðherra ritar undir þau með honum." }
def promulgation_27 : ConstAnchor :=
  { name := "promulgation_27", loc := anchor_promulgation_27,
    quote := "Birta skal lög." }
def provisionalLaws_28 : ConstAnchor :=
  { name := "provisionalLaws_28", loc := anchor_provisionalLaws_28,
    quote := "Ekki mega þau þó ríða í bág við stjórnarskrána." }
def taxationLegality_40 : ConstAnchor :=
  { name := "taxationLegality_40", loc := anchor_taxationLegality_40,
    quote := "Engan skatt má á leggja né breyta né af taka nema með lögum." }
def judicialIndependence_61 : ConstAnchor :=
  { name := "judicialIndependence_61", loc := anchor_judicialIndependence_61,
    quote := "Dómendur skulu í embættisverkum sínum fara einungis eftir lögunum." }
def equality_65 : ConstAnchor :=
  { name := "equality_65", loc := anchor_equality_65,
    quote := "Allir skulu vera jafnir fyrir lögum og njóta mannréttinda án tillits til kynferðis, trúarbragða, skoðana, þjóðernisuppruna, kynþáttar, litarháttar, efnahags, ætternis og stöðu að öðru leyti." }
def personalLiberty_67 : ConstAnchor :=
  { name := "personalLiberty_67", loc := anchor_personalLiberty_67,
    quote := "Engan má svipta frelsi nema samkvæmt heimild í lögum." }
def criminalLegality_69 : ConstAnchor :=
  { name := "criminalLegality_69", loc := anchor_criminalLegality_69,
    quote := "Engum verður gert að sæta refsingu nema hann hafi gerst sekur um háttsemi sem var refsiverð samkvæmt lögum á þeim tíma þegar hún átti sér stað" }
def fairTrial_70 : ConstAnchor :=
  { name := "fairTrial_70", loc := anchor_fairTrial_70,
    quote := "Öllum ber réttur til að fá úrlausn um réttindi sín og skyldur eða um ákæru á hendur sér um refsiverða háttsemi með réttlátri málsmeðferð innan hæfilegs tíma fyrir óháðum og óhlutdrægum dómstóli." }
def privacy_71 : ConstAnchor :=
  { name := "privacy_71", loc := anchor_privacy_71,
    quote := "Allir skulu njóta friðhelgi einkalífs, heimilis og fjölskyldu." }
def property_72 : ConstAnchor :=
  { name := "property_72", loc := anchor_property_72,
    quote := "Eignarrétturinn er friðhelgur." }
def expression_73 : ConstAnchor :=
  { name := "expression_73", loc := anchor_expression_73,
    quote := "Hver maður á rétt á að láta í ljós hugsanir sínar, en ábyrgjast verður hann þær fyrir dómi." }
def occupation_75 : ConstAnchor :=
  { name := "occupation_75", loc := anchor_occupation_75,
    quote := "Öllum er frjálst að stunda þá atvinnu sem þeir kjósa." }
def socialSecurity_76 : ConstAnchor :=
  { name := "socialSecurity_76", loc := anchor_socialSecurity_76,
    quote := "Öllum, sem þess þurfa, skal tryggður í lögum réttur til aðstoðar vegna sjúkleika, örorku, elli, atvinnuleysis, örbirgðar og sambærilegra atvika." }
def taxationPrinciples_77 : ConstAnchor :=
  { name := "taxationPrinciples_77", loc := anchor_taxationPrinciples_77,
    quote := "Ekki má fela stjórnvöldum ákvörðun um hvort leggja skuli á skatt, breyta honum eða afnema hann." }
def municipalAutonomy_78 : ConstAnchor :=
  { name := "municipalAutonomy_78", loc := anchor_municipalAutonomy_78,
    quote := "Sveitarfélög skulu sjálf ráða málefnum sínum eftir því sem lög ákveða." }
def constitutionalAmendment_79 : ConstAnchor :=
  { name := "constitutionalAmendment_79", loc := anchor_constitutionalAmendment_79,
    quote := "Tillögur, hvort sem eru til breytinga eða viðauka á stjórnarskrá þessari, má bera upp bæði á reglulegu Alþingi og auka-Alþingi." }

/-- Stöðluð akkeri stjórnarskrár nr. 33/1944. -/
def constAnchors : List ConstAnchor := [
  republic_1,
  separationOfPowers_2,
  presidentSignature_19,
  promulgation_27,
  provisionalLaws_28,
  taxationLegality_40,
  judicialIndependence_61,
  equality_65,
  personalLiberty_67,
  criminalLegality_69,
  fairTrial_70,
  privacy_71,
  property_72,
  expression_73,
  occupation_75,
  socialSecurity_76,
  taxationPrinciples_77,
  municipalAutonomy_78,
  constitutionalAmendment_79
]

/-! ## Innri tengsl stjórnarskrárinnar -/

def links : List HierarchyEdge := [
  { id := "stjskr_G40_G77_taxation_legality",
    kind := .constitutionalConstraint,
    upper := loc_G40,
    lower := loc_G77,
    upperQuote := "Engan skatt má á leggja né breyta né af taka nema með lögum.",
    lowerQuote := "Ekki má fela stjórnvöldum ákvörðun um hvort leggja skuli á skatt, breyta honum eða afnema hann.",
    rationale := "Lögmætisregla skattaréttar: samkvæmt 40. gr. verður skattur ekki lagður á nema með lögum; samkvæmt 77. gr. má ekki fela stjórnvöldum ákvörðun um skatt og óheimilt er að leggja á skatt afturvirkt." },
  { id := "stjskr_G2_G61_judicial_independence",
    kind := .constitutionalConstraint,
    upper := loc_G2,
    lower := loc_G61,
    upperQuote := "Dómendur fara með dómsvaldið.",
    lowerQuote := "Dómendur skulu í embættisverkum sínum fara einungis eftir lögunum.",
    rationale := "Þrígreining ríkisvaldsins: dómsvaldið, sem dómendur fara með (2. gr.), nýtur verndar sjálfstæðis þeirra og embættisöryggis (61. gr.)." },
  { id := "stjskr_G27_G28_promulgation_provisional",
    kind := .constitutionalConstraint,
    upper := loc_G27,
    lower := loc_G28,
    upperQuote := "Birta skal lög.",
    lowerQuote := "Þegar brýna nauðsyn ber til, getur forsetinn gefið út bráðabirgðalög [er Alþingi er ekki að störfum].",
    rationale := "Bráðabirgðalög (28. gr.) eru lög sem lúta almennri birtingarskyldu 27. gr." },
  { id := "stjskr_G28_constitutional_supremacy",
    kind := .constitutionalConstraint,
    upper := loc_G28,
    lower := loc_G79,
    upperQuote := "Ekki mega þau þó ríða í bág við stjórnarskrána.",
    lowerQuote := "Tillögur, hvort sem eru til breytinga eða viðauka á stjórnarskrá þessari, má bera upp bæði á reglulegu Alþingi og auka-Alþingi.",
    rationale := "Bráðabirgðalög mega ekki fara í bága við stjórnarskrána, sem aðeins verður breytt með þeirri málsmeðferð sem mælt er fyrir um í 79. gr." },
  { id := "stjskr_G19_G26_signature_assent",
    kind := .constitutionalConstraint,
    upper := loc_G19,
    lower := loc_G26,
    upperQuote := "Undirskrift forseta lýðveldisins undir löggjafarmál eða stjórnarerindi veitir þeim gildi, er ráðherra ritar undir þau með honum.",
    lowerQuote := "Ef Alþingi hefur samþykkt lagafrumvarp, skal það lagt fyrir forseta lýðveldisins til staðfestingar eigi síðar en tveim vikum eftir að það var samþykkt, og veitir staðfestingin því lagagildi.",
    rationale := "Undirskrift forseta ásamt undirskrift ráðherra (19. gr.) er það form staðfestingar sem veitir lagafrumvarpi lagagildi (26. gr.)." },
  { id := "stjskr_G20_G61_judges_excepted",
    kind := .constitutionalConstraint,
    upper := loc_G20,
    lower := loc_G61,
    upperQuote := "Með lögum má undanskilja ákveðna embættismannaflokka auk embættismanna þeirra, sem taldir eru í 61. gr.",
    lowerQuote := "Þeim dómendum, sem ekki hafa að auk umboðsstörf á hendi, verður ekki vikið úr embætti nema með dómi",
    rationale := "Bein textatilvísun: dómendur samkvæmt 61. gr. eru undanskildir heimildum forseta samkvæmt 20. gr. til að flytja embættismenn og veita þeim lausn." },
  { id := "stjskr_G79_G62_church_referendum",
    kind := .constitutionalConstraint,
    upper := loc_G79,
    lower := loc_G62,
    upperQuote := "Nú samþykkir Alþingi breytingu á kirkjuskipun ríkisins samkvæmt 62. gr.",
    lowerQuote := "Hin evangeliska lúterska kirkja skal vera þjóðkirkja á Íslandi, og skal ríkisvaldið að því leyti styðja hana og vernda.",
    rationale := "Bein textatilvísun: breytingu á skipan þjóðkirkjunnar með lögum (62. gr.) skal bera undir atkvæði allra kosningarbærra manna samkvæmt 79. gr." },
  { id := "stjskr_G67_G70_liberty_fair_trial",
    kind := .constitutionalConstraint,
    upper := loc_G67,
    lower := loc_G70,
    upperQuote := "Hvern þann sem er handtekinn vegna gruns um refsiverða háttsemi skal án undandráttar leiða fyrir dómara.",
    lowerQuote := "Hver sá sem er borinn sökum um refsiverða háttsemi skal talinn saklaus þar til sekt hans hefur verið sönnuð.",
    rationale := "Réttarfarsábyrgðir í sakamálum: dómstólaeftirlit með handtöku (67. gr.) helst í hendur við réttláta málsmeðferð og regluna um að hver maður skuli talinn saklaus uns sekt hans hefur verið sönnuð (70. gr.)." },
  { id := "stjskr_G69_G70_criminal_legality",
    kind := .constitutionalConstraint,
    upper := loc_G69,
    lower := loc_G70,
    upperQuote := "Viðurlög mega ekki verða þyngri en heimiluð voru í lögum þá er háttsemin átti sér stað.",
    lowerQuote := "Öllum ber réttur til að fá úrlausn um réttindi sín og skyldur eða um ákæru á hendur sér um refsiverða háttsemi með réttlátri málsmeðferð innan hæfilegs tíma fyrir óháðum og óhlutdrægum dómstóli.",
    rationale := "Lögmætisreglu refsiréttar (69. gr.) beitir óháður dómstóll að gættum kröfum um réttláta málsmeðferð (70. gr.)." },
  { id := "stjskr_G78_G77_municipal_revenue",
    kind := .constitutionalConstraint,
    upper := loc_G78,
    lower := loc_G77,
    upperQuote := "Tekjustofnar sveitarfélaga skulu ákveðnir með lögum, svo og réttur þeirra til að ákveða hvort og hvernig þeir eru nýttir.",
    lowerQuote := "Skattamálum skal skipað með lögum.",
    rationale := "Tekjustofnar sveitarfélaga (78. gr.) lúta kröfu 77. gr. um lagaheimild til skattlagningar." }
]

/-- Stjórnarskrá nr. 33/1944 sem `CoreLawModule`. -/
def stjornarskraModule : CoreLawModule :=
  { name := "Stjórnarskrá lýðveldisins Íslands, nr. 33/1944",
    act := act,
    coverage := coverage,
    links := links }

/-! ## Setningar sannreyndar í kjarnanum -/

theorem constAnchors_ok : constAnchors.all ConstAnchor.ok = true := by decide +kernel

theorem stjornarskra_ok : stjornarskraModule.ok = true := by decide +kernel

theorem coverage_ok : coverage.ok = true := by decide +kernel

theorem coverage_complete : coverage.complete = true := by decide +kernel

theorem coverage_items_length : coverage.items.length = 81 := by decide +kernel

theorem worded_length : coverage.worded.length = 81 := by decide +kernel

theorem constAnchors_length : constAnchors.length = 19 := by decide +kernel

end IsLaw.Norms.Stjornarskra
