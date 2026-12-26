# Pass 833: the language version slang-uhdm reads (§ std2023Default833)

## The question

Eleven rows of the baselines read `SLANG_REJECT` with slang's
`language feature is not supported in version 1800-2017; use the --std option`:
the Surelog test Sv2023SoftUnionTolerance (both modes), the uhdm2rtlil tests
lrm_array_map, lrm_inside_tolerance and lrm_soft_union (both modes, and their
downstream rows). Surelog was given no version switch and wrote a clean
database for each. The language version is an input of the reading, not a
strictness of slang: where golden's reading sits had to be measured.

## The grid

Each cell is a minimal source, read by Surelog v2.3 (`-parse`, golden), by the
base binary (1800-2017), and by the base binary with `--std=1800-2023`.

| cell | construct | Surelog | 1800-2017 | 1800-2023 |
|---|---|---|---|---|
| soft_union | `union soft` (2023) | clean | rejected | STRICT_EQUAL |
| array_map | array method `map` (2023) | clean | rejected | STRICT_EQUAL |
| inside_tolerance | `inside {[a +/- b]}` (2023) | clean | rejected | CMP_NOTEQUAL |
| triple_quote, ifdef_expr, class_final, default_arg, ref_static, type_restriction | 2023 constructs | rejected | | |
| class_automatic | `class automatic` (removed in 2023) | clean | STRICT_EQUAL | rejected |
| timescale_in_module | `` `timescale`` inside a module (an error in 2023) | warning PP0129, clean | STRICT_EQUAL | rejected |
| unsized literal over 32 bits (decimal) | 2023 keeps the width | clean | CMP_NOTEQUAL (6 objects from golden) | CMP_NOTEQUAL (10 objects from golden, further) |
| unsized literal over 32 bits (hex), narrow literal | | clean | equal | equal |

The suite agrees: the base binary with `--std=1800-2023` rejects the Surelog
test TimescaleInModule, a CMP_EQUAL row of the baseline.

So golden reads neither version: it reads 1800-2017, plus the 1800-2023
constructs it knows. A default of 1800-2023 would move rows away from golden
(TimescaleInModule, every `class automatic`, every wide unsized literal), and a
default of 1800-2017 rejects rows golden reads.

## The law

uhdm_main.cpp, after the compilation is made: when the user gave no `--std` and
the 1800-2017 compilation holds a `WrongLanguageVersion` diagnostic (an error:
such a run writes no database), the process executes itself again with the same
arguments and `--std=1800-2023`, before it prints anything. A run 1800-2017
accepts never reaches the branch, so its bytes are the base's by construction
(the content scan of the gate shows it). Switch `R11U833_STD2023_OFF=1`:
the 1800-2017 rejection again.

## Cases

- tests/probe/r11u833repro/std2023/: soft_union and array_map (the law reads
  them, EQUAL), with their pairs packed_union and array_sum (1800-2017
  constructs: the law does not fire), and class_automatic and
  timescale_in_module (the reading stays 1800-2017, EQUAL).
- tools/probe/r11u833repro/cases/: the residue inside_tolerance (read now, not
  equal: golden's range object differs, an exporter difference); the
  abstentions soft_union_timescale and soft_union_class_automatic (neither
  reading is whole, the row stays rejected), soft_union_wide_dec (written, not
  equal; wide_dec_2017 is the same literal at 1800-2017, not equal too); and
  golden_rejects/ (the 2023 constructs Surelog v2.3 does not read).

The clauses: CLAUSES.

## Measured on the suite

The gate of this pass (stages probe, surelog, uhdm2rtlil, sv-tests):
lrm_array_map and lrm_soft_union (uhdm2rtlil, both modes) read SLANG_REJECT
to CMP_EQUAL; lrm_inside_tolerance (both modes) and the Surelog test
Sv2023SoftUnionTolerance (both modes, it holds an `inside` tolerance too) read
SLANG_REJECT to CMP_NOTEQUAL, open rows of the exporter like the residue case
inside_tolerance. No other row's status moved through the law, and no
database of the control moved (the content scan of the gate).

No independent verifier ran on this pass before delivery.
