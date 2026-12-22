# r11u777repro: the 21 open UVM rows of sv-tests, from the importer copies' method arguments onward

Base: the pushed head ce319eb3a5 plus pass 774 as delivered (a local
commit). Implementer pass. No independent verifier has run yet; the master
assigns one.

## Step 0: the rows on the base

- 19 rows stop at `visited.exists(succ)` (uvm_phase.svh 1782:29, the
  importing packages' copies of uvm_phase::sync). Golden binds the argument
  to `ref_var visited` (1771:13); ours bound the loop variable `succ`
  (1781:34). 16 of the 19 fail uhdm-cmp, which mis-pairs after the failed
  match. The other 3 pass it (uvm_messaging_example,
  uvm_priority_arbitration, uvm_priority_grab_lock).
- 2 rows (uvm_many_to_one, uvm_use_models_pipelined_get_put) stop at the
  home object of `foreach (with_phase.m_predecessors[pred])`
  (uvm_phase.svh 917:40, b_pkg's copy of uvm_phase::add). Golden's
  array_typespec `edges_t` there begins with a typedef_alias ref_typespec;
  ours begins with the range (cause C, open).
- The 12 sampled equal UVM rows and the suite rows read STRICT_EQUAL.

## § cloneMethodArgBindsRecvActual777

src/UhdmExporter.cpp, in drainCloneArrayRecvArgMint193. Switch
`R11U777_RECVACTUAL_OFF`.

UHDM's `method_func_call::DeepClone` (templates/clone_tree.cpp), when the
call's parent is a hier_path whose last element is a ref_obj bound to an
object, binds every argument ref_obj that is bare, or bound to an object of
its own name, to that object. If the object is an array_var, the producer
first mints an element variable (§ cloneArrayRecvArgMintsElemVar193). If it
is a string, § cloneBuiltinMethodArgBindsReceiver184 applies. Every other
receiver object was not reproduced: a ref_var (a local of a class typedef
array, laws 747/772) or an io_decl.

Cases are in tests/probe/r11u777repro/cases/A:

- a01 is a loop variable, a03 a local handle, a04 a formal, a11 an io_decl
  receiver and a13 two importers. Each pairs with a02, which has no
  importer.
- Abstentions:
  - a05 is a task call (cloned without the override);
  - a14 is an index select;
  - a10 is a class_var receiver with a user method, already bound;
  - tools/probe A/a06 is a property receiver: it is unbound in the copy,
    and Surelog fails the elaborated view (see below).
- Residues (other first divergences, unchanged):
  - a07 and a08 have array_var receivers;
  - a09 is a package function;
  - a12 is an in-body method.

## cloneHomeShadowLoopVar777 (REJECTED by the verifier, code cut)

The verifier of this pass (tools/probe/v11u777repro/README.md) cut this
law: the object it types is our minted home ref_var, which golden does not
hold (pass 781's first cause). Its cases b02 and b03 moved to
tools/probe/r11u777repro/cases/B as residue cells. What follows is the
implementer's text as delivered (it was in src/UhdmExporter.cpp, in
cloneHomeLoopVarBind774, switch `R11U777_SHADOWLV_OFF`).

Take `uvm_phase succ; foreach (edges[succ])` (uvm_phase_hopper.svh 756-758).
There the class listing lists the loop variable as a ref_var typed with the
local's class_typespec. Golden types the importer copy's home object with
that same typespec (756:7). Law 774 took only an array_var, a class_var or a
scalar over a dotted reference; this law adds the shadowed ref_var.

- tools/probe B/b01 moves from STRICT_NOTEQUAL type to STRICT_NOTEQUAL
  depth (next cause, below).
- b02 (no local) and b03 (no importer) are equal on the base and keep the
  base's bytes.

## § cloneRecvArgOverForVar777

src/ParamEmit.cpp (the cloneForIncBindsHomeVar238 drain), with the set
`cloneArgTookRecv777` in src/law/LawState.h, which the 184 drain and the
first law fill. Switch `R11U777_FORARGRECV_OFF`.

Law 238's drain ran after law 184's and took back a for-header loop variable
that was a direct argument of a string method. UVM uvm_component::lookup's
`name.substr(i, (i+1))`: golden binds the direct `i` to the io_decl `name`,
and the `i` of `i+1` to the home loop variable. Law 744 skips such arguments
for class receivers; this law skips them for the receivers of 184 and of the
first law.

- E/e01 converts.
- e02 (a plain local) was already equal.

## Measurements

- Cells: STRICT_EQUAL in all four modes (nobuiltin and builtin, parse and
  elab) for every tests/probe case. Objects beyond golden and the base,
  counted by kind + name + line:col + parent: 0 in all 116 cell-modes.
- Neighbour scan: 1486 probe cells that import a package and hold a loop or
  a method call, our binary on the base and the final build. They moved only
  the pass's own cases and three cells outside it, each toward golden:
  - tools/probe/r11u774repro X/x01 reads STRICT_EQUAL in all modes;
  - tools/probe/v11u252repro VR/vr02 moves from NOT_EQUAL stage1 to
    STRICT_EQUAL in both parse modes and to STRICT_NOTEQUAL fullname in the
    elab modes;
  - tools/probe B/b01.
- Rows: see the pass report; the suite rows and 12 sampled equal UVM rows
  keep STRICT_EQUAL.

## Residues and the next causes

- B2 (tools/probe B/b01, and the hopper rows after this pass): golden's second
  view of the importing package binds the copy's loop variable to an object
  the walk has already entered. Ours binds a second home object. Without the
  shadow (b02) golden also writes one per view. An attempt to rebind to the
  first view's object did not fire: at the save both views already bind the
  one object in ours, so the walk difference has another source. Not
  understood yet.
- C: the aliased `edges_t` copy of b_pkg's home objects (two rows). No
  minimal cell yet: the row sources name no typedef of edges_t.
- `uvm_resource_types::rsrc_q_t rq;` in uvm_component::new's importer copies:
  golden an unsupported_typespec at 1694:3, ours the class_typespec rsrc_q_t.
  The F cells (a scoped typedef of a class specialization) do not reproduce
  it; they show the span residue L of pass 774 instead.
- D (the folded `[UVM_STREAMBITS-1:0]` in typedef argument copies): the D
  cells (a formal of a package typedef with a parameter range, out-of-body,
  in-body, package function) are equal on the base. Not reached by the rows'
  walk yet.

## Surelog bug met (elaborated view only)

`m_vis.exists(succ)` on a protected associative-array property, in an
out-of-body method (tools/probe A/a06), gives
`[ERR:UH0725] Unresolved hierarchical reference "m_vis.exists"` with
-elabuhdm. Built-in method of an associative array, LRM 7.9.3.
