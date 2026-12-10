import IsLaw.Kernel.Hierarchy
import IsLaw.Generated.Laws.S01
import IsLaw.Generated.Laws.S02

/-!
# IsLaw.Norms.Radherraabyrgd — Lög um ráðherraábyrgð nr. 4/1963

Reglur laga nr. 4/1963, um ráðherraábyrgð, formfærðar í Lean 4. Kjarninn sannreynir að staðsetningar
reglnanna séu til og í gildi, að þekja greina sé tæmandi og að tilvitnanir séu ekki tómar; lesning
reglnanna sjálfra er gögn merkt `Basis.extracted`, ekki kjarnasönnun á lagalegri merkingu.
-/

namespace IsLaw.Norms.Radherraabyrgd
open IsLaw

abbrev act : Act := IsLaw.Generated.Laws.S02.act_IS_A_1963_0004

private def loc (p : String) (i : Nat) : Loc := ⟨act, p, some i⟩

def items : List NormItem := [
  ⟨loc "G1" 0, .read [
    { kind := .duty, subs := [.almennt], who := "ráðherrar", what := "bera ábyrgð á stjórnarframkvæmdum öllum", cond := ["eftir því sem fyrir er mælt í stjórnarskrá og lögum þessum"], exc := [], when_ := "", scope := "stjórnarframkvæmdir allar", quote := "Ráðherrar bera ábyrgð á stjórnarframkvæmdum öllum eftir því sem fyrir er mælt í stjórnarskrá og lögum þessum.", basis := .extracted },
    { kind := .effect, subs := [.refsiakvaedi], who := "ráðherrar", what := "falla undir ákvæði almennra hegningarlaga um brot í opinberu starfi og ákvæði laga um refsingar fyrir hópmorð, glæpi gegn mannúð, stríðsglæpi og glæpi gegn friði", cond := ["eftir því sem við getur átt"], exc := [], when_ := "", scope := "brot í opinberu starfi og hópmorð, glæpir gegn mannúð, stríðsglæpir og glæpir gegn friði", quote := "[Ákvæði almennra hegningarlaga um brot í opinberu starfi og ákvæði laga um refsingar fyrir hópmorð, glæpi gegn mannúð, stríðsglæpi og glæpi gegn friði taka einnig til ráðherra eftir því sem við getur átt.]", basis := .extracted }
  ]⟩,
  ⟨loc "G2" 1, .read [
    { kind := .power, subs := [.refsiakvaedi], who := "ráðherra", what := "krefja ábyrgðar samkvæmt lögum þessum", cond := ["fyrir sérhver störf eða vanrækt starfa er hann hefur orðið sekur um", "ef málið er svo vaxið að hann hefur af ásetningi eða stórkostlegu hirðuleysi farið í bága við stjórnarskrá lýðveldisins, önnur landslög eða að öðru leyti stofnað hagsmunum ríkisins í fyrirsjáanlega hættu"], exc := [], when_ := "", scope := "sérhver störf eða vanrækt starfa", quote := "Ráðherra má krefja ábyrgðar samkvæmt því, sem nánar er fyrir mælt í lögum þessum, fyrir sérhver störf eða vanrækt starfa, er hann hefur orðið sekur um", basis := .extracted }
  ]⟩,
  ⟨loc "G3" 2, .read [
    { kind := .duty, subs := [.refsiakvaedi], who := "ráðherra", what := "bera ábyrgð á þeirri athöfn", cond := ["ritar undir lög eða stjórnarerindi með forseta"], exc := [], when_ := "", scope := "", quote := "Sá ráðherra, sem ritar undir lög eða stjórnarerindi með forseta, ber ábyrgð á þeirri athöfn.", basis := .extracted },
    { kind := .penalty, subs := [.refsiakvaedi], who := "annar ráðherra", what := "vera sóttur til ábyrgðar vegna embættisathafnar forseta", cond := ["hafi ráðið til hennar", "átt þátt í framkvæmd hennar", "látið framkvæmdir samkvæmt henni viðgangast", "hún lýtur að málefnum, sem undir hann heyra"], exc := [], when_ := "", scope := "", quote := "Annar ráðherra verður því aðeins sóttur til ábyrgðar vegna þeirrar embættisathafnar forseta, að hann hafi ráðið til hennar, átt þátt í framkvæmd hennar eða látið framkvæmdir samkvæmt henni viðgangast, ef hún lýtur að málefnum, sem undir hann heyra.", basis := .extracted }
  ]⟩,
  ⟨loc "G4" 3, .read [
    { kind := .duty, subs := [.refsiakvaedi], who := "ráðherra", what := "bera ábyrgð vegna vanrækslu", cond := ["ef embættisathafnir, sem atbeina forseta þarf til, eru vanræktar og málefnið heyrir undir ráðherra"], exc := [], when_ := "", scope := "", quote := "Séu embættisathafnir, sem atbeina forseta þarf til, vanræktar, hvílir ábyrgð vegna þeirrar vanrækslu á ráðherra þeim, sem málefnið heyrir undir.", basis := .extracted },
    { kind := .duty, subs := [.refsiakvaedi], who := "ráðherra", what := "bera ábyrgð vegna vanrækslu sem hann hefur stuðlað að", cond := ["ef ráðherra hefur stuðlað að vanrækslu embættisathafna, sem atbeina forseta þarf til"], exc := [], when_ := "", scope := "", quote := "Enn fremur hvílir ábyrgð á hverjum þeim ráðherra, sem stuðlað hefur að þeirri vanrækslu.", basis := .extracted }
  ]⟩,
  ⟨loc "G5" 4, .read [
    { kind := .duty, subs := [.refsiakvaedi], who := "viðstaddir ráðherrar", what := "bera ábyrgð á embættisathöfn", cond := ["Sé um að ræða embættisathöfn í ríkisráði eða á ráðherrafundi", "hefur með ráðum, fortölum, atkvæði eða á annan hátt stuðlað að athöfninni"], exc := [], when_ := "", scope := "embættisathöfn í ríkisráði eða á ráðherrafundi", quote := "bera allir viðstaddir ráðherrar, sem með ráðum, fortölum, atkvæði eða á annan hátt hafa stuðlað að þeirri athöfn, ábyrgð á henni.", basis := .extracted }
  ]⟩,
  ⟨loc "G6" 5, .read [
    { kind := .duty, subs := [.refsiakvaedi], who := "ráðherra", what := "bera ábyrgð á stjórnarerindum sem út eru gefin í hans nafni", cond := [], exc := ["nema ákvörðun sé án hans atbeina tekin af undirmanni, sem til þess hefur heimild samkvæmt venju, eða eðli máls, eða starfsmaður hafi vanrækt að leggja erindi fyrir ráðherra"], when_ := "", scope := "", quote := "Hver ráðherra ber ábyrgð á stjórnarerindum þeim, sem út eru gefin í hans nafni, nema ákvörðun sé án hans atbeina tekin af undirmanni, sem til þess hefur heimild samkvæmt venju, eða eðli máls, eða starfsmaður hafi vanrækt að leggja erindi fyrir ráðherra.", basis := .extracted },
    { kind := .duty, subs := [.refsiakvaedi], who := "ráðherra", what := "bera ábyrgð fyrir þvílíkar ákvarðanir", cond := ["ef honum hefur verið um þær kunnugt", "hann hefur látið þær viðgangast án þess að gera viðeigandi ráðstafanir til að koma í veg fyrir þær"], exc := [], when_ := "", scope := "", quote := "Ráðherra verður þó einnig sóttur til ábyrgðar fyrir þvílíkar ákvarðanir, ef honum hefur verið um þær kunnugt og hann hefur látið þær viðgangast án þess að gera viðeigandi ráðstafanir til að koma í veg fyrir þær.", basis := .extracted }
  ]⟩,
  ⟨loc "G7" 6, .read [
    { kind := .duty, subs := [.refsiakvaedi], who := "ráðherra", what := "bera ábyrgð fyrir athafnir undirmanna sinna", cond := ["athafnir undirmanna byggjast á téðri embættisathöfn eða lúta að framkvæmd hennar", "hafi verið fyrirskipaðar af ráðherra eða megi, eins og á stendur, teljast eðlilegar eða nauðsynlegar til framkvæmdar henni"], exc := [], when_ := "", scope := "", quote := "Ráðherra sá, er ábyrgð ber á embættisathöfn samkvæmt greinunum hér á undan, verður einnig sóttur til ábyrgðar fyrir athafnir undirmanna sinna", basis := .extracted }
  ]⟩,
  ⟨loc "G8" 7, .read [
    { kind := .penalty, subs := [.refsiakvaedi], who := "ráðherra", what := "bera ábyrgð eftir lögum þessum", cond := ["ef hann sjálfur gefur út fyrirmæli eða veitir atbeina sinn til, að út séu gefin fyrirmæli forseta um málefni, sem eftir stjórnarskránni verður aðeins skipað með lögum eða heyrir undir dómstóla"], exc := [], when_ := "", scope := "", quote := "ef hann sjálfur gefur út fyrirmæli eða veitir atbeina sinn til, að út séu gefin fyrirmæli forseta um málefni, sem eftir stjórnarskránni verður aðeins skipað með lögum eða heyrir undir dómstóla", basis := .extracted },
    { kind := .penalty, subs := [.refsiakvaedi], who := "ráðherra", what := "bera ábyrgð eftir lögum þessum", cond := ["ef hann leitar eigi samþykkis Alþingis, þegar skylt er samkvæmt stjórnarskránni"], exc := [], when_ := "", scope := "", quote := "ef hann leitar eigi samþykkis Alþingis, þegar skylt er samkvæmt stjórnarskránni", basis := .extracted },
    { kind := .penalty, subs := [.refsiakvaedi], who := "ráðherra", what := "bera ábyrgð eftir lögum þessum", cond := ["ef hann annars framkvæmir sjálfur, fyrirskipar framkvæmd á eða lætur viðgangast að framkvæmt sé nokkuð það, er fer í bága við stjórnarskrá lýðveldisins"], exc := [], when_ := "", scope := "", quote := "ef hann annars framkvæmir sjálfur, fyrirskipar framkvæmd á eða lætur viðgangast að framkvæmt sé nokkuð það, er fer í bága við stjórnarskrá lýðveldisins, eða lætur farast fyrir að framkvæma nokkuð það, sem þar er fyrirskipað eða veldur því, að framkvæmd þess farist fyrir", basis := .extracted },
    { kind := .penalty, subs := [.refsiakvaedi], who := "ráðherra", what := "bera ábyrgð eftir lögum þessum", cond := ["ef hann verður þess valdandi, að nokkuð það sé ráðið eða framkvæmt er skert getur frelsi eða sjálfsforræði landsins"], exc := [], when_ := "", scope := "", quote := "ef hann verður þess valdandi, að nokkuð það sé ráðið eða framkvæmt er skert getur frelsi eða sjálfsforræði landsins", basis := .extracted }
  ]⟩,
  ⟨loc "G9" 8, .read [
    { kind := .penalty, subs := [.refsiakvaedi], who := "ráðherra", what := "sæta ábyrgð eftir lögum þessum", cond := ["ef hann veldur því að brotið sé gegn öðrum lögum landsins en stjórnskipunarlögum þess"], exc := [], when_ := "", scope := "", quote := "Það varðar einnig ráðherra ábyrgð eftir lögum þessum, ef hann veldur því, að brotið sé gegn öðrum lögum landsins en stjórnskipunarlögum þess:", basis := .extracted },
    { kind := .penalty, subs := [.refsiakvaedi], who := "ráðherra", what := "leggja fyrir forseta til undirskriftar ályktanir, tilskipanir eða erindi eða láta farast fyrir að útvega forsetaundirskrift", cond := ["ef ályktun, tilskipun eða erindi fer í bága við lögin", "þar sem forsetaundirskrift er lögmælt"], exc := [], when_ := "", scope := "", quote := "a. með því að leggja fyrir forseta til undirskriftar ályktanir, tilskipanir eða erindi, er fara í bága við lögin, eða með því að láta farast fyrir að útvega forsetaundirskrift undir ályktun, tilskipun eða erindi, þar sem hún er lögmælt;", basis := .extracted },
    { kind := .penalty, subs := [.refsiakvaedi], who := "ráðherra", what := "framkvæma eða valda framkvæmd þess sem fer í bága við fyrirmæli laganna eða láta ógert það sem heimtað er í lögum", cond := ["ef framkvæmd fer í bága við fyrirmæli laganna", "ef hann lætur ógert það sem heimtað er í lögum"], exc := [], when_ := "", scope := "", quote := "b. með því annars að framkvæma eða valda því, að framkvæmt sé nokkuð það, er fer í bága við fyrirmæli laganna, eða með því að láta nokkuð ógert, sem heimtað er í lögum, eða verða þess valdur, að slík framkvæmd farist fyrir.", basis := .extracted }
  ]⟩,
  ⟨loc "G10" 9, .read [
    { kind := .penalty, subs := [.refsiakvaedi], who := "ráðherra", what := "misbeyta stórlega valdi sínu og verða sekur eftir lögum þessum", cond := ["ef hann misbeitir stórlega valdi sínu"], exc := ["enda þótt hann hafi ekki beinlínis farið út fyrir embættistakmörk sín"], when_ := "", scope := "", quote := "a. ef hann misbeitir stórlega valdi sínu, enda þótt hann hafi ekki beinlínis farið út fyrir embættistakmörk sín", basis := .extracted },
    { kind := .penalty, subs := [.refsiakvaedi], who := "ráðherra", what := "framkvæma eða valda framkvæmd sem stofnar heill ríkisins í fyrirsjáanlega hættu og verða sekur eftir lögum þessum", cond := ["ef hann framkvæmir nokkuð eða veldur því, að framkvæmt sé nokkuð, er stofnar heill ríkisins í fyrirsjáanlega hættu"], exc := ["þótt ekki sé framkvæmd þess sérstaklega bönnuð í lögum"], when_ := "", scope := "", quote := "b. ef hann framkvæmir nokkuð eða veldur því, að framkvæmt sé nokkuð, er stofnar heill ríkisins í fyrirsjáanlega hættu, þótt ekki sé framkvæmd þess sérstaklega bönnuð í lögum", basis := .extracted },
    { kind := .penalty, subs := [.refsiakvaedi], who := "ráðherra", what := "láta farast fyrir að framkvæma það sem afstýrt gat hættu eða valda því að slík framkvæmd ferst fyrir og verða sekur eftir lögum þessum", cond := ["ef hann lætur farast fyrir að framkvæma nokkuð það, er afstýrt gat slíkri hættu", "ef hann veldur því, að slík framkvæmd ferst fyrir"], exc := [], when_ := "", scope := "", quote := "svo og ef hann lætur farast fyrir að framkvæma nokkuð það, er afstýrt gat slíkri hættu, eða veldur því, að slík framkvæmd ferst fyrir", basis := .extracted }
  ]⟩,
  ⟨loc "G11" 10, .read [
    { kind := .penalty, subs := [.refsiakvaedi], who := "ráðherra", what := "sæta embættismissi, sektum eða fangelsi allt að 2 árum", cond := ["Brot gegn lögum þessum", "eftir málavöxtum"], exc := [], when_ := "", scope := "", quote := "Brot gegn lögum þessum varða, eftir málavöxtum, embættismissi, sektum … … eða fangelsi allt að 2 árum.", basis := .extracted },
    { kind := .procedure, subs := [.refsiakvaedi], who := "dómstólar", what := "hafa hliðsjón af 70. gr. almennra hegningarlaga við ákvörðun refsingar", cond := ["Við ákvörðun refsingar"], exc := [], when_ := "", scope := "", quote := "Við ákvörðun refsingar skal höfð hliðsjón af 70. gr. almennra hegningarlaga.", basis := .extracted },
    { kind := .procedure, subs := [.refsiakvaedi], who := "dómstólar", what := "tilgreina hegningu í einu lagi samkvæmt reglum 77. gr. almennra hegningarlaga", cond := ["Hafi ráðherra jafnframt brotið gegn hinum almennu hegningarlögum"], exc := [], when_ := "", scope := "", quote := "Hafi ráðherra jafnframt brotið gegn hinum almennu hegningarlögum, skal hegning sú, sem hann hefur til unnið, tiltekin í einu lagi samkvæmt reglum 77. gr. almennra hegningarlaga.", basis := .extracted }
  ]⟩,
  ⟨loc "G12" 11, .read [
    { kind := .appropriation, subs := [.refsiakvaedi], who := "ríkissjóður", what := "taka við sektum samkvæmt lögum þessum", cond := [], exc := [], when_ := "", scope := "Sektir samkvæmt lögum þessum", quote := "Sektir samkvæmt lögum þessum renna í ríkissjóð.", basis := .extracted },
    { kind := .penalty, subs := [.refsiakvaedi], who := "hinn sakborni", what := "sæta fangelsi í stað sektar", cond := ["Sé sekt eigi greidd"], exc := [], when_ := "", scope := "Sektir samkvæmt lögum þessum", quote := "Sé sekt eigi greidd, kemur [fangelsi] í hennar stað", basis := .extracted },
    { kind := .procedure, subs := [.refsiakvaedi], who := "dómstólar", what := "ákveða í dóminum hve langt fangelsi skuli vera eftir öllum málavöxtum", cond := ["Sé sekt eigi greidd"], exc := [], when_ := "", scope := "Sektir samkvæmt lögum þessum", quote := "skal ákveða í dóminum, eftir öllum málavöxtum, hve langt það skuli vera.", basis := .extracted }
  ]⟩,
  ⟨loc "G13" 12, .read [
    { kind := .duty, subs := [.refsiakvaedi], who := "dómstólar", what := "dæma ráðherra til að greiða skaðabætur", cond := ["Hafi ráðherra bakað almenningi eða einstaklingi fjártjón með framkvæmd eða vanrækslu, sem refsiverð er eftir lögum þessum"], exc := [], when_ := "þegar þess er krafist", scope := "um skaðabótaskyldu hans fer eftir almennum reglum", quote := "Hafi ráðherra bakað almenningi eða einstaklingi fjártjón með framkvæmd eða vanrækslu, sem refsiverð er eftir lögum þessum, skal og þegar þess er krafist, jafnframt hegningunni dæma hann til að greiða skaðabætur", basis := .extracted },
    { kind := .effect, subs := [.almennt], who := "ráðherra", what := "falla niður með skaðabótaábyrgð gagnvart ríkissjóði", cond := ["samþykki Alþingi ríkisreikning án fyrirvara"], exc := ["nema ráðherra hafi beitt svikum"], when_ := "", scope := "gagnvart ríkissjóði", quote := "Skaðabótaábyrgð ráðherra gagnvart ríkissjóði fellur niður, samþykki Alþingi ríkisreikning án fyrirvara, nema ráðherra hafi beitt svikum.", basis := .extracted }
  ]⟩,
  ⟨loc "G14" 13, .read [
    { kind := .prohibition, subs := [.refsiakvaedi], who := "Alþingi", what := "höfða mál eftir lögum um ráðherraábyrgð án samþykktrar ályktunar Alþingis um málshöfðunina", cond := ["3 ár líða frá því er brot var framið án samþykktrar ályktunar Alþingis um málshöfðunina"], exc := ["6 mánuðir eru ekki liðnir frá því að næstu reglulegu alþingiskosningar eftir brot fóru fram"], when_ := "ef 3 ár líða frá því er brot var framið", scope := "málshöfðun eftir lögum þessum", quote := "Málshöfðun eftir lögum þessum getur eigi átt sér stað, ef 3 ár líða frá því, er brot var framið, án þess að Alþingi hafi samþykkt ályktun um málshöfðunina.", basis := .extracted },
    { kind := .effect, subs := [.refsiakvaedi], who := "ráðherra", what := "sæta málshöfðun vegna brots samkvæmt lögum um ráðherraábyrgð", cond := ["brot framið"], exc := [], when_ := "aldrei fyrr en 6 mánuðir eru liðnir frá næstu reglulegu alþingiskosningum eftir brot", scope := "málshöfðun eftir lögum þessum", quote := "Sök fyrnist þó aldrei fyrr en 6 mánuðir eru liðnir frá því, að næstu reglulegu alþingiskosningar, eftir að brot var framið, fóru fram.", basis := .extracted },
    { kind := .power, subs := [.refsiakvaedi], who := "Alþingi", what := "samþykkja málshöfðun innan árs frá kosningu rannsóknarnefndar", cond := ["Alþingi samþykkir áður en málshöfðunarfrestur er liðinn að kjósa rannsóknarnefnd samkvæmt 39. gr. stjórnarskrárinnar til athugunar á störfum ráðherra"], exc := [], when_ := "innan árs frá kosningu rannsóknarnefndar", scope := "málshöfðun eftir lögum þessum", quote := "Nú samþykkir Alþingi, áður en málshöfðunarfrestur er liðinn, að kjósa rannsóknarnefnd samkvæmt 39. gr. stjórnarskrárinnar til athugunar á störfum ráðherra, og getur Alþingi þá jafnan samþykkt málshöfðun innan árs frá kosningu rannsóknarnefndar.", basis := .extracted }
  ]⟩
]

def coverage : Coverage :=
  { act := act,
    worded := [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13],
    items := items }

def links : List HierarchyEdge := [
  { id := "const-is-a-1963-0004-g5-to-g16", kind := .constitutionalConstraint, upper := ⟨IsLaw.Generated.Laws.S01.act_IS_A_1944_0033, "G16", some 36⟩, lower := loc "G5" 4, upperQuote := "Forseti lýðveldisins og ráðherrar skipa ríkisráð, og hefur forseti þar forsæti.", lowerQuote := "5. gr. Sé um að ræða embættisathöfn í ríkisráði eða á ráðherrafundi, sbr. 16 . og 17. gr. stjórnarskrárinnar , bera allir viðstaddir ráðherrar, sem með ráðum, fortölum, atkvæði eða á annan hátt hafa", rationale := "Bein tilvísun í 5. gr. laga nr. 4/1963 til 16. gr. stjórnarskrárinnar.", basis := .extracted },
  { id := "const-is-a-1963-0004-g5-to-g17", kind := .constitutionalConstraint, upper := ⟨IsLaw.Generated.Laws.S01.act_IS_A_1944_0033, "G17", some 39⟩, lower := loc "G5" 4, upperQuote := "Ráðherrafundi skal halda um nýmæli í lögum og um mikilvæg stjórnarmálefni.", lowerQuote := "5. gr. Sé um að ræða embættisathöfn í ríkisráði eða á ráðherrafundi, sbr. 16 . og 17. gr. stjórnarskrárinnar , bera allir viðstaddir ráðherrar, sem með ráðum, fortölum, atkvæði eða á annan hátt hafa stuðlað að þeirri athöfn, ábyrgð", rationale := "Bein tilvísun í 5. gr. laga nr. 4/1963 til 17. gr. stjórnarskrárinnar.", basis := .extracted },
  { id := "const-is-a-1963-0004-g14-to-g39", kind := .constitutionalConstraint, upper := ⟨IsLaw.Generated.Laws.S01.act_IS_A_1944_0033, "G39", some 98⟩, lower := loc "G14" 13, upperQuote := "[Alþingi] getur skipað nefndir [alþingismanna] til að rannsaka mikilvæg mál, er almenning varða.", lowerQuote := "fram. Nú samþykkir Alþingi, áður en málshöfðunarfrestur er liðinn, að kjósa rannsóknarnefnd samkvæmt 39. gr. stjórnarskrárinnar til athugunar á störfum ráðherra, og getur Alþingi þá jafnan samþykkt málshöfðun innan árs frá kosningu rannsóknarnefndar.", rationale := "Bein tilvísun í 14. gr. laga nr. 4/1963 til 39. gr. stjórnarskrárinnar.", basis := .extracted }
]

def radherraabyrgdModule : CoreLawModule :=
  { name := "Lög um ráðherraábyrgð nr. 4/1963",
    act := act,
    coverage := coverage,
    links := links }

theorem radherraabyrgd_ok : radherraabyrgdModule.ok = true := by decide +kernel
theorem radherraabyrgd_article_count : radherraabyrgdModule.accountedCount = 14 := by decide +kernel
theorem radherraabyrgd_norm_count : radherraabyrgdModule.normCount = 32 := by decide +kernel
theorem radherraabyrgd_link_count : radherraabyrgdModule.links.length = 3 := by decide +kernel

end IsLaw.Norms.Radherraabyrgd
