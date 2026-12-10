import IsLaw.Kernel.Basic
import IsLaw.Kernel.Epistemic
import IsLaw.Kernel.Norm

/-!
# IsLaw.Kernel.Hierarchy — Stjórnarskrárakkeri og lagalegt net milli laga

Tengir Stjórnarskrá lýðveldisins Íslands nr. 33/1944 við grundvallarlög Íslands
og gildandi reglugerðir í einni formgerð sem kjarninn sannreynir:
- `ConstAnchor`: nefnt stjórnarskrárakkeri, fest við `Loc` í gildi í stjórnarskrá nr. 33/1944.
- `HierarchyEdge`: flokkuð lóðrétt eða lárétt tengsl (`constitutionalMandate`,
  `constitutionalConstraint`, `internationalBridge`, `statutoryDelegation`,
  `statutoryCrossLink`) milli tveggja `Loc` í gildi, með tilvitnunum í texta beggja ákvæða og skýrum `Basis`.
- `CoreLawModule`: tengir formfærð meginlög við `Coverage`-sönnun sína og við
  tengsl við stjórnarskrá og önnur lög, svo að `Atlas` geti kannað allar einingar í einu.

Það sem kjarni Lean sannar hér: sérhvert ákvæði með akkeri, sérhver tilvísandi `Loc` og sérhver mark-`Loc` er til
og er `.live` í festu skyndimyndinni af Lagasafni 158a og Reglugerðasafni, tilvitnanir eru ekki tómar, og gerð
er grein fyrir sérhverju ákvæði með texta sem tilgreint er í `Coverage` hverrar einingar. Kjarninn ber
tilvitnanirnar ekki saman við texta ákvæðanna. Lögfræðileg flokkun hverra
tengsla er áfram beinlínis merkt með `Basis` sínum (aldrei lögð að jöfnu við kjarnasönnun á gildi).
-/

namespace IsLaw

/-- Nefnd stoð stjórnarskrárinnar, fest við tiltekna `Loc` í gildi í stjórnarskrá nr. 33/1944. -/
structure ConstAnchor where
  name  : String
  loc   : Loc
  quote : String
  deriving DecidableEq, Repr, Inhabited

def ConstAnchor.ok (a : ConstAnchor) : Bool :=
  a.loc.act.id.code == "IS.A.1944.0033" &&
  a.loc.inForce &&
  a.quote != ""

inductive HierarchyEdgeKind where
  | constitutionalMandate     -- lög hrinda beint í framkvæmd skyldu samkvæmt stjórnarskrá (t.d. 27. gr. stjskr. -> lög nr. 15/2005)
  | constitutionalConstraint  -- lögmætis- eða réttindamörk stjórnarskrár á lögum (t.d. 69. gr. stjskr. -> lög nr. 19/1940, 40. og 77. gr. stjskr. -> lög nr. 90/2003)
  | internationalBridge       -- lögfesting þjóðréttarskuldbindinga samkvæmt tvíeðliskenningunni (lög nr. 2/1993 um EES, lög nr. 62/1994 um MSE)
  | statutoryDelegation       -- heimildarákvæði í lögum (`reglugerðarheimild`) -> gildandi reglugerð
  | statutoryCrossLink        -- lárétt tengsl í framkvæmd milli íslenskra kjarnalaga
  deriving DecidableEq, Repr, Inhabited

/-- Sannreynd formgerðartengsl milli efri/upprunalegrar `Loc` og neðri/mark-`Loc`. -/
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

/-- Ein formfærð íslensk meginlög ásamt `Coverage` sinni og tengslum við stjórnarskrá og önnur lög. -/
structure CoreLawModule where
  name         : String
  act          : Act
  coverage     : Coverage
  links        : List HierarchyEdge
  deriving DecidableEq, Repr, Inhabited

def CoreLawModule.ok (m : CoreLawModule) : Bool :=
  m.coverage.act.id == m.act.id &&
  m.coverage.ok &&
  m.coverage.complete &&
  m.links.all HierarchyEdge.ok

def CoreLawModule.normCount (m : CoreLawModule) : Nat :=
  m.coverage.items.foldl (fun acc it =>
    match it.disp with
    | .read rs => acc + rs.length
    | _ => acc) 0

def CoreLawModule.accountedCount (m : CoreLawModule) : Nat :=
  m.coverage.items.length

end IsLaw
