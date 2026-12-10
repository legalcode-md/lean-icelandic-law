/-!
# IsLaw.Kernel.Basic — Kjarnaauðkenni, formgerð og tilvísanir miðað við gildandi lög

Allt í `IsLaw` byggir á þessum hreinu kjarnaskilgreiningum í Lean 4 (án sönnunarstaðgengla,
flýtileiða sem treysta á þýðandann eða sérsniðinna frumsendna).

Formgerðarskilyrði:
1. Deild Stjórnartíðinda (`A`, `B`, `C`) er hluti af `ActId` svo að `lög nr. X/YYYY` (A-deild) og
   `reglugerð nr. X/YYYY` (B-deild) geta aldrei rekist á.
2. Sérhvert `Provision` ber varanlegt staðbundið `node : Nat` óháð prentaðri `path`
   (t.d. `"G17"` eða `"G9/M1"`), sem gerir tvíteknum prentuðum systurákvæðum (t.d. þegar reglugerð nr. 970/2021
   prentar tvær greinar merktar `17. gr.`) kleift að standa hlið við hlið og greinast formlega, og heldur jafnframt
   opnum möguleika á endurspilun margra útgáfa síðar.
3. `Status` greinir á milli `live`, `repealed` (ber stubbur eða úrfellt `…` ákvæði) og `reissued`
   (`endurútgáfa`, t.d. `75/1981 → 90/2003`), svo að brotnar tilvísanir greini brottfallin lög frá
   ákvæðum sem eru ekki til.
4. `Loc` ber skýran listavísi (`idx : Option Nat`) fyrir hraða sannprófun í kjarnanum með
   `nth`, ásamt réttmætissetningunum `Loc.valid_has` og `Loc.inForce_live`.
-/

namespace IsLaw

/-- Deild Stjórnartíðinda, eða uppruni utan þeirra eða frá því fyrir tölusetningu. -/
inductive GazetteSeries where
  | A       -- Lög og forsetaúrskurðir (A-deild)
  | B       -- Reglugerðir, reglur, gjaldskrár, samþykktir (B-deild)
  | C       -- Milliríkjasamningar (C-deild)
  | dated   -- Dagsettir gerningar frá því fyrir tölusetningu (Jónsbók, tilskipanir, konungsbréf)
  | eu      -- ESB/EES-gerð auðkennd með CELEX-númeri
  deriving DecidableEq, Repr, Inhabited

/-- Staðlað auðkenni gernings í gildandi skyndimynd.
    `numKey` er `year * 10000 + nr` fyrir tölusetta gerninga í Stjórnartíðindum (annars 0),
    sem tengir `CorpusIndex` beint við `Act`-skilgreiningarnar. -/
structure ActId where
  series : GazetteSeries
  code   : String   -- t.d. "IS.A.2010.0160", "IS.B.2021.0970", "EU.32011R0305"
  numKey : Nat := 0 -- t.d. 20100160 fyrir IS.A.2010.0160
  deriving DecidableEq, Repr, Inhabited

/-- Staða gernings eða ákvæðis í gildandi skyndimynd. -/
inductive Status where
  | live
  | repealed
  | reissued (successor : Option String)
  | unknown
  deriving DecidableEq, Repr, Inhabited

/-- Hvort undirskiptingarslóð er beinlínis merkt í frumtexta eða ákvörðuð eftir stöðu. -/
inductive TrustKind where
  | explicitMarkup   -- t.d. Lagasafn `<span id="G9">`, `<img id="G9M1">`, Reglugerð `<h3 id="17.gr.">`
  | positional       -- t.d. `málsl.` talinn eftir stöðu í texta eða `mgr.` í óauðkenndu `<p>`
  deriving DecidableEq, Repr, Inhabited

/-- Eitt ákvæði (grein, málsgrein, liður, ákvæði til bráðabirgða eða grein í viðauka) í gerningi.
    `node` er varanlegt staðbundið auðkenni óháð prentaðri `path` (`"G17"`, `"G9/M1"`, `"B1/M1"`). -/
structure Provision where
  node      : Nat
  path      : String       -- stöðluð slóð innan gerningsins ("" frátekið fyrir rót hans)
  printed   : String       -- prentuð merking (t.d. "17. gr.", "54. gr. a", "1. mgr.")
  markupId  : String       -- HTML-akkeri/auðkenni úr frumtexta ("" ef ekkert akkeri er)
  trust     : TrustKind
  status    : Status
  deriving DecidableEq, Repr, Inhabited

/-- Upprunaupplýsingar um frysta útgáfu gildandi laga (krókur fyrir samanburð margra útgáfa síðar). -/
structure ReleaseManifest where
  releaseId   : String     -- t.d. "IS-Lagasafn-158a-2026-10-01"
  editionTag  : String     -- t.d. "158a"
  cutoffDate  : String     -- ISO-dagsetning, t.d. "2026-10-01"
  sourceCount : Nat
  deriving DecidableEq, Repr, Inhabited

/-- Einn gerningur (lög eða reglugerð) í frystu skyndimyndinni, með upplýsingum um uppruna frumskrár. -/
structure Act where
  id         : ActId
  lawKey     : String      -- lykill gernings á sniðinu <nr>/<ár> (t.d. "160/2010", "970/2021")
  numberYear : String      -- tilvitnun fyrir lesendur (t.d. "160/2010", "970/2021")
  title      : String
  sourceSha  : String      -- SHA-256-tætigildi varðveittra bæta frumskrárinnar
  decoder    : String      -- stafakóðun sem notuð var við afkóðun ("utf-8" | "windows-1252")
  status     : Status
  provisions : List Provision
  deriving DecidableEq, Repr, Inhabited

namespace Act

/-- Ákvæðaslóðin `path` er til í `a` (`""` táknar rót gerningsins sjálfs). -/
def has (a : Act) (path : String) : Bool :=
  path == "" || a.provisions.any (fun p => p.path == path)

/-- Ákvæðaslóðin `path` er til í `a` og bæði gerningurinn og ákvæðið eru `.live`. -/
def live (a : Act) (path : String) : Bool :=
  a.status == .live &&
    (path == "" || a.provisions.any (fun p => p.path == path && p.status == .live))

/-- Telur hve mörg ákvæði í `a` hafa sömu stöðluðu `path` (`≥ 2` sannar tvítekna merkingu). -/
def countPath (a : Act) (path : String) : Nat :=
  (a.provisions.filter (fun p => p.path == path)).length

/-- Telur hve mörg ákvæði í `a` hafa sömu prentuðu merkingu (sem er ekki tóm) á sama stigi. -/
def countPrinted (a : Act) (printed : String) : Nat :=
  (a.provisions.filter (fun p => p.printed == printed)).length

/-- Nákvæm athugun á því hvort gerningur (`path == ""`) eða tiltekið ákvæði hefur stöðuna `.repealed`. -/
def isRepealedAt (a : Act) (path : String) : Bool :=
  if path == "" then
    a.status == .repealed
  else
    a.provisions.any (fun p => p.path == path && p.status == .repealed)

theorem live_has {a : Act} {p : String} (h : a.live p = true) : a.has p = true := by
  unfold live at h
  unfold has
  simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, List.any_eq_true] at h ⊢
  obtain ⟨_, hroot | ⟨x, hx, hx2⟩⟩ := h
  · exact Or.inl hroot
  · exact Or.inr ⟨x, hx, hx2.1⟩

end Act

/-- Uppfletting eftir vísi í ákvæðalista (hentar kjarnanum; ekki þarf að leita í öllum ákvæðum fyrir hverja tilvísun). -/
def nthProv : List Provision → Nat → Option Provision
  | [], _ => none
  | x :: _, 0 => some x
  | _ :: xs, n + 1 => nthProv xs n

theorem nthProv_mem : ∀ (l : List Provision) (i : Nat) (x : Provision),
    nthProv l i = some x → x ∈ l
  | [], _, _, h => by simp [nthProv] at h
  | y :: ys, 0, x, h => by
      simp only [nthProv, Option.some.injEq] at h
      subst h
      exact List.mem_cons.2 (Or.inl rfl)
  | y :: ys, i + 1, x, h => by
      simp only [nthProv] at h
      exact List.mem_cons.2 (Or.inr (nthProv_mem ys i x h))

/-- Tiltekin staðsetning í skyndimyndinni: gerningur, stöðluð slóð og staða í lista (`none` = rót gerningsins). -/
structure Loc where
  act  : Act
  path : String
  idx  : Option Nat
  deriving DecidableEq, Repr, Inhabited

namespace Loc

/-- Staðsetningin er til í gerningi sínum (við skráðan vísi). -/
def valid (l : Loc) : Bool :=
  match l.idx with
  | none => l.path == ""
  | some i =>
    match nthProv l.act.provisions i with
    | some p => p.path == l.path
    | none => false

/-- Staðsetningin er til og er `.live` í gerningi sem er `.live`. -/
def inForce (l : Loc) : Bool :=
  l.act.status == .live &&
  match l.idx with
  | none => l.path == ""
  | some i =>
    match nthProv l.act.provisions i with
    | some p => p.path == l.path && p.status == .live
    | none => false

theorem valid_has {l : Loc} (h : l.valid = true) : l.act.has l.path = true := by
  obtain ⟨a, p, i⟩ := l
  unfold valid at h
  unfold Act.has
  cases i with
  | none =>
      simp only [Bool.or_eq_true, beq_iff_eq] at h ⊢
      exact Or.inl h
  | some n =>
      cases hnth : nthProv a.provisions n with
      | none => simp [hnth] at h
      | some x =>
          simp only [hnth, beq_iff_eq] at h
          simp only [Bool.or_eq_true, beq_iff_eq, List.any_eq_true]
          exact Or.inr ⟨x, nthProv_mem a.provisions n x hnth, h⟩

theorem inForce_live {l : Loc} (h : l.inForce = true) : l.act.live l.path = true := by
  obtain ⟨a, p, i⟩ := l
  unfold inForce at h
  unfold Act.live
  simp only [Bool.and_eq_true, beq_iff_eq] at h ⊢
  obtain ⟨ha, hp⟩ := h
  refine ⟨ha, ?_⟩
  cases i with
  | none =>
      simp only [Bool.or_eq_true, beq_iff_eq] at hp ⊢
      exact Or.inl hp
  | some n =>
      cases hnth : nthProv a.provisions n with
      | none => simp [hnth] at hp
      | some x =>
          simp only [hnth, Bool.and_eq_true, beq_iff_eq] at hp
          simp only [Bool.or_eq_true, beq_iff_eq, List.any_eq_true, Bool.and_eq_true]
          exact Or.inr ⟨x, nthProv_mem a.provisions n x hnth, hp⟩

theorem inForce_valid {l : Loc} (h : l.inForce = true) : l.valid = true := by
  obtain ⟨a, p, i⟩ := l
  unfold inForce at h
  unfold valid
  simp only [Bool.and_eq_true] at h
  cases i with
  | none => exact h.2
  | some n =>
      cases hnth : nthProv a.provisions n with
      | none => simp [hnth] at h
      | some x =>
          have hx := h.2
          simp only [hnth, Bool.and_eq_true] at hx
          simp only [hnth]
          exact hx.1

end Loc

/-- Sannreynd tilvísun frá tilvísandi staðsetningu til markstaðsetningar, með orðréttri tilvitnun í orðalag frumtextans. -/
structure Ref where
  src    : Loc
  dst    : Loc
  phrase : String
  isHref : Bool := false  -- true þegar tilvísunin byggist á opinberum tengli útgefanda `<a href=...>`
  deriving DecidableEq, Repr, Inhabited

/-- Tilvísun stenst í skyndimyndinni þá og því aðeins að tilvísandi staðsetning sé til og markið sé í gildi. -/
def Ref.ok (r : Ref) : Bool :=
  r.src.valid && r.dst.inForce

theorem Ref.ok_sound {r : Ref} (h : r.ok = true) :
    r.src.act.has r.src.path = true ∧ r.dst.act.live r.dst.path = true := by
  unfold Ref.ok at h
  simp only [Bool.and_eq_true] at h
  exact ⟨Loc.valid_has h.1, Loc.inForce_live h.2⟩

end IsLaw
