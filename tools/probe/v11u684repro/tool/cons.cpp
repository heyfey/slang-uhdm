// cons <file.uhdm> <line> <col>: every constant at line:col with its parent chain,
// value, and typespec ref (name -> actual chain).
#include <uhdm/uhdm.h>
#include <uhdm/Serializer.h>
#include <uhdm/vpi_uhdm.h>
#include <iostream>
#include <map>
using namespace UHDM;
static std::string one(const any* o) {
  if (!o) return "-";
  std::string s = UhdmName(o->UhdmType()) + "@" +
                  std::to_string(o->VpiLineNo()) + ":" + std::to_string(o->VpiColumnNo());
  if (!o->VpiName().empty()) s += "(" + std::string(o->VpiName()) + ")";
  return s;
}
static std::string chain(const any* o, int n = 7) {
  std::string s;
  for (int i = 0; o && i < n; i++, o = o->VpiParent()) s += (i ? " < " : "") + one(o);
  return s;
}
int main(int argc, char** argv) {
  Serializer s;
  auto hs = s.Restore(std::string(argv[1]));
  int L = atoi(argv[2]), C = atoi(argv[3]);
  std::map<unsigned, const any*> byid;
  for (auto& kv : s.AllObjects()) { const any* o = (const any*)kv.first; byid[o->UhdmId()] = o; }
  for (auto& [id, o] : byid) {
    if (o->UhdmType() != uhdmconstant) continue; if (L && ((int)o->VpiLineNo() != L || (int)o->VpiColumnNo() != C)) continue;
    auto* c = (const constant*)o;
    std::cout << c->VpiValue() << " sz" << c->VpiSize() << " | " << chain(o);
    if (auto* rt = c->Typespec()) std::cout << " | ref[" << rt->VpiFullName() << "]->" << chain(rt->Actual_typespec(), 1);
    std::cout << "\n";
  }
}
