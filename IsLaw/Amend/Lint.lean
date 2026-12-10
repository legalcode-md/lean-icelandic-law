import IsLaw.Kernel.Basic
import IsLaw.Kernel.Words

/-!
# IsLaw.Amend.Lint — `FrumvarpLint` í einu skrefi, miðað við gildandi lög

Léttur frumvarpsgreinir, hreint í Lean 4, sem vinnur á einni skyndimynd gildandi laga:
1. Táknar íslensk breytingafyrirmæli (`AmendOp`) með skýrum skilyrðum um ástand fyrir breytingu
   (`replaceText` sannreynir nákvæma tilvitnun sem kemur aðeins einu sinni fyrir; `insertProvision`,
   `deleteProvision`, `renumber`, `repealProvision`).
2. **Hnútsauðkenni bundin við lög**: sérhver breyting og ættrakning er lykluð með `(actCode, node)`
   svo að ákvæði ólíkra laga sem deila staðbundnu hnútsauðkenni geta aldrei rekist á.
3. **Höfnun óljósra breytingarandlaga**: `findUniqueProv` skilar `.ambiguous` og aðgerðin skráir athugasemdina
   `.ambiguousTarget` þegar sama slóð kemur oftar en einu sinni fyrir í sömu lögum, í stað þess að velja fyrstu
   samsvörun án viðvörunar.
4. **Tveir keyrsluhamir**:
   - `applyBillStrict : LintWorld → Bill → Except (List LintFinding) LintWorld` skilar
     skyndimynd eftir samþykkt frumvarpsins aðeins ef engin aðgerðavilla kemur upp (ströng færslumerking).
   - `lintBill : LintWorld → Bill → List LintFinding` hermir eftir bestu getu og heldur áfram
     eftir villur, svo að ein keyrsla leiðir í ljós allar þær aðgerðavillur sem greinirinn kannar, ásamt
     afleiddum áhrifum á vaktaðar tilvísanir og `heimild`-tengsl.
-/

namespace IsLaw.Amend

/-- Einfaldað ákvæði, breytanlegt við greiningu, með texta og varanlegu staðbundnu hnútsauðkenni. -/
structure LintProv where
  node    : Nat
  actCode : String
  path    : String
  printed : String
  text    : String
  status  : Status := .live
  deriving DecidableEq, Repr, Inhabited

/-- Tilvísun inn á við eða `heimild`-tengsl reglugerðar sem fylgst er með í gegnum frumvarpið. -/
structure WatchedRef where
  citingAct      : String
  citingPath     : String
  targetAct      : String
  targetPath     : String
  phrase         : String
  isHeimild      : Bool := false
  origTargetPath : String := ""   -- fyllt út af `retargetRef` til að varðveita uppflettingu á markhnút eins og hann var fyrir frumvarpið
  deriving DecidableEq, Repr, Inhabited

/-- Fryst greiningarumhverfi úr einni skyndimynd (gildandi lög fyrir frumvarpið). -/
structure LintWorld where
  provs     : List LintProv
  refs      : List WatchedRef
  nextNode  : Nat
  deriving DecidableEq, Repr, Inhabited

/-- Íslenskar breytingaraðgerðir með skilyrðum, til greiningar frumvarps í einu skrefi. -/
inductive AmendOp where
  | replaceText     (site : String) (actCode path oldText newText : String)
  | insertProvision (site : String) (actCode path printed text : String)
  | deleteProvision (site : String) (actCode path : String)
  | repealProvision (site : String) (actCode path : String)
  | renumber        (site : String) (actCode oldPath newPath newPrinted : String)
  | retargetRef     (site : String) (citingAct citingPath targetAct oldTargetPath newTargetPath : String)
  deriving DecidableEq, Repr, Inhabited

structure Bill where
  billId : String
  title  : String
  ops    : List AmendOp
  deriving DecidableEq, Repr, Inhabited

inductive LintKind where
  | targetNotFound
  | ambiguousTarget
  | quoteNotFound
  | ambiguousQuote
  | duplicatePath
  | danglingRef
  | refToRepealed
  | changedReferent
  | heimildTargetMissing
  | heimildChangedReferent
  deriving DecidableEq, Repr, Inhabited

structure LintFinding where
  kind    : LintKind
  site    : String
  detail  : String
  deriving DecidableEq, Repr, Inhabited

/-- Hrein formgerðarþrepun á `haystack` sem telur tilvik `needle` sem skarast ekki
    (án `WellFounded.fix`, svo að kjarni Lean smættar hana beint). -/
def countOccursAux (needle : List Char) : Nat → List Char → Nat
  | _, [] => 0
  | n + 1, _ :: cs => countOccursAux needle n cs
  | 0, c :: cs =>
      if needle.isEmpty then 0
      else if leads needle (c :: cs) then 1 + countOccursAux needle (needle.length - 1) cs
      else countOccursAux needle 0 cs

def countOccurs (needle haystack : String) : Nat :=
  countOccursAux needle.toList 0 haystack.toList

/-- Hrein formgerðarþrepun sem setur `rep` í stað fyrsta tilviks `needle`. -/
def replaceOnceAux (needle rep : List Char) : List Char → List Char
  | [] => []
  | c :: cs =>
      if needle.isEmpty then c :: cs
      else if leads needle (c :: cs) then rep ++ cs.drop (needle.length - 1)
      else c :: replaceOnceAux needle rep cs

def replaceOnce (needle rep haystack : String) : String :=
  String.ofList (replaceOnceAux needle.toList rep.toList haystack.toList)

inductive LookupResult where
  | none
  | unique    (p : LintProv)
  | ambiguous (count : Nat)
  deriving DecidableEq, Repr

def findUniqueProv (w : LintWorld) (actCode path : String) : LookupResult :=
  match w.provs.filter (fun p => p.actCode == actCode && p.path == path) with
  | [] => .none
  | [p] => .unique p
  | ps => .ambiguous ps.length

/-- Beitir einni `AmendOp` á `w`. Allar breytingar eru stranglega bundnar við `(actCode, node)`. -/
def applyOp (w : LintWorld) (op : AmendOp) : LintWorld × List LintFinding :=
  match op with
  | .replaceText site actCode path oldText newText =>
      match findUniqueProv w actCode path with
      | .none =>
          (w, [⟨.targetNotFound, site, s!"Ákvæðið {actCode}/{path} finnst ekki"⟩])
      | .ambiguous k =>
          (w, [⟨.ambiguousTarget, site, s!"Óljóst andlag {actCode}/{path} ({k} ákvæði hafa sömu slóð)"⟩])
      | .unique p =>
          let n := countOccurs oldText p.text
          if n == 0 then
            (w, [⟨.quoteNotFound, site, s!"Tilvitnuð orð finnast ekki í {actCode}/{path}: „{oldText}“"⟩])
          else if n > 1 then
            (w, [⟨.ambiguousQuote, site, s!"Tilvitnuð orð koma {n} sinnum fyrir í {actCode}/{path}: „{oldText}“"⟩])
          else
            let updated := w.provs.map (fun q =>
              if q.actCode == actCode && q.node == p.node then
                { q with text := replaceOnce oldText newText q.text }
              else q)
            ({ w with provs := updated }, [])
  | .insertProvision site actCode path printed text =>
      let dup :=
        if (w.provs.any (fun p => p.actCode == actCode && p.path == path)) then
          [⟨.duplicatePath, site, s!"Ákvæðið {actCode}/{path} er þegar til"⟩]
        else []
      let fresh : LintProv :=
        { node := w.nextNode, actCode, path, printed, text, status := .live }
      ({ w with provs := w.provs ++ [fresh], nextNode := w.nextNode + 1 }, dup)
  | .deleteProvision site actCode path =>
      match findUniqueProv w actCode path with
      | .none =>
          (w, [⟨.targetNotFound, site, s!"Ekki er unnt að eyða ákvæðinu {actCode}/{path}, sem ekki er til"⟩])
      | .ambiguous k =>
          (w, [⟨.ambiguousTarget, site, s!"Ekki er unnt að eyða ákvæðinu {actCode}/{path} þar sem slóðin er óljós ({k} samsvaranir)"⟩])
      | .unique p =>
          ({ w with provs := w.provs.filter (fun q => !(q.actCode == actCode && q.node == p.node)) }, [])
  | .repealProvision site actCode path =>
      match findUniqueProv w actCode path with
      | .none =>
          (w, [⟨.targetNotFound, site, s!"Ekki er unnt að fella brott ákvæðið {actCode}/{path}, sem ekki er til"⟩])
      | .ambiguous k =>
          (w, [⟨.ambiguousTarget, site, s!"Ekki er unnt að fella brott ákvæðið {actCode}/{path} þar sem slóðin er óljós ({k} samsvaranir)"⟩])
      | .unique p =>
          let updated := w.provs.map (fun q =>
            if q.actCode == actCode && q.node == p.node then { q with status := .repealed } else q)
          ({ w with provs := updated }, [])
  | .renumber site actCode oldPath newPath newPrinted =>
      match findUniqueProv w actCode oldPath with
      | .none =>
          (w, [⟨.targetNotFound, site, s!"Ekki er unnt að breyta númeri ákvæðisins {actCode}/{oldPath}, sem ekki er til"⟩])
      | .ambiguous k =>
          (w, [⟨.ambiguousTarget, site, s!"Ekki er unnt að breyta númeri ákvæðisins {actCode}/{oldPath} þar sem slóðin er óljós ({k} samsvaranir)"⟩])
      | .unique p =>
          let dup :=
            if (w.provs.any (fun q => q.actCode == actCode && q.path == newPath && q.node != p.node)) then
              [⟨.duplicatePath, site, s!"Nýja slóðin {actCode}/{newPath} er þegar til"⟩]
            else []
          -- Varðveitir `(actCode, p.node)` (ættrakning í einu skrefi) en uppfærir `path` og `printed`.
          let updated := w.provs.map (fun q =>
            if q.actCode == actCode && q.node == p.node then
              { q with path := newPath, printed := newPrinted }
            else q)
          ({ w with provs := updated }, dup)
  | .retargetRef _site citingAct citingPath targetAct oldTargetPath newTargetPath =>
      let updatedRefs := w.refs.map (fun r =>
        if r.citingAct == citingAct && r.citingPath == citingPath &&
           r.targetAct == targetAct && r.targetPath == oldTargetPath then
          let orig := if r.origTargetPath == "" then r.targetPath else r.origTargetPath
          { r with targetPath := newTargetPath, origTargetPath := orig }
        else r)
      ({ w with refs := updatedRefs }, [])

/-- Kannar allar vaktaðar tilvísanir inn á við og `heimild`-tengsl með samanburði á `before` og `after`
    út frá varanlegum auðkennum `(actCode, node)` sem bundin eru við lög. -/
def checkRefsAfter (before after : LintWorld) : List LintFinding :=
  after.refs.foldl (fun acc r =>
    let prePath := if r.origTargetPath == "" then r.targetPath else r.origTargetPath
    match findUniqueProv before r.targetAct prePath with
    | .unique preTarget =>
        if preTarget.status != .live then acc
        else
          match findUniqueProv after r.targetAct r.targetPath with
          | .none =>
              let k := if r.isHeimild then LintKind.heimildTargetMissing else LintKind.danglingRef
              acc ++ [⟨k, s!"{r.citingAct}/{r.citingPath}",
                s!"Ákvæðið {r.targetAct}/{r.targetPath} er ekki lengur til eftir samþykkt frumvarpsins („{r.phrase}“)"⟩]
          | .ambiguous k =>
              acc ++ [⟨.ambiguousTarget, s!"{r.citingAct}/{r.citingPath}",
                s!"Andlagið {r.targetAct}/{r.targetPath} verður óljóst eftir samþykkt frumvarpsins ({k} ákvæði)"⟩]
          | .unique postTarget =>
              if postTarget.status != .live then
                let k := if r.isHeimild then LintKind.heimildTargetMissing else LintKind.refToRepealed
                acc ++ [⟨k, s!"{r.citingAct}/{r.citingPath}",
                  s!"Ákvæðið {r.targetAct}/{r.targetPath} er ekki lengur í gildi eftir samþykkt frumvarpsins („{r.phrase}“)"⟩]
              else if postTarget.node != preTarget.node then
                let movedTo :=
                  match after.provs.find? (fun q => q.actCode == r.targetAct && q.node == preTarget.node) with
                  | some moved => s!" (fyrri texti fluttur í {moved.actCode}/{moved.path})"
                  | none => " (fyrri hnút hefur verið eytt)"
                let k := if r.isHeimild then LintKind.heimildChangedReferent else LintKind.changedReferent
                acc ++ [⟨k, s!"{r.citingAct}/{r.citingPath}",
                  s!"Andlag tilvísunar í {r.targetAct}/{r.targetPath} hefur breyst{movedTo} („{r.phrase}“)"⟩]
              else acc
    | _ => acc
  ) []

/-- Ströng færslukeyrsla: skilar breyttri skyndimynd aðeins ef engin aðgerðavilla kemur upp. -/
def applyBillStrict (before : LintWorld) (bill : Bill) : Except (List LintFinding) LintWorld :=
  let (after, opErrs) :=
    bill.ops.foldl (fun (st, errs) op =>
      let (st', e) := applyOp st op
      (st', errs ++ e)
    ) (before, [])
  if opErrs.isEmpty then .ok after else .error opErrs

/-- Greining með hermun eftir bestu getu: safnar öllum aðgerðavillum ásamt afleiddum áhrifum á
    tilvísanir og `heimild` í einni umferð. -/
def lintBill (before : LintWorld) (bill : Bill) : List LintFinding :=
  let (after, opErrs) :=
    bill.ops.foldl (fun (st, errs) op =>
      let (st', e) := applyOp st op
      (st', errs ++ e)
    ) (before, [])
  opErrs ++ checkRefsAfter before after

end IsLaw.Amend
