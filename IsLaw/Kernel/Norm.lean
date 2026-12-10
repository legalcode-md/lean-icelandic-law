import IsLaw.Kernel.Basic
import IsLaw.Kernel.Epistemic

/-!
# IsLaw.Kernel.Norm — Reglur í skilningi Hohfelds, íslenskar undirtegundir og þekja

Heldur 14 flokkum `NKind` til samanburðar milli réttarkerfa og tengir við þá
fjölgild íslensk `NSub`-merki (`reglugerðarheimild`, `refsiákvæði`, `kæruheimild`,
`gildistaka`, `lögfesting` o.fl.).

Allar reglur eru túlkanir (efni á `Attestation`-stigi), ekki kjarnasannanir á lagalegri merkingu;
það sem Lean sannar með `Coverage.ok` og `Coverage.complete` er eingöngu formgerðarlegt:
sérhver liður situr á ákvæði sem er til, sérhver `Loc` sem vísað er til er til, og sérhvert ákvæði með texta
hefur skýra ráðstöfun (jafnvel þótt hún sé `unread` eða `noNorm`).
-/

namespace IsLaw

inductive NKind where
  | duty | prohibition | permission | power | right | exemption | definition
  | penalty | effect | establishment | appropriation | procedure | purpose | other
  deriving DecidableEq, Repr, Inhabited

/-- Íslenskar undirtegundir sem fylgja `NKind`. -/
inductive NSub where
  | reglugerdarheimild    -- framsal valds til að setja reglugerð/reglur/gjaldskrá/samþykkt
  | gjaldtokuheimild      -- heimild til gjaldtöku (40. og 77. gr. stjskr.)
  | skattlagning          -- skattlagningarheimild (40. og 77. gr. stjskr.)
  | stjornvaldsakvordun   -- stjórnvaldsákvörðun / leyfisveitingarvald
  | stjornvaldssekt       -- stjórnvaldssekt / viðurlög
  | refsiakvaedi          -- refsiákvæði (69. gr. stjskr.)
  | kaeruheimild          -- kæruleið til æðra stjórnvalds / frestur (`kærufrestur`)
  | gildistaka            -- gildistaka
  | lagaskil              -- lagaskil / mörk bráðabirgðaákvæða
  | logfesting            -- lögfesting (EES / MSE / þjóðréttarsamningur)
  | innleidingarakvaedi   -- yfirlýsing um innleiðingu EES-gerðar
  | almennt               -- almenn regla án sérstakrar íslenskrar undirtegundar
  deriving DecidableEq, Repr, Inhabited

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

/-- Ráðstöfun eins ákvæðis í bókhaldi þekjunnar. -/
inductive Disposition where
  | read (rules : List Norm)
  | noNorm (reason : String)    -- t.d. fyrirsögn, brottfallið `…`, inngangsorð án efnis
  | unread
  | disputed (note : String)
  deriving DecidableEq, Repr, Inhabited

structure NormItem where
  loc  : Loc
  disp : Disposition
  deriving DecidableEq, Repr, Inhabited

def subseqOpt : List (Option Nat) → List (Option Nat) → Bool
  | [], _ => true
  | _ :: _, [] => false
  | a :: as, b :: bs => if a == b then subseqOpt as bs else subseqOpt (a :: as) bs

structure Coverage where
  act    : Act
  items  : List NormItem
  worded : List (Option Nat)    -- vísar allra ákvæða með texta, í röð
  deriving DecidableEq, Repr, Inhabited

def NormItem.ok (a : Act) (it : NormItem) : Bool :=
  it.loc.act.id == a.id &&
  it.loc.valid &&
  match it.disp with
  | .read rules => rules.all (fun n => n.quote != "" && n.refs.all Loc.valid)
  | _ => true

def Coverage.ok (c : Coverage) : Bool :=
  c.items.all (NormItem.ok c.act)

def Coverage.complete (c : Coverage) : Bool :=
  subseqOpt c.worded (c.items.map (fun it => it.loc.idx))

end IsLaw
