import IsLaw.Kernel.Index
import IsLaw.Kernel.Epistemic
import IsLaw.Generated.Laws.S00
import IsLaw.Generated.Laws.S01
import IsLaw.Generated.Laws.S02
import IsLaw.Generated.Laws.S03
import IsLaw.Generated.Laws.S04
import IsLaw.Generated.Laws.S05
import IsLaw.Generated.Laws.S06
import IsLaw.Generated.Laws.S07
import IsLaw.Generated.Laws.S08
import IsLaw.Generated.Laws.S09
import IsLaw.Generated.Laws.S10
import IsLaw.Generated.Laws.S11
import IsLaw.Generated.Laws.S12
import IsLaw.Generated.Laws.S13
import IsLaw.Generated.Laws.S14
import IsLaw.Generated.Laws.S15
import IsLaw.Generated.Laws.S16
import IsLaw.Generated.Laws.S17

namespace IsLaw.Generated.Laws
open IsLaw

def lawsIndex : CorpusIndex :=
  ⟨.A, 1724, [IsLaw.Generated.Laws.S00.shard, IsLaw.Generated.Laws.S01.shard, IsLaw.Generated.Laws.S02.shard, IsLaw.Generated.Laws.S03.shard, IsLaw.Generated.Laws.S04.shard, IsLaw.Generated.Laws.S05.shard, IsLaw.Generated.Laws.S06.shard, IsLaw.Generated.Laws.S07.shard, IsLaw.Generated.Laws.S08.shard, IsLaw.Generated.Laws.S09.shard, IsLaw.Generated.Laws.S10.shard, IsLaw.Generated.Laws.S11.shard, IsLaw.Generated.Laws.S12.shard, IsLaw.Generated.Laws.S13.shard, IsLaw.Generated.Laws.S14.shard, IsLaw.Generated.Laws.S15.shard, IsLaw.Generated.Laws.S16.shard, IsLaw.Generated.Laws.S17.shard]⟩

/-- Sönnun, sannreynd í kjarna Lean, á því að heildarvísir Lagasafns 158a (þar sem sannað er um hverja sneið
    fyrir sig að hún samsvari `Act`-skilgreiningum sínum) sé í strangri röð, samfelldur og með nákvæman fjölda. -/
theorem lawsIndex_ok : lawsIndex.ok = true := by decide +kernel

/-- Dæmi um vottorð um fjarveru, sannað gagnvart heildarvísi útgáfunnar með 1.724 lögum (999/2099 = 20990999). -/
def sampleAbsentCert : Proved (.actAbsent lawsIndex 20990999) :=
  ⟨.actAbsentAll lawsIndex 20990999 lawsIndex_ok (by decide +kernel)⟩

theorem sampleAbsent_holds : (Claim.actAbsent lawsIndex 20990999).Holds :=
  Proved.sound sampleAbsentCert

end IsLaw.Generated.Laws
