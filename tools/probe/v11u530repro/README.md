# v11u530 — adversarial verification of pass 530 (member-read typespecs at four read sites, the typed import copy of a bailed or nested struct pattern)

Verifier of tools/probe/r11u530repro/README.md. Implementer's patch applied at 65303aebf,
reproduced there, then carried to **b1f8cc091** (pass 529 landed) and measured there.
Golden = Surelog v1.88 (LHS); ours = RHS.

## Verdict: ACCEPT-WITH-FIX

The implementer's five laws reproduce cell for cell (34 of 34 grid cells, both bases). The
import-copy predicate `readInBody530` (a word match over the importing scope's syntax) broke
ten legal cases that read EQUAL (or STRICT_NOTEQUAL) on the pristine binary; the value law and
the dimension law stamped typespecs golden does not carry on seven residue cases. Four
verifier fixes, all under `fixOn(530, ...)`, plus one that converts the claimed STRICT rows:

| fix | switch | law | what broke / what it does |
|---|---|---|---|
| procedural and non-reduced reads | `R11V530_BODYREAD_OFF` | § importBailPatTs530, § importNestedPatTs530 | a read in an always / initial / final block, a function or task body, a call's argument list, a variable declaration's initializer, or the member name of `x.NAME` typed the import copy; golden keeps it bare (only an elaboration-reduced read — continuous / net-declaration assign, port actual, port dimension, generate item — calls CompileHelper::getValue on the name). Broke: a_read_in_always, a_read_in_case_label, a_read_in_function, a_read_in_initial, a_read_in_task, a_always_in_genblock, a_var_init, a_member_name_collision, a_member_of_other_struct_param (EQUAL -> NOT equal), a_func_arg_in_assign (STRICT_NOTEQUAL -> NOT equal) |
| keep the law's reference | `R11V530_KEEPREF_OFF` | § importBailPatTs530, § importNestedPatTs530 | the residue the implementer could not locate: the elaborated-listing walk of § pkgPatInit131 (src/ParamEmit.cpp, the `own131` / `walk131` loop) replaces every imported pattern copy's reference with a fresh unparented, unnamed one; the law's reference (parented at the operation, named `work@<scope>`, golden's attachDeclParamTypespec) is now kept (`refs530()`). Converts im01, im08, ImportedDoubleCastedParameter d/t to EQUAL |
| `$bits` in a dimension | `R11V530_DIMBITS_OFF` | § patMemberReadDimTs530 | `[$bits(Cfg.A)-1:0]` sizes the member's type, golden's operand bare (d_bits_dim, d_bits_width_dim); `$clog2` and `$size` stay typed |
| resizing declared type, struct member | `R11V530_VALDECL_OFF` | § patMemberReadValueTs530 | the member's typespec only survives an untyped or keyword-integer parameter without packed dimensions (pv02, v_integer, v_bit1, v_int_narrow); a declared range or a typedef'd type resizes the value and golden types the constant with a fresh declared logic_typespec (v_vec32, v_bits_nonmember_dim, v_typedef_decl, d_dim_and_value); a struct-typed member (v_nested_member) stays bare. The law abstains on both |

`R11V530_OFF=1` drops the four fixes (the implementer's bytes).

## The § patMemberReadGenCondTs530 distinction, decoded

Both the module-level and the nested condition are evaluated by getValue(.., parent)
(third_party/Surelog/src/DesignCompile/DesignElaboration.cpp:1200). The operand
hierarchicalSelector types in place is whatever ModuleInstance::getComplexValue returns
(third_party/Surelog/src/Design/ModuleInstance.cpp:74-114): it reads the CALLING instance's own
complex-value map first (line 77 queries `this`, not the walked instance), then walks the
netlists' param_assigns. At module level `parent` is the module instance, whose map holds the
per-instance clone (DesignElaboration.cpp:2063-2067): the clone is typed, the database's
param_assign stays bare. Inside a generate block `parent` is the block's scope, whose map is
empty: the walk reaches the module netlist's param_assign Rhs (the database object) and types
it. The implementer's syntactic predicate (a GenerateBlock between the IfGenerate and the
module) is this rule; the grid confirms it at every nesting tried (if in if, if in for, if in a
case item, an else-if chain inside a block, a generate region, an interface, named and unnamed
blocks, three deep). Recorded in the law's comment.

## Reproduction (implementer's grid)

34 cells (27 tests/probe/r11u530repro, 7 tools/probe/r11u530repro), pristine vs patch, 65303aebf:
every verdict as the implementer's table (18 EQUAL, 9 STRICT_NOTEQUAL, 7 residue). On the
verified binary at b1f8cc091 two more convert: im01_cast_member_import and
im08_bail_read_in_child STRICT_NOTEQUAL -> EQUAL (the keep-ref fix); im03 moves its first
difference from fullname to type (the next object: golden keeps `hier_path A.Prefix` in the
continuous assign, ours folds); im05, im06 stay fullname (below).

## Attack grid (tools/probe/v11u530repro/cases/, uhdm-cmp + strict; per cell pristine -> binary)

| case | pristine 65303aebf | r11u530 patch (65303aebf) | pristine b1f8cc091 | verified (b1f8cc091) | where |
|---|---|---|---|---|---|
| GI/g_block_in_elseif | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| GI/g_elseif_in_block | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| GI/g_expr_cond | CMP_FAIL | STRICT | CMP_FAIL | STRICT:fullname | tests/probe |
| GI/g_if_in_case_noblock | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| GI/g_if_in_for | CMP_FAIL | EQUAL | CMP_FAIL | EQUAL | tests/probe |
| GI/g_if_in_for_noblock | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| GI/g_if_in_if_true | CMP_FAIL | EQUAL | CMP_FAIL | EQUAL | tests/probe |
| GI/g_iface | CMP_FAIL | STRICT | CMP_FAIL | STRICT:line | tests/probe |
| GI/g_localparam_struct | CMP_FAIL | STRICT | CMP_FAIL | STRICT:line | tests/probe |
| GI/g_named_outer | CMP_FAIL | EQUAL | CMP_FAIL | EQUAL | tests/probe |
| GI/g_nested_in_untaken | EQUAL | EQUAL | EQUAL | EQUAL | tests/probe |
| GI/g_param_in_block | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| GI/g_region | CMP_FAIL | STRICT | CMP_FAIL | STRICT:line | tests/probe |
| GI/g_select_cond | CMP_FAIL | STRICT | CMP_FAIL | STRICT:line | tests/probe |
| GI/g_three_deep | CMP_FAIL | EQUAL | CMP_FAIL | EQUAL | tests/probe |
| GI/g_two_insts | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| IM/a_always_and_assign | CMP_FAIL | STRICT:fullname | CMP_FAIL | EQUAL | tests/probe |
| IM/a_always_in_genblock | EQUAL | CMP_FAIL **break** | EQUAL | EQUAL | tests/probe |
| IM/a_array_of_struct | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| IM/a_explicit_import | CMP_FAIL | STRICT | CMP_FAIL | EQUAL | tests/probe |
| IM/a_func_arg_in_assign | STRICT:type | CMP_FAIL **break** | STRICT:type | STRICT:type | tests/probe |
| IM/a_member_collision_and_read | CMP_FAIL | STRICT:fullname | CMP_FAIL | EQUAL | tests/probe |
| IM/a_member_name_collision | EQUAL | CMP_FAIL **break** | EQUAL | EQUAL | tests/probe |
| IM/a_member_of_other_struct_param | EQUAL | CMP_FAIL **break** | EQUAL | EQUAL | tests/probe |
| IM/a_nested_iface | CMP_FAIL | STRICT | CMP_FAIL | EQUAL | tests/probe |
| IM/a_nested_localparam_init | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| IM/a_nested_override_and_body | CMP_FAIL | STRICT | CMP_FAIL | EQUAL | tests/probe |
| IM/a_nested_two_importers | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| IM/a_net_decl_assign | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| IM/a_packed_array_member | CMP_FAIL | STRICT | CMP_FAIL | EQUAL | tests/probe |
| IM/a_port_named_same | CMP_FAIL | STRICT | CMP_FAIL | STRICT:fullname | tests/probe |
| IM/a_read_in_always | EQUAL | CMP_FAIL **break** | EQUAL | EQUAL | tests/probe |
| IM/a_read_in_case_label | EQUAL | CMP_FAIL **break** | EQUAL | EQUAL | tests/probe |
| IM/a_read_in_function | EQUAL | CMP_FAIL **break** | EQUAL | EQUAL | tests/probe |
| IM/a_read_in_genblock | CMP_FAIL | STRICT | CMP_FAIL | EQUAL | tests/probe |
| IM/a_read_in_initial | EQUAL | CMP_FAIL **break** | EQUAL | EQUAL | tests/probe |
| IM/a_read_in_localparam | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| IM/a_read_in_port_type | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| IM/a_read_in_task | EQUAL | CMP_FAIL **break** | EQUAL | EQUAL | tests/probe |
| IM/a_var_init | EQUAL | CMP_FAIL **break** | EQUAL | EQUAL | tests/probe |
| IM/a_w1 | EQUAL | EQUAL | EQUAL | EQUAL | tests/probe |
| IM/a_w128 | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| IM/a_w32 | EQUAL | EQUAL | EQUAL | EQUAL | tests/probe |
| IM/a_w64 | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| IM/a_w65 | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| IM/a_wide_override_and_body | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| PD/d_bits_dim | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| PD/d_bits_width_dim | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| PD/d_clog2_dim | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| PD/d_dim_and_value | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| PD/d_iface | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| PD/d_in_genblock | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| PD/d_packed_and_unpacked | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| PD/d_size_dim | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| PD/d_two_declarators | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| PD/d_two_insts | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| PD/d_type_param | EQUAL | EQUAL | EQUAL | EQUAL | tests/probe |
| PD/d_typedef_dim | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| PV/v_bit1 | CMP_FAIL | EQUAL | CMP_FAIL | EQUAL | tests/probe |
| PV/v_bits_init | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| PV/v_bits_nonmember_dim | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| PV/v_chain | CMP_FAIL | EQUAL | CMP_FAIL | EQUAL | tests/probe |
| PV/v_enum_member | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| PV/v_expr_assign | CMP_FAIL | EQUAL | CMP_FAIL | EQUAL | tests/probe |
| PV/v_iface | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| PV/v_int_narrow | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| PV/v_integer | CMP_FAIL | EQUAL | CMP_FAIL | EQUAL | tests/probe |
| PV/v_local_struct | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| PV/v_nested_member | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| PV/v_override_struct | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| PV/v_shadow_name | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| PV/v_to_child | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| PV/v_typedef_decl | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| PV/v_typedef_member | CMP_FAIL | EQUAL | CMP_FAIL | EQUAL | tests/probe |
| PV/v_unpacked_struct | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| PV/v_untyped_vec_member | CMP_FAIL | EQUAL | CMP_FAIL | EQUAL | tests/probe |
| PV/v_vec32 | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |
| PV/v_wide_member | CMP_FAIL | CMP_FAIL | CMP_FAIL | CMP_FAIL | tools/probe (residue) |

Breaks (pristine right, implementer's patch wrong): 10, all fixed; 0 on the verified binary.
Stamps golden lacks on wrong->wrong cells (counted by span, golden vs ours, every typed
constant / operation): 7 on the implementer's patch (d_bits_dim, d_bits_width_dim,
v_nested_member, and a wrong actual on d_dim_and_value, v_vec32, v_bits_nonmember_dim,
v_typedef_decl), 0 on the verified binary. 37 cases moved to
tests/probe/v11u530repro/cases/<grid>/<case>/ with a LAW file; 41 residues stay here.

## Residues (first differing object; the law's own objects match golden in each)

- cond_pattern_packed_struct_array_elem d/t (fullname(2), § patMemberReadGenCondTs530): two
  stamped operand references (depth 5) carry `work@dut` in ours and no full name in golden; the
  grid's nested conditions (gi04, g_if_in_for, ...) all read golden's `work@<inst>`. Same face
  as g_expr_cond fullname(4) (`if (pt.Y == 5'd1 && pt.Z != 5'd0)`): a member read that is an
  operand of an operator in the condition gets an UNNAMED reference in golden, a bare `if (pt.Y)`
  or `pt.Y[0]` a named one. Measured on these cells, not decoded; the stamp is shared with
  § patMemberReadInPlaceTs498 and was left alone.
- GI line(2) cells (gi01 gi10 gi11, g_iface g_localparam_struct g_region g_select_cond) and
  GenerateElseBlockNestedIf col(2): the taken block nested in an unnamed block spans
  `begin`..`end` in golden, its single item in ours (the implementer's face). gi08 fullname: the
  case item's `named_begin` name (the implementer's note).
- a_func_arg_in_assign (type, pristine and verified alike): golden keeps the `func_call inc`,
  ours folds it to a constant; not this pass.
- im05_whole_param_read, im06_nested_pattern_port, a_port_named_same (fullname): the copy's reference is still unnamed and
  unparented in the elaborated listing although the keep-ref branch fires (trace `keep ref`):
  another stage re-mints it for a whole-parameter read (`assign o = A`) and for a nested copy
  read as a port actual. Not located.
- a_w64 / a_w65 / a_w128, a_array_of_struct, a_wide_override_and_body, a_nested_two_importers,
  a_read_in_localparam, a_read_in_port_type, a_nested_localparam_init, a_net_decl_assign: the
  import copy's typing matches golden; the first difference is elsewhere (member operand sizes
  of the wide pattern, the override's child copy, the localparam's own fold).
- PD d_* (dim stamps match golden), PV v_* residues (stamps match or abstain): the instance
  parameter's own value / select / range (pd07, pd08 shapes) and the resized constant of a
  ranged parameter (golden's fresh declared logic_typespec, size of the declared range).
- GI g_block_in_elseif, g_elseif_in_block, g_param_in_block, g_two_insts, g_if_in_for_noblock,
  g_if_in_case_noblock: condition stamps match golden; gen-scope naming / span (gi05 face) or a
  block localparam's own fold.

## Switch-off identity (final binary, base b1f8cc091)

175 databases: the 113 grid cases (implementer's 34 + 79 attack), 21 probe cases (20 random,
seed 5302, + k06_nested_genif_in_genfor), 22 uhdm2rtlil rows x 2 modes (20 random +
ImportedDoubleCastedParameter + cond_pattern_packed_struct_array_elem), same work-directory
paths, old outputs deleted first.

| configuration | databases differing |
|---|---|
| `R11U530_OFF=1` vs pristine b1f8cc091 | 0 of 175 |
| `R11U530_DIMMEMBERTS_OFF=1` vs verified | 14: PD cases + pv05 only |
| `R11U530_GENCONDMEMBERTS_OFF=1` vs verified | 24: GI cases, k06, cond_pattern_packed_struct_array_elem d/t only |
| `R11U530_VALMEMBERTS_OFF=1` vs verified | 19: PV cases only |
| `R11U530_BAILPATTS_OFF=1` vs verified | 18: bail-shape IM cases, ImportedDoubleCastedParameter d/t only |
| `R11U530_NESTPATTS_OFF=1` vs verified | 4: nested-shape IM cases only |
| `R11V530_OFF=1` vs verified | 39: the fixed cells only |

## Full gate, final binary at b1f8cc091 against the control rows of /tmp/int529

Binary: build of this tree at b1f8cc091 (`R11U530_*` and `R11V530_*` all on); main-checkout
harness scripts with SLANG_UHDM set; Surelog suite = the control csv's names minus the fenced
tests (dropped by word boundary inside the filter script).

| stage | rows | moved toward golden | moved away |
|---|---|---|---|
| probe, the main tree's tests/probe | 34870 | 3: v11u137repro/brk/cases/k06_nested_genif_in_genfor NOT_EQUAL -> STRICT_NOTEQUAL fullname(1); r11u210repro/cases/W/w01 and r11u217verify/cases/W/w02 NOT_EQUAL -> EQUAL (wide package patterns read in a continuous assign: § importBailPatTs530 with the kept reference) | 0 |
| probe, this pass's cases (`--filter '^(r11u530repro\|v11u530repro)/'`, this tree) | 64 | 50 EQUAL, 14 STRICT_NOTEQUAL (r11u530: gi01 gi08 gi10 gi11 im03 im05 im06; v11u530: g_expr_cond g_iface g_localparam_struct g_region g_select_cond a_func_arg_in_assign a_port_named_same) | 0 NOT_EQUAL |
| uhdm2rtlil corpus, both modes | 3066 | 4: ImportedDoubleCastedParameter d/t CMP_NOTEQUAL -> CMP_EQUAL (strict equal); cond_pattern_packed_struct_array_elem d/t CMP_NOTEQUAL -> STRICT_NOTEQUAL fullname(2) | 0 |
| Surelog suite minus the fenced tests, both modes | 1758 | 6: NoReducTypespec d/t CMP_NOTEQUAL -> CMP_EQUAL (strict equal); GenerateElseBlockNestedIf d/t -> STRICT_NOTEQUAL col(2); AssignmentPatternInAssignmentPattern d/t -> STRICT_NOTEQUAL fullname(1) | 0 |
| sv-tests | 2346 | 0 (csv byte-identical to the control: EQUAL 1936, DIFFERENT 5, TIMEOUT 2, ...) | 0 |
| downstream (uhdm2rtlil plugin, --jobs 2) | 1533 | 0 (IDENTICAL 1361, EQUIVALENT 73, SLANG_REJECT 66, DIVERGENT 21, STATUS_DIFF 10, SURELOG_FAIL 2, as the control) | 0 |

Against the implementer's claim: ImportedDoubleCastedParameter d/t now reads CMP_EQUAL (claimed
STRICT_NOTEQUAL; the keep-ref fix). Probe: two more cases toward golden than claimed (w01, w02).
Every other claimed mover reproduces.

The gate was measured on the build before the last edit, which only extends the
§ patMemberReadGenCondTs530 comment with the decode above; the build of the delivered tree
writes 112 of 112 grid databases byte-identical to the measured binary's.

## Evidence

tools/probe/v11u530repro/cases/ (41 residue cases), tests/probe/v11u530repro/cases/ (37 cases,
each with a LAW file). Each case's first line states its shape.
