import IsLaw.Kernel.Fault
import IsLaw.Generated.Laws.S04
import IsLaw.Generated.Laws.S05
import IsLaw.Generated.Laws.S06
import IsLaw.Generated.Laws.S07
import IsLaw.Generated.Laws.S09
import IsLaw.Generated.Laws.S10
import IsLaw.Generated.Laws.S11
import IsLaw.Generated.Laws.S12
import IsLaw.Generated.Laws.S13
import IsLaw.Generated.Laws.S14
import IsLaw.Generated.Laws.S15
import IsLaw.Generated.Laws.S16
import IsLaw.Generated.Regs.Corpus.R000
import IsLaw.Generated.Regs.Corpus.R001
import IsLaw.Generated.Regs.Corpus.R004
import IsLaw.Generated.Regs.Corpus.R005
import IsLaw.Generated.Regs.Corpus.R007
import IsLaw.Generated.Regs.Corpus.R008
import IsLaw.Generated.Regs.Corpus.R012
import IsLaw.Generated.Regs.Corpus.R013
import IsLaw.Generated.Regs.Corpus.R014
import IsLaw.Generated.Regs.Corpus.R015
import IsLaw.Generated.Regs.Corpus.R016
import IsLaw.Generated.Regs.Corpus.R019
import IsLaw.Generated.Regs.Corpus.R020
import IsLaw.Generated.Regs.Corpus.R022
import IsLaw.Generated.Regs.Corpus.R027

/-!
# IsLaw.Tests.ParagraphFaultCerts — Tilvísanir til málsgreina sem eru ekki til, sannaðar í kjarnanum

Málsgreinar allra gildandi laga eru formfærðar í `IsLaw/Generated/Laws` eftir auðkennum Lagasafns 158a
(`G7M1`, `G7M2`, …). Því er hægt að sanna í kjarna Lean að tilvísun til málsgreinar sem ekki er til leysist ekki.

Hér eru 46 slík vottorð: 6 tilvísanir milli laga, 2 innan laga og 38 úr reglugerðum til laga.
Hvert vottorð er tvíþætt:

1. `Fault` af tegundinni `.danglingSubdivision` með sönnunargagninu `.missingSub lög "Gx/My"`
   (ekkert ákvæði laganna ber slóð málsgreinarinnar sem vísað er til);
2. `ParagraphGap` sem sýnir samhengið: greinin sem vísað er til er í gildi, málsgreinar hennar 1…k eru
   formfærðar og málsgreinar k+1…m (m = málsgreinin sem vísað er til) eru það ekki. Fjarveran stafar
   því ekki af því að málsgreinar greinarinnar vanti í líkanið.

Vottorð sýnir staðreynd um útgáfuna; það segir ekki til um hvaða málsgrein löggjafinn átti við.
-/

namespace IsLaw.Tests.ParagraphFaultCerts
open IsLaw

open IsLaw.Generated.Laws.S04 (act_IS_A_1980_0046)
open IsLaw.Generated.Laws.S05 (act_IS_A_1985_0034)
open IsLaw.Generated.Laws.S06 (act_IS_A_1988_0050)
open IsLaw.Generated.Laws.S07 (act_IS_A_1991_0040)
open IsLaw.Generated.Laws.S09 (act_IS_A_1996_0090 act_IS_A_1996_0151 act_IS_A_1998_0007)
open IsLaw.Generated.Laws.S10 (act_IS_A_1998_0066)
open IsLaw.Generated.Laws.S11 (act_IS_A_2002_0097 act_IS_A_2002_0161 act_IS_A_2003_0048)
open IsLaw.Generated.Laws.S12 (act_IS_A_2005_0044 act_IS_A_2006_0116 act_IS_A_2007_0041 act_IS_A_2007_0091 act_IS_A_2007_0100)
open IsLaw.Generated.Laws.S13 (act_IS_A_2008_0112 act_IS_A_2008_0121)
open IsLaw.Generated.Laws.S14 (act_IS_A_2013_0061)
open IsLaw.Generated.Laws.S15 (act_IS_A_2016_0075 act_IS_A_2016_0080 act_IS_A_2018_0084 act_IS_A_2019_0077 act_IS_A_2019_0098)
open IsLaw.Generated.Laws.S16 (act_IS_A_2020_0100 act_IS_A_2022_0014)
open IsLaw.Generated.Regs.Corpus.R000 (act_IS_R_1989_0563)
open IsLaw.Generated.Regs.Corpus.R001 (act_IS_R_1993_0593 act_IS_R_1997_0490)
open IsLaw.Generated.Regs.Corpus.R004 (act_IS_R_2003_0834 act_IS_R_2004_0237 act_IS_R_2004_0530 act_IS_R_2004_0554)
open IsLaw.Generated.Regs.Corpus.R005 (act_IS_R_2005_0156 act_IS_R_2005_0339)
open IsLaw.Generated.Regs.Corpus.R007 (act_IS_R_2008_0323 act_IS_R_2008_1100)
open IsLaw.Generated.Regs.Corpus.R008 (act_IS_R_2009_0894 act_IS_R_2009_0945)
open IsLaw.Generated.Regs.Corpus.R012 (act_IS_R_2012_1250)
open IsLaw.Generated.Regs.Corpus.R013 (act_IS_R_2014_0165)
open IsLaw.Generated.Regs.Corpus.R014 (act_IS_R_2014_1185)
open IsLaw.Generated.Regs.Corpus.R015 (act_IS_R_2015_1270 act_IS_R_2016_0226 act_IS_R_2016_0895)
open IsLaw.Generated.Regs.Corpus.R016 (act_IS_R_2016_1250 act_IS_R_2017_0117 act_IS_R_2017_1051)
open IsLaw.Generated.Regs.Corpus.R019 (act_IS_R_2020_0400)
open IsLaw.Generated.Regs.Corpus.R020 (act_IS_R_2021_0376 act_IS_R_2021_0750)
open IsLaw.Generated.Regs.Corpus.R022 (act_IS_R_2022_0690)
open IsLaw.Generated.Regs.Corpus.R027 (act_IS_R_2026_0870)

/-- Samhengi tilvísunar til málsgreinar sem er ekki til: greinin `art` er í gildi, allar slóðir í `present`
(málsgreinar 1…k) eru til og engin slóð í `absent` (málsgreinar k+1…m) er til. -/
structure ParagraphGap where
  act     : Act
  art     : String
  present : List String
  absent  : List String

def ParagraphGap.ok (g : ParagraphGap) : Bool :=
  g.act.live g.art && !g.present.isEmpty && !g.absent.isEmpty &&
  g.present.all g.act.has && g.absent.all (fun p => !g.act.has p)

/-- Sönnunargagn vottorðsins vísar til síðustu slóðarinnar í `absent` (málsgreinarinnar sem vísað er til) í sömu lögum. -/
def ParagraphGap.matches (g : ParagraphGap) (f : Fault) : Bool :=
  match f.evidence with
  | .missingSub a p => a.id == g.act.id && g.absent.getLast? == some p
  | _ => false

def p_xlaw_1996_0151_G5_2006_0116_G7M2 : Fault :=
  { id               := "xlaw_1996_0151_G5_2006_0116_G7M2"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_A_1996_0151, "G5", some 4⟩
    words            := "2. mgr. 7. gr. laga um stjórn fiskveiða"
    evidence         := .missingSub act_IS_A_2006_0116 "G7/M2"
    icelandicSummary := "5. gr. laga nr. 151/1996 vísar til 2. mgr. 7. gr. laga nr. 116/2006, en 7. gr. hefur aðeins eina málsgrein í Lagasafni 158a." }

def g_xlaw_1996_0151_G5_2006_0116_G7M2 : ParagraphGap :=
  ⟨act_IS_A_2006_0116, "G7", ["G7/M1"],
   ["G7/M2"]⟩

def p_xlaw_1996_0151_G6_2006_0116_G7M2 : Fault :=
  { id               := "xlaw_1996_0151_G6_2006_0116_G7M2"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_A_1996_0151, "G6", some 5⟩
    words            := "2. mgr. 7. gr. laga um stjórn fiskveiða"
    evidence         := .missingSub act_IS_A_2006_0116 "G7/M2"
    icelandicSummary := "6. gr. laga nr. 151/1996 vísar til 2. mgr. 7. gr. laga nr. 116/2006, en 7. gr. hefur aðeins eina málsgrein í Lagasafni 158a." }

def g_xlaw_1996_0151_G6_2006_0116_G7M2 : ParagraphGap :=
  ⟨act_IS_A_2006_0116, "G7", ["G7/M1"],
   ["G7/M2"]⟩

def p_xlaw_1998_0066_G11_2020_0100_G11M4 : Fault :=
  { id               := "xlaw_1998_0066_G11_2020_0100_G11M4"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_A_1998_0066, "G11", some 12⟩
    words            := "4. mgr. 11. gr. lyfjalaga"
    evidence         := .missingSub act_IS_A_2020_0100 "G11/M4"
    icelandicSummary := "11. gr. laga nr. 66/1998 vísar til 4. mgr. 11. gr. laga nr. 100/2020, en 11. gr. hefur aðeins þrjár málsgreinar í Lagasafni 158a." }

def g_xlaw_1998_0066_G11_2020_0100_G11M4 : ParagraphGap :=
  ⟨act_IS_A_2020_0100, "G11", ["G11/M1", "G11/M2", "G11/M3"],
   ["G11/M4"]⟩

def p_xlaw_2013_0061_G48_1998_0007_G11M4 : Fault :=
  { id               := "xlaw_2013_0061_G48_1998_0007_G11M4"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_A_2013_0061, "G48", some 70⟩
    words            := "4. mgr. 11. gr. laga um hollustuhætti og mengunarvarnir"
    evidence         := .missingSub act_IS_A_1998_0007 "G11/M4"
    icelandicSummary := "48. gr. laga nr. 61/2013 vísar til 4. mgr. 11. gr. laga nr. 7/1998, en 11. gr. hefur aðeins tvær málsgreinar í Lagasafni 158a." }

def g_xlaw_2013_0061_G48_1998_0007_G11M4 : ParagraphGap :=
  ⟨act_IS_A_1998_0007, "G11", ["G11/M1", "G11/M2"],
   ["G11/M3", "G11/M4"]⟩

def p_xlaw_2018_0084_G2_2020_0100_G7M7 : Fault :=
  { id               := "xlaw_2018_0084_G2_2020_0100_G7M7"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_A_2018_0084, "G2", some 1⟩
    words            := "7. mgr. 7. gr. lyfjalaga"
    evidence         := .missingSub act_IS_A_2020_0100 "G7/M7"
    icelandicSummary := "2. gr. laga nr. 84/2018 vísar til 7. mgr. 7. gr. laga nr. 100/2020, en 7. gr. hefur aðeins tvær málsgreinar í Lagasafni 158a." }

def g_xlaw_2018_0084_G2_2020_0100_G7M7 : ParagraphGap :=
  ⟨act_IS_A_2020_0100, "G7", ["G7/M1", "G7/M2"],
   ["G7/M3", "G7/M4", "G7/M5", "G7/M6", "G7/M7"]⟩

def p_xlaw_2022_0014_G55_2020_0100_G9M3 : Fault :=
  { id               := "xlaw_2022_0014_G55_2020_0100_G9M3"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_A_2022_0014, "G55", some 54⟩
    words            := "3. mgr. 9. gr. lyfjalaga, nr. 100/2020"
    evidence         := .missingSub act_IS_A_2020_0100 "G9/M3"
    icelandicSummary := "55. gr. laga nr. 14/2022 vísar til 3. mgr. 9. gr. laga nr. 100/2020, en 9. gr. hefur aðeins tvær málsgreinar í Lagasafni 158a." }

def g_xlaw_2022_0014_G55_2020_0100_G9M3 : ParagraphGap :=
  ⟨act_IS_A_2020_0100, "G9", ["G9/M1", "G9/M2"],
   ["G9/M3"]⟩

def p_int_1985_0034_G100_G169M2 : Fault :=
  { id               := "int_1985_0034_G100_G169M2"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_A_1985_0034, "G100", some 99⟩
    words            := "2. mgr. 169. gr."
    evidence         := .missingSub act_IS_A_1985_0034 "G169/M2"
    icelandicSummary := "100. gr. laga nr. 34/1985 vísar til 2. mgr. 169. gr. sömu laga, en 169. gr. hefur aðeins eina málsgrein í Lagasafni 158a." }

def g_int_1985_0034_G100_G169M2 : ParagraphGap :=
  ⟨act_IS_A_1985_0034, "G169", ["G169/M1"],
   ["G169/M2"]⟩

def p_int_2003_0048_G19_G23M4 : Fault :=
  { id               := "int_2003_0048_G19_G23M4"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_A_2003_0048, "G19", some 18⟩
    words            := "4. mgr. 23. gr."
    evidence         := .missingSub act_IS_A_2003_0048 "G23/M4"
    icelandicSummary := "19. gr. laga nr. 48/2003 vísar til 4. mgr. 23. gr. sömu laga, en 23. gr. hefur aðeins tvær málsgreinar í Lagasafni 158a." }

def g_int_2003_0048_G19_G23M4 : ParagraphGap :=
  ⟨act_IS_A_2003_0048, "G23", ["G23/M1", "G23/M2"],
   ["G23/M3", "G23/M4"]⟩

def p_rlaw_1989_0563_G6_1988_0050_G47M3 : Fault :=
  { id               := "rlaw_1989_0563_G6_1988_0050_G47M3"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_1989_0563, "G6", some 5⟩
    words            := "3. mgr. 47. gr. laga nr. 50/1988"
    evidence         := .missingSub act_IS_A_1988_0050 "G47/M3"
    icelandicSummary := "6. gr. reglugerðar nr. 563/1989 vísar til 3. mgr. 47. gr. laga nr. 50/1988, en 47. gr. hefur aðeins eina málsgrein í Lagasafni 158a." }

def g_rlaw_1989_0563_G6_1988_0050_G47M3 : ParagraphGap :=
  ⟨act_IS_A_1988_0050, "G47", ["G47/M1"],
   ["G47/M2", "G47/M3"]⟩

def p_rlaw_1993_0593_G4_2005_0044_G44M3 : Fault :=
  { id               := "rlaw_1993_0593_G4_2005_0044_G44M3"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_1993_0593, "G4", some 3⟩
    words            := "3. mgr. 44. gr. samkeppnislaga"
    evidence         := .missingSub act_IS_A_2005_0044 "G44/M3"
    icelandicSummary := "4. gr. reglugerðar nr. 593/1993 vísar til 3. mgr. 44. gr. laga nr. 44/2005, en 44. gr. hefur aðeins eina málsgrein í Lagasafni 158a." }

def g_rlaw_1993_0593_G4_2005_0044_G44M3 : ParagraphGap :=
  ⟨act_IS_A_2005_0044, "G44", ["G44/M1"],
   ["G44/M2", "G44/M3"]⟩

def p_rlaw_1997_0490_G4_1996_0090_G38M5 : Fault :=
  { id               := "rlaw_1997_0490_G4_1996_0090_G38M5"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_1997_0490, "G4", some 3⟩
    words            := "5. mgr. 38. gr. lögreglulaga"
    evidence         := .missingSub act_IS_A_1996_0090 "G38/M5"
    icelandicSummary := "4. gr. reglugerðar nr. 490/1997 vísar til 5. mgr. 38. gr. laga nr. 90/1996, en 38. gr. hefur aðeins tvær málsgreinar í Lagasafni 158a." }

def g_rlaw_1997_0490_G4_1996_0090_G38M5 : ParagraphGap :=
  ⟨act_IS_A_1996_0090, "G38", ["G38/M1", "G38/M2"],
   ["G38/M3", "G38/M4", "G38/M5"]⟩

def p_rlaw_2003_0834_G82_2002_0161_G104M5 : Fault :=
  { id               := "rlaw_2003_0834_G82_2002_0161_G104M5"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2003_0834, "G82", some 81⟩
    words            := "5. mgr. 104. gr. laga nr. 161/2002"
    evidence         := .missingSub act_IS_A_2002_0161 "G104/M5"
    icelandicSummary := "82. gr. reglna nr. 834/2003 vísar til 5. mgr. 104. gr. laga nr. 161/2002, en 104. gr. hefur aðeins fjórar málsgreinar í Lagasafni 158a." }

def g_rlaw_2003_0834_G82_2002_0161_G104M5 : ParagraphGap :=
  ⟨act_IS_A_2002_0161, "G104", ["G104/M1", "G104/M2", "G104/M3", "G104/M4"],
   ["G104/M5"]⟩

def p_rlaw_2004_0237_G3_1991_0040_G1M4 : Fault :=
  { id               := "rlaw_2004_0237_G3_1991_0040_G1M4"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2004_0237, "G3", some 2⟩
    words            := "4. mgr. 1. gr. laga um félagsþjónustu sveitarfélaga"
    evidence         := .missingSub act_IS_A_1991_0040 "G1/M4"
    icelandicSummary := "3. gr. reglna nr. 237/2004 vísar til 4. mgr. 1. gr. laga nr. 40/1991, en 1. gr. hefur aðeins þrjár málsgreinar í Lagasafni 158a." }

def g_rlaw_2004_0237_G3_1991_0040_G1M4 : ParagraphGap :=
  ⟨act_IS_A_1991_0040, "G1", ["G1/M1", "G1/M2", "G1/M3"],
   ["G1/M4"]⟩

def p_rlaw_2004_0530_G7_2002_0161_G84M2 : Fault :=
  { id               := "rlaw_2004_0530_G7_2002_0161_G84M2"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2004_0530, "G7", some 6⟩
    words            := "2. mgr. 84. gr. laga nr. 161/2002"
    evidence         := .missingSub act_IS_A_2002_0161 "G84/M2"
    icelandicSummary := "7. gr. reglna nr. 530/2004 vísar til 2. mgr. 84. gr. laga nr. 161/2002, en 84. gr. hefur aðeins eina málsgrein í Lagasafni 158a." }

def g_rlaw_2004_0530_G7_2002_0161_G84M2 : ParagraphGap :=
  ⟨act_IS_A_2002_0161, "G84", ["G84/M1"],
   ["G84/M2"]⟩

def p_rlaw_2004_0554_G3_1991_0040_G1M4 : Fault :=
  { id               := "rlaw_2004_0554_G3_1991_0040_G1M4"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2004_0554, "G3", some 2⟩
    words            := "4. mgr. 1. gr. laga um félagsþjónustu sveitarfélaga"
    evidence         := .missingSub act_IS_A_1991_0040 "G1/M4"
    icelandicSummary := "3. gr. reglna nr. 554/2004 vísar til 4. mgr. 1. gr. laga nr. 40/1991, en 1. gr. hefur aðeins þrjár málsgreinar í Lagasafni 158a." }

def g_rlaw_2004_0554_G3_1991_0040_G1M4 : ParagraphGap :=
  ⟨act_IS_A_1991_0040, "G1", ["G1/M1", "G1/M2", "G1/M3"],
   ["G1/M4"]⟩

def p_rlaw_2005_0156_G1_2002_0161_G84M5 : Fault :=
  { id               := "rlaw_2005_0156_G1_2002_0161_G84M5"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2005_0156, "G1", some 0⟩
    words            := "5. mgr. 84. gr. laga nr. 161/2002"
    evidence         := .missingSub act_IS_A_2002_0161 "G84/M5"
    icelandicSummary := "1. gr. reglna nr. 156/2005 vísar til 5. mgr. 84. gr. laga nr. 161/2002, en 84. gr. hefur aðeins eina málsgrein í Lagasafni 158a." }

def g_rlaw_2005_0156_G1_2002_0161_G84M5 : ParagraphGap :=
  ⟨act_IS_A_2002_0161, "G84", ["G84/M1"],
   ["G84/M2", "G84/M3", "G84/M4", "G84/M5"]⟩

def p_rlaw_2005_0339_G34_2002_0097_G7M4 : Fault :=
  { id               := "rlaw_2005_0339_G34_2002_0097_G7M4"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2005_0339, "G34", some 33⟩
    words            := "4. mgr. 7. gr. laga nr. 97/2002"
    evidence         := .missingSub act_IS_A_2002_0097 "G7/M4"
    icelandicSummary := "34. gr. reglugerðar nr. 339/2005 vísar til 4. mgr. 7. gr. laga nr. 97/2002, en 7. gr. hefur aðeins tvær málsgreinar í Lagasafni 158a." }

def g_rlaw_2005_0339_G34_2002_0097_G7M4 : ParagraphGap :=
  ⟨act_IS_A_2002_0097, "G7", ["G7/M1", "G7/M2"],
   ["G7/M3", "G7/M4"]⟩

def p_rlaw_2005_0339_G34_2002_0097_G13M8 : Fault :=
  { id               := "rlaw_2005_0339_G34_2002_0097_G13M8"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2005_0339, "G34", some 33⟩
    words            := "8. mgr. 13. gr. laga nr. 97/2002"
    evidence         := .missingSub act_IS_A_2002_0097 "G13/M8"
    icelandicSummary := "34. gr. reglugerðar nr. 339/2005 vísar til 8. mgr. 13. gr. laga nr. 97/2002, en 13. gr. hefur aðeins 5 málsgreinar í Lagasafni 158a." }

def g_rlaw_2005_0339_G34_2002_0097_G13M8 : ParagraphGap :=
  ⟨act_IS_A_2002_0097, "G13", ["G13/M1", "G13/M2", "G13/M3", "G13/M4", "G13/M5"],
   ["G13/M6", "G13/M7", "G13/M8"]⟩

def p_rlaw_2008_0323_G2_2007_0091_G4M2 : Fault :=
  { id               := "rlaw_2008_0323_G2_2007_0091_G4M2"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2008_0323, "G2", some 1⟩
    words            := "2. mgr. 4. gr. laga nr. 91/2007"
    evidence         := .missingSub act_IS_A_2007_0091 "G4/M2"
    icelandicSummary := "2. gr. reglna nr. 323/2008 vísar til 2. mgr. 4. gr. laga nr. 91/2007, en 4. gr. hefur aðeins eina málsgrein í Lagasafni 158a." }

def g_rlaw_2008_0323_G2_2007_0091_G4M2 : ParagraphGap :=
  ⟨act_IS_A_2007_0091, "G4", ["G4/M1"],
   ["G4/M2"]⟩

def p_rlaw_2008_1100_G1_2007_0041_G8M8 : Fault :=
  { id               := "rlaw_2008_1100_G1_2007_0041_G8M8"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2008_1100, "G1", some 0⟩
    words            := "8. mgr. 8. gr. laga nr. 41/2007"
    evidence         := .missingSub act_IS_A_2007_0041 "G8/M8"
    icelandicSummary := "1. gr. reglna nr. 1100/2008 vísar til 8. mgr. 8. gr. laga nr. 41/2007, en 8. gr. hefur aðeins fjórar málsgreinar í Lagasafni 158a." }

def g_rlaw_2008_1100_G1_2007_0041_G8M8 : ParagraphGap :=
  ⟨act_IS_A_2007_0041, "G8", ["G8/M1", "G8/M2", "G8/M3", "G8/M4"],
   ["G8/M5", "G8/M6", "G8/M7", "G8/M8"]⟩

def p_rlaw_2009_0894_G2_2008_0121_G3M4 : Fault :=
  { id               := "rlaw_2009_0894_G2_2008_0121_G3M4"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2009_0894, "G2", some 1⟩
    words            := "4. mgr. 3. gr. laga nr. 121/2008"
    evidence         := .missingSub act_IS_A_2008_0121 "G3/M4"
    icelandicSummary := "2. gr. reglugerðar nr. 894/2009 vísar til 4. mgr. 3. gr. laga nr. 121/2008, en 3. gr. hefur aðeins eina málsgrein í Lagasafni 158a." }

def g_rlaw_2009_0894_G2_2008_0121_G3M4 : ParagraphGap :=
  ⟨act_IS_A_2008_0121, "G3", ["G3/M1"],
   ["G3/M2", "G3/M3", "G3/M4"]⟩

def p_rlaw_2009_0894_G6_2008_0121_G6M4 : Fault :=
  { id               := "rlaw_2009_0894_G6_2008_0121_G6M4"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2009_0894, "G6", some 5⟩
    words            := "4. mgr. 6. gr. laga nr. 121/2008"
    evidence         := .missingSub act_IS_A_2008_0121 "G6/M4"
    icelandicSummary := "6. gr. reglugerðar nr. 894/2009 vísar til 4. mgr. 6. gr. laga nr. 121/2008, en 6. gr. hefur aðeins tvær málsgreinar í Lagasafni 158a." }

def g_rlaw_2009_0894_G6_2008_0121_G6M4 : ParagraphGap :=
  ⟨act_IS_A_2008_0121, "G6", ["G6/M1", "G6/M2"],
   ["G6/M3", "G6/M4"]⟩

def p_rlaw_2009_0945_G17_2007_0100_G63M6 : Fault :=
  { id               := "rlaw_2009_0945_G17_2007_0100_G63M6"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2009_0945, "G17", some 16⟩
    words            := "6. mgr. 63. gr. laga nr. 100/2007"
    evidence         := .missingSub act_IS_A_2007_0100 "G63/M6"
    icelandicSummary := "17. gr. reglugerðar nr. 945/2009 vísar til 6. mgr. 63. gr. laga nr. 100/2007, en 63. gr. hefur aðeins eina málsgrein í Lagasafni 158a." }

def g_rlaw_2009_0945_G17_2007_0100_G63M6 : ParagraphGap :=
  ⟨act_IS_A_2007_0100, "G63", ["G63/M1"],
   ["G63/M2", "G63/M3", "G63/M4", "G63/M5", "G63/M6"]⟩

def p_rlaw_2012_1250_G2_2002_0161_G84M4 : Fault :=
  { id               := "rlaw_2012_1250_G2_2002_0161_G84M4"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2012_1250, "G2", some 1⟩
    words            := "4. mgr. 84. gr. laga nr. 161/2002"
    evidence         := .missingSub act_IS_A_2002_0161 "G84/M4"
    icelandicSummary := "2. gr. reglna nr. 1250/2012 vísar til 4. mgr. 84. gr. laga nr. 161/2002, en 84. gr. hefur aðeins eina málsgrein í Lagasafni 158a." }

def g_rlaw_2012_1250_G2_2002_0161_G84M4 : ParagraphGap :=
  ⟨act_IS_A_2002_0161, "G84", ["G84/M1"],
   ["G84/M2", "G84/M3", "G84/M4"]⟩

def p_rlaw_2012_1250_G3_2002_0161_G84M4 : Fault :=
  { id               := "rlaw_2012_1250_G3_2002_0161_G84M4"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2012_1250, "G3", some 2⟩
    words            := "4. mgr. 84. gr. laga nr. 161/2002"
    evidence         := .missingSub act_IS_A_2002_0161 "G84/M4"
    icelandicSummary := "3. gr. reglna nr. 1250/2012 vísar til 4. mgr. 84. gr. laga nr. 161/2002, en 84. gr. hefur aðeins eina málsgrein í Lagasafni 158a." }

def g_rlaw_2012_1250_G3_2002_0161_G84M4 : ParagraphGap :=
  ⟨act_IS_A_2002_0161, "G84", ["G84/M1"],
   ["G84/M2", "G84/M3", "G84/M4"]⟩

def p_rlaw_2012_1250_G4_2002_0161_G84M4 : Fault :=
  { id               := "rlaw_2012_1250_G4_2002_0161_G84M4"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2012_1250, "G4", some 3⟩
    words            := "4. mgr. 84. gr. laga nr. 161/2002"
    evidence         := .missingSub act_IS_A_2002_0161 "G84/M4"
    icelandicSummary := "4. gr. reglna nr. 1250/2012 vísar til 4. mgr. 84. gr. laga nr. 161/2002, en 84. gr. hefur aðeins eina málsgrein í Lagasafni 158a." }

def g_rlaw_2012_1250_G4_2002_0161_G84M4 : ParagraphGap :=
  ⟨act_IS_A_2002_0161, "G84", ["G84/M1"],
   ["G84/M2", "G84/M3", "G84/M4"]⟩

def p_rlaw_2012_1250_G6_2002_0161_G84M10 : Fault :=
  { id               := "rlaw_2012_1250_G6_2002_0161_G84M10"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2012_1250, "G6", some 5⟩
    words            := "10. mgr. 84. gr. laga nr. 161/2002"
    evidence         := .missingSub act_IS_A_2002_0161 "G84/M10"
    icelandicSummary := "6. gr. reglna nr. 1250/2012 vísar til 10. mgr. 84. gr. laga nr. 161/2002, en 84. gr. hefur aðeins eina málsgrein í Lagasafni 158a." }

def g_rlaw_2012_1250_G6_2002_0161_G84M10 : ParagraphGap :=
  ⟨act_IS_A_2002_0161, "G84", ["G84/M1"],
   ["G84/M2", "G84/M3", "G84/M4", "G84/M5", "G84/M6", "G84/M7", "G84/M8", "G84/M9", "G84/M10"]⟩

def p_rlaw_2014_0165_G30_2002_0161_G84M3 : Fault :=
  { id               := "rlaw_2014_0165_G30_2002_0161_G84M3"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2014_0165, "G30", some 29⟩
    words            := "3. mgr. 84. gr. laga nr. 161/2002"
    evidence         := .missingSub act_IS_A_2002_0161 "G84/M3"
    icelandicSummary := "30. gr. reglna nr. 165/2014 vísar til 3. mgr. 84. gr. laga nr. 161/2002, en 84. gr. hefur aðeins eina málsgrein í Lagasafni 158a." }

def g_rlaw_2014_0165_G30_2002_0161_G84M3 : ParagraphGap :=
  ⟨act_IS_A_2002_0161, "G84", ["G84/M1"],
   ["G84/M2", "G84/M3"]⟩

def p_rlaw_2014_1185_G6_2008_0112_G24M2 : Fault :=
  { id               := "rlaw_2014_1185_G6_2008_0112_G24M2"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2014_1185, "G6", some 5⟩
    words            := "2. mgr. 24. gr. laga nr. 112/2008"
    evidence         := .missingSub act_IS_A_2008_0112 "G24/M2"
    icelandicSummary := "6. gr. reglugerðar nr. 1185/2014 vísar til 2. mgr. 24. gr. laga nr. 112/2008, en 24. gr. hefur aðeins eina málsgrein í Lagasafni 158a." }

def g_rlaw_2014_1185_G6_2008_0112_G24M2 : ParagraphGap :=
  ⟨act_IS_A_2008_0112, "G24", ["G24/M1"],
   ["G24/M2"]⟩

def p_rlaw_2015_1270_G2_2002_0161_G84M5 : Fault :=
  { id               := "rlaw_2015_1270_G2_2002_0161_G84M5"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2015_1270, "G2", some 1⟩
    words            := "5. mgr. 84. gr. laga um fjármálafyrirtæki"
    evidence         := .missingSub act_IS_A_2002_0161 "G84/M5"
    icelandicSummary := "2. gr. reglna nr. 1270/2015 vísar til 5. mgr. 84. gr. laga nr. 161/2002, en 84. gr. hefur aðeins eina málsgrein í Lagasafni 158a." }

def g_rlaw_2015_1270_G2_2002_0161_G84M5 : ParagraphGap :=
  ⟨act_IS_A_2002_0161, "G84", ["G84/M1"],
   ["G84/M2", "G84/M3", "G84/M4", "G84/M5"]⟩

def p_rlaw_2015_1270_G3_2002_0161_G84M5 : Fault :=
  { id               := "rlaw_2015_1270_G3_2002_0161_G84M5"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2015_1270, "G3", some 2⟩
    words            := "5. mgr. 84. gr. laga um fjármálafyrirtæki"
    evidence         := .missingSub act_IS_A_2002_0161 "G84/M5"
    icelandicSummary := "3. gr. reglna nr. 1270/2015 vísar til 5. mgr. 84. gr. laga nr. 161/2002, en 84. gr. hefur aðeins eina málsgrein í Lagasafni 158a." }

def g_rlaw_2015_1270_G3_2002_0161_G84M5 : ParagraphGap :=
  ⟨act_IS_A_2002_0161, "G84", ["G84/M1"],
   ["G84/M2", "G84/M3", "G84/M4", "G84/M5"]⟩

def p_rlaw_2015_1270_G5_2002_0161_G84M4 : Fault :=
  { id               := "rlaw_2015_1270_G5_2002_0161_G84M4"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2015_1270, "G5", some 4⟩
    words            := "4. mgr. 84. gr. laga um fjármálafyrirtæki, nr. 161/2002"
    evidence         := .missingSub act_IS_A_2002_0161 "G84/M4"
    icelandicSummary := "5. gr. reglna nr. 1270/2015 vísar til 4. mgr. 84. gr. laga nr. 161/2002, en 84. gr. hefur aðeins eina málsgrein í Lagasafni 158a." }

def g_rlaw_2015_1270_G5_2002_0161_G84M4 : ParagraphGap :=
  ⟨act_IS_A_2002_0161, "G84", ["G84/M1"],
   ["G84/M2", "G84/M3", "G84/M4"]⟩

def p_rlaw_2015_1270_G9_2002_0161_G84AM7 : Fault :=
  { id               := "rlaw_2015_1270_G9_2002_0161_G84AM7"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2015_1270, "G9", some 8⟩
    words            := "7. mgr. 84. gr. a laga um fjármálafyrirtæki nr. 161/2002"
    evidence         := .missingSub act_IS_A_2002_0161 "G84A/M7"
    icelandicSummary := "9. gr. reglna nr. 1270/2015 vísar til 7. mgr. 84. gr. a laga nr. 161/2002, en 84. gr. a hefur aðeins eina málsgrein í Lagasafni 158a." }

def g_rlaw_2015_1270_G9_2002_0161_G84AM7 : ParagraphGap :=
  ⟨act_IS_A_2002_0161, "G84A", ["G84A/M1"],
   ["G84A/M2", "G84A/M3", "G84A/M4", "G84A/M5", "G84A/M6", "G84A/M7"]⟩

def p_rlaw_2016_0226_G6_2007_0041_G8M7 : Fault :=
  { id               := "rlaw_2016_0226_G6_2007_0041_G8M7"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2016_0226, "G6", some 5⟩
    words            := "7. mgr. 8. gr. laga nr. 41/2007"
    evidence         := .missingSub act_IS_A_2007_0041 "G8/M7"
    icelandicSummary := "6. gr. reglugerðar nr. 226/2016 vísar til 7. mgr. 8. gr. laga nr. 41/2007, en 8. gr. hefur aðeins fjórar málsgreinar í Lagasafni 158a." }

def g_rlaw_2016_0226_G6_2007_0041_G8M7 : ParagraphGap :=
  ⟨act_IS_A_2007_0041, "G8", ["G8/M1", "G8/M2", "G8/M3", "G8/M4"],
   ["G8/M5", "G8/M6", "G8/M7"]⟩

def p_rlaw_2016_0895_G9_2019_0077_G68M6 : Fault :=
  { id               := "rlaw_2016_0895_G9_2019_0077_G68M6"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2016_0895, "G9", some 8⟩
    words            := "6. mgr. 68. gr. umferðarlaga"
    evidence         := .missingSub act_IS_A_2019_0077 "G68/M6"
    icelandicSummary := "9. gr. reglna nr. 895/2016 vísar til 6. mgr. 68. gr. laga nr. 77/2019, en 68. gr. hefur aðeins 5 málsgreinar í Lagasafni 158a." }

def g_rlaw_2016_0895_G9_2019_0077_G68M6 : ParagraphGap :=
  ⟨act_IS_A_2019_0077, "G68", ["G68/M1", "G68/M2", "G68/M3", "G68/M4", "G68/M5"],
   ["G68/M6"]⟩

def p_rlaw_2016_1250_G1_2007_0100_G48M5 : Fault :=
  { id               := "rlaw_2016_1250_G1_2007_0100_G48M5"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2016_1250, "G1", some 0⟩
    words            := "5. mgr. 48. gr. laga nr. 100/2007"
    evidence         := .missingSub act_IS_A_2007_0100 "G48/M5"
    icelandicSummary := "1. gr. reglugerðar nr. 1250/2016 vísar til 5. mgr. 48. gr. laga nr. 100/2007, en 48. gr. hefur aðeins fjórar málsgreinar í Lagasafni 158a." }

def g_rlaw_2016_1250_G1_2007_0100_G48M5 : ParagraphGap :=
  ⟨act_IS_A_2007_0100, "G48", ["G48/M1", "G48/M2", "G48/M3", "G48/M4"],
   ["G48/M5"]⟩

def p_rlaw_2016_1250_G2_2007_0100_G48M5 : Fault :=
  { id               := "rlaw_2016_1250_G2_2007_0100_G48M5"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2016_1250, "G2", some 1⟩
    words            := "5. mgr. 48. gr. laga nr. 100/2007"
    evidence         := .missingSub act_IS_A_2007_0100 "G48/M5"
    icelandicSummary := "2. gr. reglugerðar nr. 1250/2016 vísar til 5. mgr. 48. gr. laga nr. 100/2007, en 48. gr. hefur aðeins fjórar málsgreinar í Lagasafni 158a." }

def g_rlaw_2016_1250_G2_2007_0100_G48M5 : ParagraphGap :=
  ⟨act_IS_A_2007_0100, "G48", ["G48/M1", "G48/M2", "G48/M3", "G48/M4"],
   ["G48/M5"]⟩

def p_rlaw_2016_1250_G3_2007_0100_G48M8 : Fault :=
  { id               := "rlaw_2016_1250_G3_2007_0100_G48M8"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2016_1250, "G3", some 2⟩
    words            := "8. mgr. 48. gr. laga um almannatryggingar"
    evidence         := .missingSub act_IS_A_2007_0100 "G48/M8"
    icelandicSummary := "3. gr. reglugerðar nr. 1250/2016 vísar til 8. mgr. 48. gr. laga nr. 100/2007, en 48. gr. hefur aðeins fjórar málsgreinar í Lagasafni 158a." }

def g_rlaw_2016_1250_G3_2007_0100_G48M8 : ParagraphGap :=
  ⟨act_IS_A_2007_0100, "G48", ["G48/M1", "G48/M2", "G48/M3", "G48/M4"],
   ["G48/M5", "G48/M6", "G48/M7", "G48/M8"]⟩

def p_rlaw_2017_0117_G5_2016_0075_G17M5 : Fault :=
  { id               := "rlaw_2017_0117_G5_2016_0075_G17M5"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2017_0117, "G5", some 4⟩
    words            := "5. mgr. 17. gr. laga nr. 75/2016"
    evidence         := .missingSub act_IS_A_2016_0075 "G17/M5"
    icelandicSummary := "5. gr. reglna nr. 117/2017 vísar til 5. mgr. 17. gr. laga nr. 75/2016, en 17. gr. hefur aðeins fjórar málsgreinar í Lagasafni 158a." }

def g_rlaw_2017_0117_G5_2016_0075_G17M5 : ParagraphGap :=
  ⟨act_IS_A_2016_0075, "G17", ["G17/M1", "G17/M2", "G17/M3", "G17/M4"],
   ["G17/M5"]⟩

def p_rlaw_2017_1051_G14_1980_0046_G65AM4 : Fault :=
  { id               := "rlaw_2017_1051_G14_1980_0046_G65AM4"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2017_1051, "G14", some 13⟩
    words            := "4. mgr. 65. gr. a laga nr. 46/1980"
    evidence         := .missingSub act_IS_A_1980_0046 "G65A/M4"
    icelandicSummary := "14. gr. reglugerðar nr. 1051/2017 vísar til 4. mgr. 65. gr. a laga nr. 46/1980, en 65. gr. a hefur aðeins þrjár málsgreinar í Lagasafni 158a." }

def g_rlaw_2017_1051_G14_1980_0046_G65AM4 : ParagraphGap :=
  ⟨act_IS_A_1980_0046, "G65A", ["G65A/M1", "G65A/M2", "G65A/M3"],
   ["G65A/M4"]⟩

def p_rlaw_2020_0400_G8_2019_0098_G16M4 : Fault :=
  { id               := "rlaw_2020_0400_G8_2019_0098_G16M4"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2020_0400, "G8", some 7⟩
    words            := "4. mgr. 16. gr. laga um póstþjónustu"
    evidence         := .missingSub act_IS_A_2019_0098 "G16/M4"
    icelandicSummary := "8. gr. reglugerðar nr. 400/2020 vísar til 4. mgr. 16. gr. laga nr. 98/2019, en 16. gr. hefur aðeins tvær málsgreinar í Lagasafni 158a." }

def g_rlaw_2020_0400_G8_2019_0098_G16M4 : ParagraphGap :=
  ⟨act_IS_A_2019_0098, "G16", ["G16/M1", "G16/M2"],
   ["G16/M3", "G16/M4"]⟩

def p_rlaw_2021_0376_G4_2002_0161_G109FM2 : Fault :=
  { id               := "rlaw_2021_0376_G4_2002_0161_G109FM2"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2021_0376, "G4", some 3⟩
    words            := "2. mgr. 109. gr. f laga um fjármálafyrirtæki, nr. 161/2002"
    evidence         := .missingSub act_IS_A_2002_0161 "G109F/M2"
    icelandicSummary := "4. gr. reglna nr. 376/2021 vísar til 2. mgr. 109. gr. f laga nr. 161/2002, en 109. gr. f hefur aðeins eina málsgrein í Lagasafni 158a." }

def g_rlaw_2021_0376_G4_2002_0161_G109FM2 : ParagraphGap :=
  ⟨act_IS_A_2002_0161, "G109F", ["G109F/M1"],
   ["G109F/M2"]⟩

def p_rlaw_2021_0750_G3_2002_0161_G86M8 : Fault :=
  { id               := "rlaw_2021_0750_G3_2002_0161_G86M8"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2021_0750, "G3", some 2⟩
    words            := "8. mgr. 86. gr. laga um fjármálafyrirtæki, nr. 161/2002"
    evidence         := .missingSub act_IS_A_2002_0161 "G86/M8"
    icelandicSummary := "3. gr. reglna nr. 750/2021 vísar til 8. mgr. 86. gr. laga nr. 161/2002, en 86. gr. hefur aðeins eina málsgrein í Lagasafni 158a." }

def g_rlaw_2021_0750_G3_2002_0161_G86M8 : ParagraphGap :=
  ⟨act_IS_A_2002_0161, "G86", ["G86/M1"],
   ["G86/M2", "G86/M3", "G86/M4", "G86/M5", "G86/M6", "G86/M7", "G86/M8"]⟩

def p_rlaw_2021_0750_G16_2002_0161_G83M3 : Fault :=
  { id               := "rlaw_2021_0750_G16_2002_0161_G83M3"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2021_0750, "G16", some 15⟩
    words            := "3. mgr. 83. gr. laga um fjármálafyrirtæki"
    evidence         := .missingSub act_IS_A_2002_0161 "G83/M3"
    icelandicSummary := "16. gr. reglna nr. 750/2021 vísar til 3. mgr. 83. gr. laga nr. 161/2002, en 83. gr. hefur aðeins eina málsgrein í Lagasafni 158a." }

def g_rlaw_2021_0750_G16_2002_0161_G83M3 : ParagraphGap :=
  ⟨act_IS_A_2002_0161, "G83", ["G83/M1"],
   ["G83/M2", "G83/M3"]⟩

def p_rlaw_2022_0690_G18_2016_0080_G18M4 : Fault :=
  { id               := "rlaw_2022_0690_G18_2016_0080_G18M4"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2022_0690, "G18", some 17⟩
    words            := "4. mgr. 18. gr. laga um útlendinga nr. 80/2016"
    evidence         := .missingSub act_IS_A_2016_0080 "G18/M4"
    icelandicSummary := "18. gr. reglna nr. 690/2022 vísar til 4. mgr. 18. gr. laga nr. 80/2016, en 18. gr. hefur aðeins þrjár málsgreinar í Lagasafni 158a." }

def g_rlaw_2022_0690_G18_2016_0080_G18M4 : ParagraphGap :=
  ⟨act_IS_A_2016_0080, "G18", ["G18/M1", "G18/M2", "G18/M3"],
   ["G18/M4"]⟩

def p_rlaw_2026_0870_G19_1996_0151_G14M3 : Fault :=
  { id               := "rlaw_2026_0870_G19_1996_0151_G14M3"
    kind             := .danglingSubdivision
    families         := [.reference]
    bindingness      := .editorialComp
    outcome          := .proved
    site             := ⟨act_IS_R_2026_0870, "G19", some 18⟩
    words            := "3. mgr. 14. gr. laga nr. 151/1996"
    evidence         := .missingSub act_IS_A_1996_0151 "G14/M3"
    icelandicSummary := "19. gr. reglugerðar nr. 870/2026 vísar til 3. mgr. 14. gr. laga nr. 151/1996, en 14. gr. hefur aðeins tvær málsgreinar í Lagasafni 158a." }

def g_rlaw_2026_0870_G19_1996_0151_G14M3 : ParagraphGap :=
  ⟨act_IS_A_1996_0151, "G14", ["G14/M1", "G14/M2"],
   ["G14/M3"]⟩

def paragraphFaultCerts : List Fault :=
  [ p_xlaw_1996_0151_G5_2006_0116_G7M2,
    p_xlaw_1996_0151_G6_2006_0116_G7M2,
    p_xlaw_1998_0066_G11_2020_0100_G11M4,
    p_xlaw_2013_0061_G48_1998_0007_G11M4,
    p_xlaw_2018_0084_G2_2020_0100_G7M7,
    p_xlaw_2022_0014_G55_2020_0100_G9M3,
    p_int_1985_0034_G100_G169M2,
    p_int_2003_0048_G19_G23M4,
    p_rlaw_1989_0563_G6_1988_0050_G47M3,
    p_rlaw_1993_0593_G4_2005_0044_G44M3,
    p_rlaw_1997_0490_G4_1996_0090_G38M5,
    p_rlaw_2003_0834_G82_2002_0161_G104M5,
    p_rlaw_2004_0237_G3_1991_0040_G1M4,
    p_rlaw_2004_0530_G7_2002_0161_G84M2,
    p_rlaw_2004_0554_G3_1991_0040_G1M4,
    p_rlaw_2005_0156_G1_2002_0161_G84M5,
    p_rlaw_2005_0339_G34_2002_0097_G7M4,
    p_rlaw_2005_0339_G34_2002_0097_G13M8,
    p_rlaw_2008_0323_G2_2007_0091_G4M2,
    p_rlaw_2008_1100_G1_2007_0041_G8M8,
    p_rlaw_2009_0894_G2_2008_0121_G3M4,
    p_rlaw_2009_0894_G6_2008_0121_G6M4,
    p_rlaw_2009_0945_G17_2007_0100_G63M6,
    p_rlaw_2012_1250_G2_2002_0161_G84M4,
    p_rlaw_2012_1250_G3_2002_0161_G84M4,
    p_rlaw_2012_1250_G4_2002_0161_G84M4,
    p_rlaw_2012_1250_G6_2002_0161_G84M10,
    p_rlaw_2014_0165_G30_2002_0161_G84M3,
    p_rlaw_2014_1185_G6_2008_0112_G24M2,
    p_rlaw_2015_1270_G2_2002_0161_G84M5,
    p_rlaw_2015_1270_G3_2002_0161_G84M5,
    p_rlaw_2015_1270_G5_2002_0161_G84M4,
    p_rlaw_2015_1270_G9_2002_0161_G84AM7,
    p_rlaw_2016_0226_G6_2007_0041_G8M7,
    p_rlaw_2016_0895_G9_2019_0077_G68M6,
    p_rlaw_2016_1250_G1_2007_0100_G48M5,
    p_rlaw_2016_1250_G2_2007_0100_G48M5,
    p_rlaw_2016_1250_G3_2007_0100_G48M8,
    p_rlaw_2017_0117_G5_2016_0075_G17M5,
    p_rlaw_2017_1051_G14_1980_0046_G65AM4,
    p_rlaw_2020_0400_G8_2019_0098_G16M4,
    p_rlaw_2021_0376_G4_2002_0161_G109FM2,
    p_rlaw_2021_0750_G3_2002_0161_G86M8,
    p_rlaw_2021_0750_G16_2002_0161_G83M3,
    p_rlaw_2022_0690_G18_2016_0080_G18M4,
    p_rlaw_2026_0870_G19_1996_0151_G14M3 ]

def paragraphGaps : List ParagraphGap :=
  [ g_xlaw_1996_0151_G5_2006_0116_G7M2,
    g_xlaw_1996_0151_G6_2006_0116_G7M2,
    g_xlaw_1998_0066_G11_2020_0100_G11M4,
    g_xlaw_2013_0061_G48_1998_0007_G11M4,
    g_xlaw_2018_0084_G2_2020_0100_G7M7,
    g_xlaw_2022_0014_G55_2020_0100_G9M3,
    g_int_1985_0034_G100_G169M2,
    g_int_2003_0048_G19_G23M4,
    g_rlaw_1989_0563_G6_1988_0050_G47M3,
    g_rlaw_1993_0593_G4_2005_0044_G44M3,
    g_rlaw_1997_0490_G4_1996_0090_G38M5,
    g_rlaw_2003_0834_G82_2002_0161_G104M5,
    g_rlaw_2004_0237_G3_1991_0040_G1M4,
    g_rlaw_2004_0530_G7_2002_0161_G84M2,
    g_rlaw_2004_0554_G3_1991_0040_G1M4,
    g_rlaw_2005_0156_G1_2002_0161_G84M5,
    g_rlaw_2005_0339_G34_2002_0097_G7M4,
    g_rlaw_2005_0339_G34_2002_0097_G13M8,
    g_rlaw_2008_0323_G2_2007_0091_G4M2,
    g_rlaw_2008_1100_G1_2007_0041_G8M8,
    g_rlaw_2009_0894_G2_2008_0121_G3M4,
    g_rlaw_2009_0894_G6_2008_0121_G6M4,
    g_rlaw_2009_0945_G17_2007_0100_G63M6,
    g_rlaw_2012_1250_G2_2002_0161_G84M4,
    g_rlaw_2012_1250_G3_2002_0161_G84M4,
    g_rlaw_2012_1250_G4_2002_0161_G84M4,
    g_rlaw_2012_1250_G6_2002_0161_G84M10,
    g_rlaw_2014_0165_G30_2002_0161_G84M3,
    g_rlaw_2014_1185_G6_2008_0112_G24M2,
    g_rlaw_2015_1270_G2_2002_0161_G84M5,
    g_rlaw_2015_1270_G3_2002_0161_G84M5,
    g_rlaw_2015_1270_G5_2002_0161_G84M4,
    g_rlaw_2015_1270_G9_2002_0161_G84AM7,
    g_rlaw_2016_0226_G6_2007_0041_G8M7,
    g_rlaw_2016_0895_G9_2019_0077_G68M6,
    g_rlaw_2016_1250_G1_2007_0100_G48M5,
    g_rlaw_2016_1250_G2_2007_0100_G48M5,
    g_rlaw_2016_1250_G3_2007_0100_G48M8,
    g_rlaw_2017_0117_G5_2016_0075_G17M5,
    g_rlaw_2017_1051_G14_1980_0046_G65AM4,
    g_rlaw_2020_0400_G8_2019_0098_G16M4,
    g_rlaw_2021_0376_G4_2002_0161_G109FM2,
    g_rlaw_2021_0750_G3_2002_0161_G86M8,
    g_rlaw_2021_0750_G16_2002_0161_G83M3,
    g_rlaw_2022_0690_G18_2016_0080_G18M4,
    g_rlaw_2026_0870_G19_1996_0151_G14M3 ]

theorem paragraph_fault_certs_count : paragraphFaultCerts.length = 46 := rfl

theorem paragraph_fault_certs_ok : paragraphFaultCerts.all Fault.ok = true := by
  decide +kernel

theorem paragraph_fault_certs_all_proved :
    paragraphFaultCerts.all (fun f => f.outcome == .proved && f.evidence.isProved) = true := by
  decide +kernel

theorem paragraph_gaps_ok : paragraphGaps.all ParagraphGap.ok = true := by
  decide +kernel

theorem paragraph_gaps_match :
    (paragraphGaps.zip paragraphFaultCerts).all (fun (g, f) => g.matches f) = true := by
  decide +kernel

end IsLaw.Tests.ParagraphFaultCerts
