# Pass 764 (implementer): ibex_top and ibex_top_tracing, the chain onward

Base: the local commit 0032b81cdc (head a261656fc plus pass 761 as
verified), Surelog and UHDM v1.96. Targets: uhdm2rtlil ibex_top and
ibex_top_tracing, both gate modes (goldens from the cache; Surelog was never
run on them, on Earlgrey_0_1 or on any other suite row). Every cell was run
in both modes (default and `-elabuhdm` / `--elabuhdm`) against golden on the
base binary and on this pass's binary; exit statuses were 0 everywhere, no
slang log holds `error`, no Surelog log `ERR:` or `SNT:`. Cases: 57 cells
STRICT_EQUAL in both modes under tests/probe/r11u764repro/cases (P Q R T X
Z); residues, abstentions and the next cause's cells under
tools/probe/r11u764repro/cases (P Q R T U X Y Z). Clause table: `CLAUSES`
here. Switch-off identity: with `R11U764_OFF=1` the final binary writes the
base's bytes on every cell (270 of 270, both modes) and on both rows in both
modes. Earlgrey_0_1 stays STRICT_EQUAL in both modes after every scratch
build. No independent verifier has run yet.

## The chain

| step | ibex_top_tracing | ibex_top | removed by |
|---|---|---|---|
| base | uhdm-cmp: ibex_core.sv 42:67, the `RndCnstLfsrPerm` constant (golden BIN, no parent, nameless ref_typespec onto `lfsr_perm_t`; ours HEX, parented at the param_assign, named ref onto a fresh int_typespec) | uhdm-cmp: the whole module_inst work@ibex_top | - |
| 1 | the int_typespec: the "typedef'd vector parameter initialized by a parameter reference" arm minted it for every typedef; golden does so only for a SIGNED typedef, an unsigned one shares the parameter's own typedef typespec | same parameters | § tdParamRefUnsignedShares764 |
| 2 | the encoding: the override inherits the source's BIN constant through a typedef name as through the keyword (the landed keyword rule § ovRefWideBin522) | - | § ovRefWideBinTdAlias764 |
| 3 | ibex_core.sv 1587:50, `rvfi_stage_ixl[i] <= CSR_MISA_MXL;` in the rvfi generate loop: golden `INT:1` decompiled `1`, parented at ibex_pkg's param_assign, ref_typespec named after the instance; ours `2'd1` DEC, no parent, no typespec | - | § genProcAsgPkgFoldTs764, § genPkgReadValueForm764 |
| 4 | uhdm-cmp EQUAL in both modes; strict: `file` (see the end) | ibex_top.sv 69 / 71, `output prim_ram_1p_pkg::ram_1p_cfg_rsp_t [ibex_pkg::IC_NUM_WAYS-1:0] ram_cfg_icache_tag_o` assigned in `gen_norams`: golden a packed_array_net, ours a packed_array_var with struct_var elements | § genReadScopedOutPortStaysNet764 |
| 5 (next, open) | strict STRICT_NOTEQUAL `file`, 125 objects (file 97, line 38, col 38, endline 63, endcol 63, fullname 2): the `ibex_pkg::pmp_cfg_t` struct_typespec copies carry golden's file ibex_core.sv with the span 114:47-343:55 where ours says ibex_pmp.sv, and golden's ibex_pmp.sv 114:47-114:57 / ibex_cs_registers.sv 134:46-134:56 where ours keeps ibex_pkg.sv 433:11-439:4; `priv_lvl_e` likewise (ibex_pmp.sv 132:48 against ibex_pkg.sv 216:3); one operation at ibex_top.sv 940:7 against 939:12 | uhdm-cmp: LHS `<null>` against `logic_var work@ibex_top.ic_tag_req`: in `gen_norams`, `assign unused_ram_inputs = (\|ic_tag_req) & ic_tag_write & ... & (\|NumAddrScrRounds);` golden leaves every reference of the right side unbound and hangs the folded `NumAddrScrRounds` at its param_assign with a ref_typespec named `work@ibex_top`; ours binds the references and keeps the fold at its operation, named after the generate scope. Default mode only (the elaborated mode is equal on the cells). Minimal cell tools/probe/r11u764repro/cases/U/u33_two_ops: a generate-LOCAL target and a parameter read on the right side; u28 (no parameter) and u02 / u13 (a module-level target) are equal | - |

Rows on the final binary: CMP_NOTEQUAL (NOT_EQUAL stage1) on ibex_top in
both modes, as on the base; ibex_top_tracing now passes uhdm-cmp in both
modes and is STRICT_NOTEQUAL (`file`) in both. Order-free dump-line
distance to golden (golden-only/ours-only lines, ids stripped), base to
final: ibex_top 59602/1947 to 59505/1910 (default), 59577/1922 to
59480/1885 (testflags); ibex_top_tracing 73657/2618 to 73506/2588,
73632/2593 to 73481/2563. That distance counts every dump print of a shared
object, so it stays high where the strict comparator, which canonicalises
identity, reads 125 objects.

## Laws

### § tdParamRefUnsignedShares764 (R11U764_TDREFUNSIGNED_OFF; ParamEmit.cpp patchParamTypespecs, the "typedef'd vector parameter initialized by a module-local parameter reference" arm)

Grid Z: `localparam t_t P = R` with R a parameter holding `8'h5a`. With
`typedef logic [7:0] t_t` (z04) golden types the folded constant with the
parameter's own typedef typespec (`logic_typespec 't_t' ^parameter P`), with
`typedef logic signed [7:0] t_t` (z05) it writes a fresh unlocated
int_typespec, which is what the arm wrote for both. The top module (z03
against z06), an overridable parameter (z02 against z11), a package typedef
(z07, z08) and an override actual `.P(Q)` (X x_n_ov against x_n_init) take
the same boundary. The law makes the arm decline for an unsigned type, and
the default arm below shares the typedef typespec. On the row this was half
of the `RndCnstLfsrPerm` / `RndCnstLfsrSeed` divergence.

### § ovRefWideBinTdAlias764 (R11U764_OVREFBINALIAS_OFF; ParamEmit.cpp, § ovRefWideBin522's fence)

§ ovRefWideBin522 copies an overriding parameter reference's BIN constant
(wider than 64 bits) onto the overridden parameter when the formal is a
keyword packed logic type. Golden does the same when the formal is a TYPEDEF
name over a packed logic vector or array: Q q10 (`typedef logic [19:0][7:0]
t_t`, a concatenation default overridden through two hops) against q12 (the
keyword, already equal); q14 (under a generate scope) and q15 (two
instances) alike. Abstains: a typedef'd element (`typedef b_t [19:0] t_t`,
q13) and a `bit` typedef (q17); golden writes BIN on both (residues).
The encoding question the brief asked: golden writes BIN where the override
REFERENCES a parameter whose own constant is BIN (the package concatenation
`{160'h...}` folds to BIN), and keeps the literal's own base where the
default is a plain literal (s02's HEX); the number of hops does not matter
(h1 and h2 cells read the same).

### § genProcAsgPkgFoldTs764 (R11U764_GENPROCASG_OFF; ExprEmit.cpp, § procAsgRhsPkgFoldTs471's gate)

The whole right side of a procedural assignment folding an imported package
parameter carries the per-reference typespec clone named after the owning
instance and hangs at the package's param_assign. The landed law covers the
module body (r02); golden does the same in an `always` of a generate scope
(r01, r20 always_comb, r21 if-generate, r18 two instances, r19 a
typedef-named type, r08 an int, r22 a localparam), exactly as it already
did for a module parameter (r10). A for-stmt (r27) keeps the reference, as
§ genScopeProcOpFoldTs75 fences it. An `initial` (r28: golden keeps the
reference, the base folds) and a nested generate (r17) are outside.

### § genPkgReadValueForm764 (R11U764_GENREADFORM_OFF; ExprEmit.cpp, beside § pkgQualCaReadValueForm475)

Inside a generate scope (an `always` of the scope, or a continuous
assignment's right side there) the fold of a package parameter is its
reduced value: `2'd1` reads `INT:1` decompiled `1` (r01), `8'd200` INT:200
(r15), `4'sd5` INT:5 (r26), `4'o11` UINT:9 (r25); HEX (r13) and BIN (r05)
keep the written form; an operand (r16) and a continuous assignment (r04)
alike. In the module body the same reads keep `2'd1` (r02, r24; the module
body continuous assignment r03 also keeps DEC). An `initial` abstains
(r28). The definition view's qualified read `pk::M` (r12, golden INT there
too) is not reached: residue.

### § genReadScopedOutPortStaysNet764 (R11U764_GENOUTNET_OFF; ModuleEmit.cpp, § genReadScopedPortStaysNet704's gate)

§ genReadScopedPortStaysNet704 keeps a top-view port a packed_array_net when
a generate scope reads it, if its element type is written `::`-scoped and
passes the strict net scan; it tested `SymbolKind::Net` and so never
reached an OUTPUT port, which slang reads as a variable because its data
type is written (IEEE 1800-2017 23.2.2.3). Golden keeps the net there too
when the port is declared without `var`: T t01 (`assign o = '{default:
pk::D};` in an if-generate), t07, and the residue cells t05 (`'0`), t14 (a
generate-for bit), t16 (always_comb), t10 (a read) all now carry golden's
packed_array_net. Boundaries: `output var` (t09) is a variable in golden;
an alias of the packed array (t11), a nested struct member (t12, the strict
scan) and the imported spelling (t13) are variables by the landed rules;
the child view (t02) never takes the generate-read arm; without a generate
scope the base already nets (t04).

## Residues and Surelog bugs

- Q q13 (`typedef b_t [19:0] t_t`) and q17 (`typedef bit [159:0] t_t`):
  golden BIN, ours HEX (the fence of § ovRefWideBin522 and of this pass).
- Q q01 / q05 / q11 (a 1-D wide typedef), q02 / q04 / q06 / q08 (2-D
  literal defaults), P p02 / p04 / p07 / p12: the module's import copy of
  the package typedef `pk::t_t` (golden lists a `ref_typespec (work@c.D)`
  aliasing the package typedef and a second copy of the logic_typespec; ours
  neither) and, in 2-D cells, the nameless parentless constant of the
  instance. Q q16: the same plus a read in an operation.
- Z z10 (`typedef logic [7:0]`, value -1): another field of the base.
- R r03 (module-body continuous assignment): golden's fold hangs at the
  cont_assign with the ref_typespec named after the instance, ours at the
  package's param_assign named after the definition (a base cause, both
  modes). r06 (an untyped package parameter): parent and the package's own
  ref_typespec. r12 (the definition view's qualified read). r17 (nested
  generate: the enum_const actual's encoding). r28 (`initial`: golden keeps
  the reference). r29 (an interface's generate block is a `begin` in ours).
- T t03 / t05 / t06 / t09-t16: other fields of the base (an unreferenced
  array_typespec, the pattern's members) once the net kind is golden's.
- The typedef-named wide default (verifier cells W w02, w08), the aliased
  struct stretch (I i04, i10) and the k30 shape were not reached by the
  chain in this round.

No Surelog bug decidable by the LRM was found in this round (the
reference-binding difference of step 5 is Surelog's elaboration order, not
a value the LRM decides).
