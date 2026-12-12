// refs <file.uhdm> [kind]: every ref_typespec with its parent chain and the
// bound actual (id, kind, line, parent chain); every object of [kind] with id
// and parent chain.  Ids are UhdmId.  Chain: kind:line:col(name) up to 5 levels.
#include <uhdm/uhdm.h>
#include <uhdm/Serializer.h>
#include <uhdm/UhdmListener.h>
#include <uhdm/vpi_uhdm.h>
#include <iostream>
#include <map>
using namespace UHDM;
static std::string one(const any* o) {
  if (!o) return "-";
  std::string s = UhdmName(o->UhdmType()) + "#" + std::to_string(o->UhdmId()) + "@" +
                  std::to_string(o->VpiLineNo()) + ":" + std::to_string(o->VpiColumnNo());
  if (!o->VpiName().empty()) s += "(" + std::string(o->VpiName()) + ")";
  return s;
}
static std::string chain(const any* o, int n = 6) {
  std::string s;
  for (int i = 0; o && i < n; i++, o = o->VpiParent()) s += (i ? " < " : "") + one(o);
  return s;
}
int main(int argc, char** argv) {
  Serializer s;
  auto hs = s.Restore(std::string(argv[1]));
  std::string kind = argc > 2 ? argv[2] : "";
  UhdmListener l;
  for (auto h : hs) l.listenDesign((const design*)((const uhdm_handle*)h)->object);
  const auto& vis = l.getVisited();
  std::map<unsigned, const any*> byid;
  for (auto& kv : s.AllObjects()) { const any* o = (const any*)kv.first; byid[o->UhdmId()] = o; }
  for (auto& [id, o] : byid) {
    std::string r = vis.count(o) ? "R" : "U";
    if (o->UhdmType() == uhdmref_typespec) {
      auto* rt = (const ref_typespec*)o;
      std::cout << r << " REF " << rt->VpiFullName() << " | " << chain(o) << "\n      -> "
                << chain(rt->Actual_typespec(), 3) << "\n";
    } else if (!kind.empty() && UhdmName(o->UhdmType()) == kind) {
      std::cout << r << " OBJ " << chain(o) << "\n";
    }
  }
}
