#!/usr/bin/env bash
# Aftengd sannprófun reglugerðasneiða með takmarkaðri minnisnotkun fyrir IsLaw/Generated/Regulations/RV*.lean.
# Hver sneið er könnuð sér, með ströngum `#print axioms` hvítlista fyrir hverja sneið og
# án þess að .olean-skrár séu skrifaðar fyrir einstakar sneiðar:
#   1. Þýðir kjarnasafnið `IsLaw` og einingarnar `Regs/Corpus/R*` einu sinni með `lake build`.
#   2. Kannar sérhverja `IsLaw/Generated/Regulations/RV*.lean` samhliða (fjöldi samhliða verka, sjálfgefið 4)
#      með `lake env lean --stdin` (og bætir `#print axioms ...shard_all_ok` aftan við),
#      og krefst þess að frumsendur séu ∅ eða hlutmengi hvítlistans {propext, Classical.choice, Quot.sound}.
#   3. Skrifar tímastimplaða samantekt og niðurstöðu hverrar sneiðar í `results/build-log-regs.txt`.
#
# Notkun: tools/build-reg-shards.sh [FJÖLDI_VERKA]
# Umhverfisbreytur:
#   SHARD_SAMPLE="RV000 RV108"  kanna aðeins tilgreindar sneiðar (valhamur). Í valham er skráin
#                            skrifuð í build/build-log-regs-sample.txt nema LOG_FILE sé
#                            skilgreind, svo að birt skrá heildarkeyrslu skrifist ekki yfir.
#   LOG_FILE=slóð            hnekkir staðsetningu skrárinnar.
set -euo pipefail
cd "$(dirname "$0")/.."
export PATH="$HOME/.elan/bin:$PATH"

JOBS="${1:-4}"
SAMPLE_SHARDS="${SHARD_SAMPLE:-}"
if [ -n "$SAMPLE_SHARDS" ]; then
  LOG_FILE="${LOG_FILE:-build/build-log-regs-sample.txt}"
else
  LOG_FILE="${LOG_FILE:-results/build-log-regs.txt}"
fi
TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT

mkdir -p "$(dirname "$LOG_FILE")"
T0=$(date +%s)

echo "=== IsLaw: aftengd þýðing reglugerðasneiða og sannprófun frumsendna ===" | tee "$LOG_FILE"
echo "Tímastimpill: $(date -u +%Y-%m-%dT%H:%M:%SZ) | Samhliða verk: $JOBS" | tee -a "$LOG_FILE"
echo "" | tee -a "$LOG_FILE"

echo "[1/2] Þýði kjarnasafnið IsLaw..." | tee -a "$LOG_FILE"
CORE_T0=$(date +%s)
lake build IsLaw $(ls IsLaw/Generated/Regs/Corpus/R*.lean | sed -e "s:/:.:g" -e "s:\.lean$::") 2>&1 | tail -n 5 | tee -a "$LOG_FILE"
CORE_T1=$(date +%s)
echo "Bygging grunnsafns tók: $((CORE_T1 - CORE_T0))s" | tee -a "$LOG_FILE"
echo "" | tee -a "$LOG_FILE"

if [ -n "$SAMPLE_SHARDS" ]; then
  SHARDS=()
  for name in $SAMPLE_SHARDS; do
    f="IsLaw/Generated/Regulations/$name.lean"
    if [ ! -f "$f" ]; then
      echo "Umbeðin sneið fannst ekki: $f" | tee -a "$LOG_FILE"
      exit 1
    fi
    SHARDS+=("$f")
  done
else
  SHARDS=(IsLaw/Generated/Regulations/RV*.lean)
fi
if [ ! -e "${SHARDS[0]}" ]; then
  echo "Engar sneiðar fundust undir IsLaw/Generated/Regulations/RV*.lean — könnun sneiða sleppt." | tee -a "$LOG_FILE"
  exit 0
fi

echo "[2/2] Kanna ${#SHARDS[@]} aftengdar reglugerðasneiðar með 'lake env lean --stdin' (samhliða verk: $JOBS)..." | tee -a "$LOG_FILE"

check_one() {
  local f="$1"
  local tmp_dir="$2"
  local base
  base=$(basename "$f" .lean)
  local st0 st1 elapsed out status ax_status
  st0=$(date +%s)
  # Kyrrstæð vörn gegn bannorðum í hverri sneið
  if grep -qE '\bsorry\b|\badmit\b|native_decide|^\s*axiom\s|implemented_by|@\[extern' "$f"; then
    echo "FELLUR $base 0s bannorð_fannst" > "$tmp_dir/$base.res"
    return 1
  fi
  if out=$({ cat "$f"; printf '\n#print axioms IsLaw.Generated.Regulations.%s.shard_all_ok\n' "$base"; } | lake env lean --stdin 2>&1); then
    st1=$(date +%s)
    elapsed=$((st1 - st0))
    ax_status=$(python3 - "$out" "$base" <<'PY'
import re, sys
out, base = sys.argv[1], sys.argv[2]
allowed = {"propext", "Classical.choice", "Quot.sound"}
m1 = re.search(rf"'IsLaw\.Generated\.Regulations\.{base}\.shard_all_ok'\s+does not depend on any axioms", out)
m2 = re.search(rf"'IsLaw\.Generated\.Regulations\.{base}\.shard_all_ok'\s+depends on axioms:\s*\[([^\]]*)\]", out)
if m1:
    print("frumsendur=engar")
elif m2:
    axs = [a.strip() for a in m2.group(1).split(",") if a.strip()]
    bad = [a for a in axs if a not in allowed]
    if bad:
        print("ÓLEYFILEGAR_FRUMSENDUR:" + ",".join(bad))
        sys.exit(2)
    print("frumsendur=" + ",".join(axs))
else:
    print("LÍNA_UM_FRUMSENDUR_FANNST_EKKI")
    sys.exit(3)
PY
    ) || { echo "FELLUR $base ${elapsed}s $ax_status" > "$tmp_dir/$base.res"; return 1; }
    # Sækir talningar gerða, greina, reglna, tengsla og tilvísana úr setningum sneiðarinnar
    counts=$(python3 - "$f" <<'PY'
import re, sys
txt = open(sys.argv[1], encoding="utf-8").read()
a = re.search(r"shardActCount = (\d+)", txt)
r = re.search(r"shardArticleCount = (\d+)", txt)
n = re.search(r"shardNormCount = (\d+)", txt)
l = re.search(r"shardLinkCount = (\d+)", txt)
nr = re.search(r"shardNormRefCount = (\d+)", txt)
print(
    f"gerðir={a.group(1) if a else '?'} greinar={r.group(1) if r else '?'} reglur={n.group(1) if n else '?'} "
    f"tengsl={l.group(1) if l else '0'} tilvísanir={nr.group(1) if nr else '0'}"
)
PY
    )
    echo "STENST $base ${elapsed}s $counts $ax_status" > "$tmp_dir/$base.res"
  else
    st1=$(date +%s)
    elapsed=$((st1 - st0))
    err_head=$(echo "$out" | head -n 3 | tr '\n' ' ')
    echo "FELLUR $base ${elapsed}s $err_head" > "$tmp_dir/$base.res"
    return 1
  fi
}

export -f check_one

set +e
printf '%s\n' "${SHARDS[@]}" | xargs -P "$JOBS" -I {} bash -c 'check_one "$1" "$2"' _ {} "$TMP_DIR"
XRC=$?
set -e

PASS_CNT=0
FAIL_CNT=0
TOTAL_ACTS=0
TOTAL_ARTS=0
TOTAL_NORMS=0
TOTAL_LINKS=0
TOTAL_NORM_REFS=0

for f in "${SHARDS[@]}"; do
  base=$(basename "$f" .lean)
  line=$(cat "$TMP_DIR/$base.res" 2>/dev/null || echo "FELLUR $base 0s engin_niðurstaða")
  echo "  $line" | tee -a "$LOG_FILE"
  if [[ "$line" == "STENST "* ]]; then
    PASS_CNT=$((PASS_CNT + 1))
    a=$(echo "$line" | sed -n 's/.* gerðir=\([0-9]*\).*/\1/p')
    r=$(echo "$line" | sed -n 's/.* greinar=\([0-9]*\).*/\1/p')
    n=$(echo "$line" | sed -n 's/.* reglur=\([0-9]*\).*/\1/p')
    l=$(echo "$line" | sed -n 's/.* tengsl=\([0-9]*\).*/\1/p')
    nr=$(echo "$line" | sed -n 's/.* tilvísanir=\([0-9]*\).*/\1/p')
    TOTAL_ACTS=$((TOTAL_ACTS + ${a:-0}))
    TOTAL_ARTS=$((TOTAL_ARTS + ${r:-0}))
    TOTAL_NORMS=$((TOTAL_NORMS + ${n:-0}))
    TOTAL_LINKS=$((TOTAL_LINKS + ${l:-0}))
    TOTAL_NORM_REFS=$((TOTAL_NORM_REFS + ${nr:-0}))
  else
    FAIL_CNT=$((FAIL_CNT + 1))
  fi
done

T1=$(date +%s)
echo "" | tee -a "$LOG_FILE"
echo "SAMANTEKT: standast=$PASS_CNT falla=$FAIL_CNT sneiðar=${#SHARDS[@]} gerðir=$TOTAL_ACTS greinar=$TOTAL_ARTS reglur=$TOTAL_NORMS tengsl=$TOTAL_LINKS tilvísanir=$TOTAL_NORM_REFS heildartími=$((T1 - T0))s" | tee -a "$LOG_FILE"

if [ "$FAIL_CNT" -gt 0 ] || [ "$XRC" -ne 0 ]; then
  echo "SANNPRÓFUN SNEIÐA STENST EKKI: $FAIL_CNT af ${#SHARDS[@]} sneiðum standast ekki." | tee -a "$LOG_FILE"
  exit 1
fi
echo "SANNPRÓFUN SNEIÐA STENST: kjarninn yfirfór $PASS_CNT/${#SHARDS[@]} sneiðar með ströngum hvítlista frumsendna." | tee -a "$LOG_FILE"
