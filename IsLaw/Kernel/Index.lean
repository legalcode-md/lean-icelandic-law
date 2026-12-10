import IsLaw.Kernel.Basic

/-!
# IsLaw.Kernel.Index — Röðuð skrá í sneiðum og sannanleg fjarvera

Til að sanna að lög eða reglugerð sem vísað er til sé hvergi að finna í skyndimynd útgáfu
þarf tvær staðreyndir:
1. **Fjarvera úr sneið**: tölulegur lykill gerningsins (`year * 10000 + nr`) kemur ekki fyrir í
   viðeigandi raðaðri sneið (eða sneiðum).
2. **Þekja birgðaskrár**: sneiðarnar eru stranglega keðjaðar (ekkert bil milli marka sneiða)
   og sammengi þeirra er jafnt yfirlýstri birgðaskrá útgáfunnar (`CorpusIndex.ok`).

Notkun heiltölulykla (`year * 10000 + nr`, t.d. `20100160` fyrir `lög nr. 160/2010`) kemur í veg fyrir
samanburð UTF-8-bæta á kjarnastigi og heldur sönnunum á skrá yfir allt safnið hröðum og minnisléttum.
-/

namespace IsLaw

/-- Ein röðuð sneið lykla gerninga (`year * 10000 + nr`) fyrir eina deild Stjórnartíðinda. -/
structure IndexShard where
  series  : GazetteSeries
  prevMax : Nat           -- 0 fyrir fyrstu sneið; annars síðasti lykill fyrri sneiðar
  nextMin : Nat           -- 0 fyrir síðustu sneið; annars fyrsti lykill næstu sneiðar
  keys    : List Nat      -- stranglega vaxandi lyklar gerninga (`19440033`, `20100160`, ...)
  deriving DecidableEq, Repr, Inhabited

/-- Kannar hvort listi `Nat`-lykla sé stranglega vaxandi. -/
def strictlySortedNat : List Nat → Bool
  | [] => true
  | [_] => true
  | a :: b :: t => decide (a < b) && strictlySortedNat (b :: t)

namespace IndexShard

def firstKey (s : IndexShard) : Nat := s.keys.head?.getD 0
def lastKey (s : IndexShard) : Nat := s.keys.getLast?.getD 0

/-- Sneið er gild innbyrðis þá og því aðeins að hún sé ekki tóm, lyklar jákvæðir og stranglega raðaðir. -/
def ok (s : IndexShard) : Bool :=
  !s.keys.isEmpty && decide (0 < s.firstKey) && strictlySortedNat s.keys

/-- Tengir `IndexShard` beint við `Act`-skilgreiningarnar í sömu sneiðareiningu:
    sérhver gerningur tilheyrir `s.series` og listinn yfir `numKey` er orðrétt jafn `s.keys`. -/
def matchesActs (s : IndexShard) (acts : List Act) : Bool :=
  acts.all (fun a => a.id.series == s.series) &&
  acts.map (fun a => a.id.numKey) == s.keys

end IndexShard

/-- Keðjun nágranna yfir allar sneiðar: öll mörk passa saman og lyklar eru stranglega vaxandi. -/
def shardsChained : List IndexShard → Bool
  | [] => false
  | [s] => s.ok && s.nextMin == 0
  | a :: b :: t =>
      a.ok &&
      a.nextMin == b.firstKey &&
      b.prevMax == a.lastKey &&
      decide (a.lastKey < b.firstKey) &&
      shardsChained (b :: t)

/-- Heildstæð, keðjuð skrá útgáfu fyrir eina deild Stjórnartíðinda. -/
structure CorpusIndex where
  series     : GazetteSeries
  totalCount : Nat
  shards     : List IndexShard
  deriving DecidableEq, Repr, Inhabited

namespace CorpusIndex

/-- Heildarfjöldi lykla gerninga í öllum sneiðum skrárinnar. -/
def count (idx : CorpusIndex) : Nat :=
  idx.shards.foldl (fun acc s => acc + s.keys.length) 0

/-- Full vel-mótun skrár: samsvarandi deild, hefst á `0`, stranglega keðjuð og nákvæmur fjöldi. -/
def ok (idx : CorpusIndex) : Bool :=
  idx.shards.all (fun s => s.series == idx.series) &&
  (idx.shards.head?.map (fun s => s.prevMax == 0)).getD false &&
  shardsChained idx.shards &&
  idx.count == idx.totalCount

end CorpusIndex

end IsLaw
