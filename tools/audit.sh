#!/usr/bin/env bash
# Ströng sannprófun á IsLaw:
# 1. Bregst ef EINHVER .lean-skrá inniheldur sorry, admit, native_decide, axiom, implemented_by eða @[extern.
# 2. Telur upp með breytilegum hætti SÉRHVERJA beinagrindarsneið (Laws/S*), tilvísanasneið (Refs/R*) og villusneið (Faults/F*),
#    auk setninga kjarnans, tilraunareglna og FrumvarpLintDemo, keyrir `#print axioms` á ÞÆR ALLAR
#    og framfylgir ströngum HVÍTLISTA (annaðhvort engar frumsendur eða hlutmengi
#    {propext, Classical.choice, Quot.sound}).
# Sneiðarnar Statutes/V*, Regulations/RV* og Regs/Corpus/R* eru utan sjálfgefna markmiðsins og eru kannaðar
# með tools/build-shards.sh og tools/build-reg-shards.sh.
set -euo pipefail
cd "$(dirname "$0")/.."
export PATH="$HOME/.elan/bin:$PATH"

if grep -rnE '\bsorry\b|\badmit\b|native_decide|^\s*axiom\s|implemented_by|@\[extern' --include='*.lean' IsLaw IsLaw.lean; then
  echo "FELLUR: bönnuð flýtileið í sönnun eða frumsenda fannst"
  exit 1
fi

FILE_COUNT=$(find IsLaw -name '*.lean' | wc -l)
echo "STENST: ekkert sorry, admit, native_decide, sérsniðin frumsenda, implemented_by eða extern í $FILE_COUNT Lean-skrám."

TMP_AUDIT=$(mktemp --suffix=.lean)
trap 'rm -f "$TMP_AUDIT"' EXIT

{
  echo "import IsLaw"
  echo ""
  echo "#print axioms IsLaw.Ref.ok_sound"
  echo "#print axioms IsLaw.Cert.sound"
  echo "#print axioms IsLaw.Evidence.toProved"
  echo "#print axioms IsLaw.Generated.Laws.lawsIndex_ok"
  echo "#print axioms IsLaw.Generated.Laws.sampleAbsent_holds"
  for f in $(ls IsLaw/Generated/Laws/S*.lean | sort); do
    base=$(basename "$f" .lean)
    echo "#print axioms IsLaw.Generated.Laws.${base}.shard_matches_acts"
  done
  for f in $(ls IsLaw/Generated/Refs/R*.lean | sort); do
    base=$(basename "$f" .lean)
    echo "#print axioms IsLaw.Generated.Refs.${base}.refs_all_ok"
  done
  for f in $(ls IsLaw/Generated/Faults/F*.lean | sort); do
    base=$(basename "$f" .lean)
    echo "#print axioms IsLaw.Generated.Faults.${base}.faults_all_ok"
  done
  echo "#print axioms IsLaw.Generated.Norms.Pilot.tekjuskatt_missing_84b_holds"
  echo "#print axioms IsLaw.Generated.Norms.Pilot.reg970_dup_17gr_holds"
  echo "#print axioms IsLaw.Generated.Norms.Pilot.stjskr_sample_ok"
  echo "#print axioms IsLaw.Generated.Norms.Pilot.stjskr_sample_complete"
  echo "#print axioms IsLaw.Tests.FrumvarpLintDemo.original_bill_findings"
  echo "#print axioms IsLaw.Tests.FrumvarpLintDemo.original_bill_strict_rejects"
  echo "#print axioms IsLaw.Tests.FrumvarpLintDemo.revised_bill_passes"
  echo "#print axioms IsLaw.Tests.FrumvarpLintDemo.revised_bill_strict_ok"
  echo "#print axioms IsLaw.Tests.FrumvarpLintDemo.delete_scoped_by_act"
  echo "#print axioms IsLaw.Tests.FrumvarpLintDemo.ambiguous_path_rejected"
  echo "#print axioms IsLaw.Norms.Stjornarskra.constAnchors_ok"
  echo "#print axioms IsLaw.Norms.Stjornarskra.stjornarskra_ok"
  echo "#print axioms IsLaw.Norms.Stjornarskra.coverage_ok"
  echo "#print axioms IsLaw.Norms.Stjornarskra.coverage_complete"
  echo "#print axioms IsLaw.Norms.Stjornarskra.coverage_items_length"
  echo "#print axioms IsLaw.Norms.Stjornarskra.worded_length"
  echo "#print axioms IsLaw.Norms.Stjornarskra.constAnchors_length"
  echo "#print axioms IsLaw.Norms.PublicLaw.publicLaw_all_ok"
  echo "#print axioms IsLaw.Norms.PublicLaw.publicLaw_article_counts"
  echo "#print axioms IsLaw.Norms.PublicLaw.publicLaw_norm_counts"
  echo "#print axioms IsLaw.Norms.PublicLaw.publicLaw_edge_counts"
  echo "#print axioms IsLaw.Norms.RightsAndEea.rightsAndEea_all_ok"
  echo "#print axioms IsLaw.Norms.RightsAndEea.rightsAndEea_article_counts"
  echo "#print axioms IsLaw.Norms.CoreSubstantive.coreSubstantive_all_ok"
  echo "#print axioms IsLaw.Norms.CoreSubstantive.coreSubstantive_article_counts"
  echo "#print axioms IsLaw.Norms.CoreSubstantive.coreSubstantive_norm_counts"
  echo "#print axioms IsLaw.Norms.CoreSubstantive.coreSubstantive_edge_counts"
  echo "#print axioms IsLaw.Norms.CoreSubstantive.mannvirki_all_articles_covered"
  echo "#print axioms IsLaw.Norms.CoreSubstantive.hegningarlog_general_part_covered"
  echo "#print axioms IsLaw.Norms.CoreSubstantive.fjarmalafyrirtaeki_84_neighbours"
  echo "#print axioms IsLaw.Unified.Atlas.atlas_const_anchors_ok"
  echo "#print axioms IsLaw.Unified.Atlas.atlas_all_ok"
  echo "#print axioms IsLaw.Unified.Atlas.atlas_reg_delegations_ok"
  echo "#print axioms IsLaw.Unified.Atlas.atlas_module_count"
  echo "#print axioms IsLaw.Unified.Atlas.atlas_const_anchor_count"
  echo "#print axioms IsLaw.Unified.Atlas.atlas_article_count"
  echo "#print axioms IsLaw.Unified.Atlas.atlas_norm_count"
  echo "#print axioms IsLaw.Unified.Atlas.atlas_link_count"
  echo "#print axioms IsLaw.Unified.Atlas.atlas_all_modules_distinct"
  echo "#print axioms IsLaw.Unified.Atlas.atlas_all_acts_live"
  echo "#print axioms IsLaw.Unified.Atlas.atlas_all_acts_in_corpus_index"
  echo "#print axioms IsLaw.Unified.Atlas.atlas_every_pillar_anchored_to_constitution"
  echo "#print axioms IsLaw.Unified.Atlas.atlas_honest_extracted_basis"
  echo "#print axioms IsLaw.Unified.Atlas.atlas_connects_corpus_index"
  echo "#print axioms IsLaw.Unified.Atlas.atlas_connects_tekjuskatt_fault"
  echo "#print axioms IsLaw.Unified.Atlas.atlas_connects_reg970_dup_fault"
  echo "#print axioms IsLaw.Unified.Atlas.atlas_connects_frumvarp_lint"
  echo "#print axioms IsLaw.Unified.Atlas.atlas_connects_admin_logic"
  echo "#print axioms IsLaw.Unified.Atlas.atlas_connects_real_althingi_bills"
  echo "#print axioms IsLaw.Logic.AdminProcedure.all_rule_locs_in_force"
  echo "#print axioms IsLaw.Logic.AdminProcedure.judicial_review_floor"
  echo "#print axioms IsLaw.Logic.AdminProcedure.remedy_chain_bounded"
  echo "#print axioms IsLaw.Logic.AdminProcedure.lex_specialis_deadline_trap_window"
  echo "#print axioms IsLaw.Logic.AdminProcedure.late_appeal_hard_cap"
  echo "#print axioms IsLaw.Logic.AdminProcedure.ombudsman_exhaustion_split"
  echo "#print axioms IsLaw.Logic.AdminProcedure.ombudsman_requires_exhaustion"
  echo "#print axioms IsLaw.Logic.AdminProcedure.ombudsman_separation_of_powers"
  echo "#print axioms IsLaw.Logic.AdminProcedure.all_appeal_rules_live_locs"
  echo "#print axioms IsLaw.Tests.RealAlthingiBillLint.real_bill_locs_in_force"
  echo "#print axioms IsLaw.Tests.RealAlthingiBillLint.bill158_17_catches_forgotten_heimild_shift"
  echo "#print axioms IsLaw.Tests.RealAlthingiBillLint.bill158_17_fixed_passes"
  echo "#print axioms IsLaw.Tests.RealAlthingiBillLint.bill158_46_catches_ambiguous_58gr"
  echo "#print axioms IsLaw.Tests.RealAlthingiBillLint.bill158_46_leaves_81gr_stale"
  echo "#print axioms IsLaw.Tests.RealAlthingiBillLint.bill158_46_fixed_passes"
  echo "#print axioms IsLaw.Tests.InternalFaultCerts.internal_fault_certs_count"
  echo "#print axioms IsLaw.Tests.InternalFaultCerts.internal_fault_certs_ok"
  echo "#print axioms IsLaw.Tests.InternalFaultCerts.internal_fault_certs_all_proved"
  echo "#print axioms IsLaw.Tests.InternalFaultCerts.proved_penal_G47_missing"
  echo "#print axioms IsLaw.Tests.InternalFaultCerts.proved_fjarsala_G16_repealed"
  echo "#print axioms IsLaw.Tests.InternalFaultCerts.proved_yfirtokur_G25_missing"
  echo "#print axioms IsLaw.Tests.InternalFaultCerts.penal_code_G47_universally_absent"
  echo "#print axioms IsLaw.Tests.CrossLawValidation.cross_law_fault_certs_count"
  echo "#print axioms IsLaw.Tests.CrossLawValidation.cross_law_fault_certs_ok"
  echo "#print axioms IsLaw.Tests.CrossLawValidation.cross_law_fault_certs_all_proved"
  echo "#print axioms IsLaw.Tests.CrossLawValidation.proved_jarðalög_G9_repealed"
  echo "#print axioms IsLaw.Tests.CrossLawValidation.proved_fjarmala_G17_repealed"
  echo "#print axioms IsLaw.Tests.CrossLawValidation.fisheries_1990_G5_universally_absent"
  echo "#print axioms IsLaw.Tests.CrossLawValidation.hub_validation_links_count"
  echo "#print axioms IsLaw.Tests.CrossLawValidation.hub_validation_links_ok"
  echo "#print axioms IsLaw.Tests.ParagraphFaultCerts.paragraph_fault_certs_count"
  echo "#print axioms IsLaw.Tests.ParagraphFaultCerts.paragraph_fault_certs_ok"
  echo "#print axioms IsLaw.Tests.ParagraphFaultCerts.paragraph_fault_certs_all_proved"
  echo "#print axioms IsLaw.Tests.ParagraphFaultCerts.paragraph_gaps_ok"
  echo "#print axioms IsLaw.Tests.ParagraphFaultCerts.paragraph_gaps_match"
  echo "#print axioms IsLaw.Norms.Radherraabyrgd.radherraabyrgd_ok"
  echo "#print axioms IsLaw.Norms.Radherraabyrgd.radherraabyrgd_article_count"
  echo "#print axioms IsLaw.Norms.Radherraabyrgd.radherraabyrgd_norm_count"
  echo "#print axioms IsLaw.Norms.Radherraabyrgd.radherraabyrgd_link_count"
} > "$TMP_AUDIT"

OUT=$(lake env lean "$TMP_AUDIT" 2>&1)

python3 - "$OUT" <<'PY'
import re, sys
out = sys.argv[1]
allowed = {"propext", "Classical.choice", "Quot.sound"}
# Sameinar línur sem framsetning Lean hefur brotið (hver #print axioms-færsla hefst á ')
entries: list[str] = []
for raw in out.splitlines():
    ln = raw.strip()
    if not ln:
        continue
    if ln.startswith("'") or not entries:
        entries.append(ln)
    else:
        entries[-1] = entries[-1] + " " + ln

checked = 0
bad = []
for ln in entries:
    if ln.endswith("does not depend on any axioms"):
        checked += 1
        continue
    m = re.match(r"^'([^']+)' depends on axioms: \[(.*)\]$", ln)
    if m:
        checked += 1
        axs = {a.strip() for a in m.group(2).split(",") if a.strip()}
        extra = axs - allowed
        if extra:
            bad.append((m.group(1), sorted(extra)))
    else:
        bad.append(("ÓVÆNT_LÍNA", [ln]))

print(f"Frumsendur kannaðar í {checked} lykilsetningum sjálfgefna markmiðsins IsLaw. "
      "Sneiðar V*, RV* og Regs/Corpus eru kannaðar með tools/build-shards.sh og tools/build-reg-shards.sh.")
if checked < 107 or bad:
    print("FELLUR: athugun á hvítlista frumsendna stenst ekki:", bad)
    sys.exit(1)
print("STENST: strangur hvítlisti staðfestur — sérhver könnuð setning notar aðeins ∅ eða ⊆ {propext, Classical.choice, Quot.sound}.")
PY
