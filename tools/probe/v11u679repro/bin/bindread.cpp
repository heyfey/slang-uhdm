// bindread <file.uhdm>: for every primitive (gate, switch_tran, udp) under an
// elaborated module_inst (the uhdmtopModules tree), every ref_obj inside its
// terminals: "<prim> <ref> <line>:<col> <tag>", tag I = the actual's parent is
// an elaborated module_inst (instance), D = a module_inst of uhdmallModules
// (definition), U = no actual, ? = other.
#include <uhdm/uhdm.h>
#include <uhdm/Serializer.h>
#include <uhdm/vpi_uhdm.h>
#include <iostream>
#include <set>
using namespace UHDM;
static std::set<const any*> defs;
static const char* tag(const any* a) {
  if (!a) return "U";
  const any* p = a->VpiParent();
  while (p && p->UhdmType() != uhdmmodule_inst) p = p->VpiParent();
  if (!p) return "?";
  return defs.count(p) ? "D" : "I";
}
static void walk(const std::string& prim, const any* n) {
  if (!n) return;
  switch (n->UhdmType()) {
    case uhdmref_obj: {
      auto r = (const ref_obj*)n;
      const any* a = r->Actual_group();
      std::cout << prim << " " << r->VpiName() << " " << r->VpiLineNo() << ":" << r->VpiColumnNo()
                << " " << tag(a) << (a ? std::string(" ") + UhdmName(a->UhdmType()) : "") << "\n";
      return;
    }
    case uhdmoperation:
      if (auto os = ((const operation*)n)->Operands()) for (auto o : *os) walk(prim, o);
      return;
    case uhdmbit_select:
      walk(prim, ((const bit_select*)n)->VpiIndex());
      std::cout << prim << " bitsel:" << n->VpiName() << " " << n->VpiLineNo() << ":" << n->VpiColumnNo()
                << " " << tag(((const bit_select*)n)->Actual_group()) << "\n";
      return;
    case uhdmpart_select:
      walk(prim, ((const part_select*)n)->Left_range());
      walk(prim, ((const part_select*)n)->Right_range());
      std::cout << prim << " partsel:" << n->VpiName() << " " << n->VpiLineNo() << ":" << n->VpiColumnNo()
                << " " << tag(((const part_select*)n)->Actual_group()) << "\n";
      return;
    case uhdmindexed_part_select:
      walk(prim, ((const indexed_part_select*)n)->Base_expr());
      walk(prim, ((const indexed_part_select*)n)->Width_expr());
      return;
    case uhdmvar_select:
      if (auto is = ((const var_select*)n)->Exprs()) for (auto o : *is) walk(prim, o);
      std::cout << prim << " varsel:" << n->VpiName() << " " << n->VpiLineNo() << ":" << n->VpiColumnNo()
                << " " << tag(((const var_select*)n)->Actual_group()) << "\n";
      return;
    case uhdmhier_path:
      if (auto is = ((const hier_path*)n)->Path_elems()) for (auto o : *is) walk(prim, o);
      return;
    case uhdmsys_func_call:
      if (auto as = ((const sys_func_call*)n)->Tf_call_args()) for (auto o : *as) walk(prim, o);
      return;
    default:
      std::cout << prim << " <" << UhdmName(n->UhdmType()) << "> " << n->VpiLineNo() << ":" << n->VpiColumnNo() << "\n";
      return;
  }
}
static void prim(const any* g) {
  std::string nm = std::string(UhdmName(g->UhdmType())) + ":" + std::string(g->VpiName());
  const VectorOfprim_term* ts = nullptr;
  if (g->UhdmType() == uhdmgate) ts = ((const gate*)g)->Prim_terms();
  else if (g->UhdmType() == uhdmswitch_tran) ts = ((const switch_tran*)g)->Prim_terms();
  else if (g->UhdmType() == uhdmudp) ts = ((const udp*)g)->Prim_terms();
  if (ts) for (auto t : *ts) walk(nm, t->Expr());
  if (g->UhdmType() == uhdmgate) walk(nm + "/delay", ((const gate*)g)->Delay());
}

static void prims(const VectorOfprimitive* ps) { if (ps) for (auto p : *ps) prim(p); }
static void walkScope(const any* s) {
  if (s->UhdmType() == uhdmmodule_inst) {
    auto m = (const module_inst*)s;
    prims(m->Primitives());
    if (auto pa = m->Primitive_arrays()) for (auto a : *pa) if (auto ps = a->Primitives()) for (auto p : *ps) prim(p);
    if (auto ms = m->Modules()) for (auto c : *ms) walkScope(c);
    if (auto gs = m->Gen_scope_arrays()) for (auto g : *gs) walkScope(g);
  } else if (s->UhdmType() == uhdmgen_scope_array) {
    if (auto gs = ((const gen_scope_array*)s)->Gen_scopes()) for (auto g : *gs) walkScope(g);
  } else if (s->UhdmType() == uhdmgen_scope) {
    auto g = (const gen_scope*)s;
    prims(g->Primitives());
    if (auto pa = g->Primitive_arrays()) for (auto a : *pa) if (auto ps = a->Primitives()) for (auto p : *ps) prim(p);
    if (auto ms = g->Modules()) for (auto c : *ms) walkScope(c);
    if (auto gs = g->Gen_scope_arrays()) for (auto c : *gs) walkScope(c);
  }
}
int main(int argc, char** argv) {
  Serializer s;
  auto hs = s.Restore(std::string(argv[1]));
  for (auto h : hs) {
    auto d = (const design*)((const uhdm_handle*)h)->object;
    if (auto am = d->AllModules()) for (auto m : *am) defs.insert(m);
  }
  for (auto h : hs) {
    auto d = (const design*)((const uhdm_handle*)h)->object;
    if (auto tm = d->TopModules()) for (auto m : *tm) walkScope(m);
  }
}
