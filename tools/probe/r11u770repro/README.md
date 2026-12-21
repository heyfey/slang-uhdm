# Pass 770 (r11u770): the UVM chain after passes 762, 766, 767 and 768

Base: a local commit (never pushed) = the pushed head 8af2698e1 plus passes
762 and 766 as verified, pass 767 and pass 768 as delivered. "Base" below is
that tree's build. Targets: the 156 UVM rows of sv-tests by distance to
golden; first the rows that pass uhdm-cmp and fail the strict comparator,
then the three rows at `decompile` and the one at `package uvm_pkg`, then
the causes behind pass 769's heads (read only). Pass 769 owns the importing
module's copy of a hoisted constructor local, a user package's task_func
listing and the packet_in / packet_out references; no hunk of this pass is
at one of their sites. No Surelog run on a UVM row or on BuildUVMPkg: every
golden comes from the cache. The equal UVM-style Surelog rows (SimpleUVM,
SeqDriver, MiniAmiq, ApbSlave both modes, Scoreboard default, BuildUVMPkg
both modes) read STRICT_EQUAL after every scratch build.

No independent verifier has run on this pass yet; the master assigns one.

## The 156 UVM rows by first divergence

| First divergence | Base | Law 1 | Laws 1 to 3 |
|---|---|---|---|
| `class_typespec (uvm_resource)` 53:3-53:32 (pass 769) | 115 | 117 | 117 |
| `class_typespec (uvm_resource)` 53:3-53:15 (pass 769) | 10 | 10 | 10 |
| STRICT_NOTEQUAL `file` (the eight uvm_classes_2 rows) | 8 | 8 | 0 |
| STRICT_EQUAL | 2 | 2 | 10 |
| `ref_typespec` packet_out / packet_in (pass 769) | 8 | 8 | 8 |
| `decompile` | 3 | 1 | 0 |
| `package` of a user package | 9 | 9 | 10 |
| `package uvm_pkg` | 1 | 1 | 1 |

Equal on the final build: apb_protocol_monitor, uvm_files (the base's),
and uvm_agent_class_2, uvm_component_class_2, uvm_driver_class_2,
uvm_env_class_2, uvm_monitor_class_2, uvm_scoreboard_class_2,
uvm_sequencer_class_2, uvm_test_class_2 (this pass). No row reads
CMP_EQUAL without STRICT_EQUAL.

## Laws

1. § lvCaptureBodyUnboundParse770 (src/UhdmExporter.cpp, inside
   § pkgLateTsLoopVarCapture420; switch R11U770_LVCAPUNBOUND_OFF). At the
   pinned Surelog the parse view leaves the loop body's references to a
   captured package loop variable unbound and mints no net; the elaborated
   view still binds and mints. Rows: chapter-16/16.2--assert-uvm and
   16.2--assume-uvm (uvm_component::m_set_full_name's `m_children[c]`) move
   to pass 769's head; the probe rows r11u420repro FN/fn06, fn13, fn14
   convert. Cases tests/probe/r11u770repro/cases/E; evidence cells with
   other differences in tools/probe/r11u770repro/cases/E.
2. § delayBodyCutsEagerBind770 (src/ExprEmit.cpp; switch
   R11U770_DELAYCUT_OFF). An in-body class method binds only through
   Surelog's eager walk up the statement chain; a delay control (and the
   body of a `wait`) is parented only after its statement is compiled, so a
   formal or local read in an eager window (a statement call's argument, an
   if condition) under `#N` stays bare in the parse view. Row:
   generated/uvm-examples/uvm_priority_grab_lock (`#10
   seq_item_port.item_done(REQ);`) moves to a user package's head. Cases
   tests/probe/r11u770repro/cases/G (25 cells, both modes).
3. § respanArgFileFollows770 (src/UhdmExporter.cpp, respanSpecArgs202;
   switch R11U770_RESPANFILE_OFF). A type argument re-located at a
   specialization's own site kept the file of the specialization's first
   spelling (setLoc keeps a file once set); golden writes the file of the
   span. Rows: the eight uvm_classes_2 rows (`uvm_resource#(TYPE)
   __tmp_rsrc__`, first spelling in uvm_resource_specializations.svh)
   convert. Cases tests/probe/r11u770repro/cases/H; the class-name arm
   abstains (H/h03 in tools: no cell across files).

4. § pkgTopTdVarDimEnd770 (src/UhdmExporter.cpp, the end of
   exportDesign; switch R11U770_PKGTOPVARDIMEND_OFF). Added after the gate
   below, on the master's note: on pass 771's base (767, 768 and 769
   together) 115 UVM rows pass uhdm-cmp and their first strict difference
   is the `endline` of the enum typedef `uvm_pkg::uvm_core_state`
   (uvm_object_globals.svh 693:1, golden to 714:35, ours to 704:18). With a
   top module, the elaborated package's shared typedef object (the one its
   last writer, a `$unit` class or a module, parents) takes writeNets'
   end-only stretch from a package VARIABLE of that typedef with an
   unpacked dimension (`uvm_core_state m_uvm_core_state[$];`, 714:35); the
   definition listing keeps the typedef's span; with no module (BuildUVMPkg)
   nothing moves. Cases tests/probe/r11u770repro/cases/J (j01 to j04, both
   modes STRICT_EQUAL); evidence j05 to j08 in tools. Measured on
   chapter-18/18.13.1--urandom_1 and chapter-16/16.12--property-uvm: the
   object reads golden's 693:1-714:35 at work@env and 693:1-704:18 at the
   package (those rows still fail uhdm-cmp on this base, which lacks 769).

Pairs and abstentions: CLAUSES. R11U770_OFF=1 gives the base's bytes on
every cell of the pass and on r11u420repro FN in both modes; each law's own
switch reverts only its cells.

## Causes past pass 769's heads (named, not fixed)

* `package uvm_pkg` (generated/uvm-examples/uvm_param_vif_config_db): the
  object-key comparison shows thousands of typespec copies golden makes
  under ref_typespecs (enum and vector typedefs of uvm_object_globals.svh)
  and a different vpiInstance on many of them; not decoded to a cell.
* A `$unit` import of the package plus a module: golden lists the
  OUT-OF-BODY definition of a class method as the class_defn's vpiMethod
  and hangs the index of a non-trailing select (`m_fields[i].get_access()`)
  at the hier_path inside that definition; ours keeps the prototype and the
  bit_select. tools/probe/r11u770repro/cases/I/i01 (and i03, i04, i08)
  against i02 (no module), i05 (no import), i06 (the import inside the
  module), i07 (an in-body method). Seen in chapter-18/18.13.1--urandom_1
  and chapter-16/16.12--property-uvm (uvm_reg::Xget_fields_accessX) and
  behind most rows with a module.
* Read on pass 771's base (767, 768 and 769 together; its binary run,
  not built, on chapter-18/18.13.1--urandom_1 and
  chapter-16/16.12--property-uvm): both pass uhdm-cmp and differ in two
  strict causes and one walk divergence (the strict comparator's `--max
  50` lists all of them). (a) `file` of the `int` under
  `uvm_resource#(TYPE)` at uvm_resource_defines.svh 53:17:
  § respanArgFileFollows770. (b) `endline` of `uvm_core_state`:
  § pkgTopTdVarDimEnd770. (c) one depth difference in the module's copy
  of the hoisted `__tmp_rsrc__` (golden's next object a class_var at depth
  2, ours a type_parameter `T` at depth 5): the importing module's copy,
  pass 769/771's ground, not decoded here.
* tools/probe/r11u770repro/cases/F: the UVM `uvm_resource_builtin_int_read`
  shape out of body; golden lists six copies of the hoisted local where
  ours lists two (pass 769's ground); the file of the type argument is
  golden's on the final build.

## Gate

One gate (probe, surelog, svtests) on the build of laws 1 to 3, exit 0:
probe regressions=0 conversions=11 changes=5 (this pass: r11u420repro
FN/fn06, fn13, fn14 and v11u420repro VF/vf12 converted, v11u454repro
VL/vl10 NOT_EQUAL to STRICT_NOTEQUAL type; the rest the base's, separated
with the base build), surelog regressions=0 conversions=2 (BuildUVMPkg,
the base's), svtests regressions=0 conversions=10 (the eight uvm_classes_2
rows this pass's, apb_protocol_monitor and uvm_files the base's). Law 4
came after the gate: measured on its cells (both modes, the switch off
giving the gated build's bytes on every cell of the pass), on the UVM-style
Surelog rows and on the table of the 156 rows, not on a gate.

## Evidence

Scratch tables: base.tsv and s3.tsv beside the pass's scratch binaries;
cells run with both views (`-parse -nobuiltin` and `-elabuhdm`), Surelog
logs free of ERR and SNT, slang logs free of error for every evidence cell
(F/f01 and F/f02 crash Surelog in the elaborated view and are not
evidence).
