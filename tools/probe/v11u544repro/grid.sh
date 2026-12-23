#!/usr/bin/env bash
# grid2.sh OUT CASE_DIR... : golden once, then each "label=binary" in $BINS (space separated); env vars per label via ENV_<label>
set -u
OUT=$1; shift
for c in "$@"; do
  c=${c%/}; n=$(basename "$(dirname "$c")")_$(basename "$c"); w=$OUT/$n; mkdir -p "$w"
  if [ ! -f "$w/slpp_all/surelog.uhdm" ]; then
    (cd "$w" && "$SURELOG" -parse -nobuiltin -nocache "$(realpath "$OLDPWD/$c/dut.sv")" > surelog.log 2>&1)
    [ -f "$w/slpp_all/surelog.uhdm" ] && "$UHDM_DUMP" "$w/slpp_all/surelog.uhdm" > "$w/golden.dump" 2>&1
  fi
  [ -f "$w/slpp_all/surelog.uhdm" ] || { echo "$n SURELOG_FAIL"; continue; }
  line="$n"
  for lb in $BINS; do
    l=${lb%%=*}; b=${lb#*=}
    ev=ENV_$l; envs=${!ev:-}
    rm -f "$w/$l.uhdm"
    if ! env $envs "$b" "$c/dut.sv" --nobuiltin -o "$w/$l.uhdm" > "$w/$l.log" 2>&1; then line="$line $l:RC"; continue; fi
    "$UHDM_DUMP" "$w/$l.uhdm" > "$w/$l.dump" 2>&1
    "$UHDM_CMP" "$w/slpp_all/surelog.uhdm" "$w/$l.uhdm" > "$w/$l.cmp" 2>&1 && cm=EQ || cm=NE
    "$STRICT_CMP" --max 0 "$w/slpp_all/surelog.uhdm" "$w/$l.uhdm" > "$w/$l.strict" 2>&1 && sc=EQ || sc=NE
    line="$line $l:$cm/$sc:$(md5sum < "$w/$l.uhdm" | cut -c1-8)"
  done
  echo "$line"
done
