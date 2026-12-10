/-!
# IsLaw.Kernel.Words — Athuganir á Unicode-stöfum í íslenskum lagatexta

Meginreglur:
- Föllin vinna beint á `List Char` (Unicode-gildum, þ.m.t. íslensku stöfunum
  `á ð é í ó ú ý þ æ ö Á Ð É Í Ó Ú Ý Þ Æ Ö` og íslenskum gæsalöppum `„` `“`).
- Þau eru skrifuð með formgerðarþrepun á `List` svo að kjarni Lean smættar þau beint án þess að
  UTF-8-afkóðun þenjist út, og nákvæmar tilvitnanir eru bundnar við `List Char`-vitni með `rfl`.
- `parensUnbalancedIs` tekur tillit til íslenskra gæsalappa (`„…“` og `"..."`) og
  íslenskra upptalningarmerkja með lokasviga (`1)`, `a)`, `i)`, `ii)` o.s.frv., á eftir
  bili eða í upphafi texta), og kemur þannig í veg fyrir rangar villuábendingar t.d. í lögum nr. 145/2018
  (`i) ... ii) ...`) og tölusettum ákvæðum frá 18. öld (`1) ... 2) ...`).
-/

namespace IsLaw

/-- `p` er forskeyti `l`. -/
def leads : List Char → List Char → Bool
  | [], _ => true
  | _ :: _, [] => false
  | x :: xs, c :: cs => x == c && leads xs cs

/-- `p` kemur fyrir sem samfelldur hlutstrengur stafa í `l`. -/
def occurs (p : List Char) : List Char → Bool
  | [] => p.isEmpty
  | c :: cs => leads p (c :: cs) || occurs p cs

/-- Kannar hvort `c` geti komið fyrir í stuttu íslensku upptalningarmerki með lokasviga, svo sem `1)`, `a)`, `ii)`. -/
def isMarkerChar (c : Char) : Bool :=
  c.isDigit || c == 'a' || c == 'b' || c == 'c' || c == 'd' || c == 'e' || c == 'f' ||
  c == 'g' || c == 'h' || c == 'i' || c == 'j' || c == 'k' || c == 'l' || c == 'm' ||
  c == 'n' || c == 'o' || c == 'p' || c == 'r' || c == 's' || c == 't' || c == 'u' ||
  c == 'v' || c == 'x'

/-- Fer í gegnum `List Char` og kannar jafnvægi sviga utan íslenskra (`„…“`) og ASCII (`"..."`)
    gæsalappa, en hunsar stök upptalningarmerki með lokasviga á dýpt 0 (`1)`, `a)`, `ii)` þegar
    þau koma á eftir mörkum og `tokenLen ∈ [1, 3]`). -/
def parensUnbalancedAux (cs : List Char) (quote : Option Char) (depth : Nat)
    (markerChars : Nat) (atBoundary : Bool) : Bool :=
  match cs with
  | [] => depth != 0
  | c :: rest =>
    match quote with
    | some endQ =>
        if c == endQ then parensUnbalancedAux rest none depth 0 false
        else parensUnbalancedAux rest (some endQ) depth 0 false
    | none =>
        if c == '„' then
          parensUnbalancedAux rest (some '“') depth 0 false
        else if c == '“' then
          parensUnbalancedAux rest (some '”') depth 0 false
        else if c == '"' then
          parensUnbalancedAux rest (some '"') depth 0 false
        else if c == '(' then
          parensUnbalancedAux rest none (depth + 1) 0 false
        else if c == ')' then
          match depth with
          | 0 =>
              -- Hunsa stutt, stök íslensk upptalningarmerki eins og `1)`, `a)`, `ii)`
              if markerChars >= 1 && markerChars <= 3 then
                parensUnbalancedAux rest none 0 0 false
              else
                true
          | d + 1 =>
              parensUnbalancedAux rest none d 0 false
        else if c == ' ' || c == '\n' || c == '\t' || c == ':' || c == ';' || c == ',' then
          parensUnbalancedAux rest none depth 0 true
        else if (atBoundary || markerChars > 0) && isMarkerChar c then
          parensUnbalancedAux rest none depth (markerChars + 1) false
        else
          parensUnbalancedAux rest none depth 0 false

/-- Satt þá og því aðeins að svigar í `cs` standist ekki á samkvæmt íslenskum lagavenjum. -/
def parensUnbalancedIs (cs : List Char) : Bool :=
  parensUnbalancedAux cs none 0 0 true

end IsLaw
