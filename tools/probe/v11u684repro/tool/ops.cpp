// ops <file.uhdm> <line> <col>: every operation at line:col with its operands
// (id, kind, loc, parent id), and every operand's typespec ref (name, actual).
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
  int L = atoi(argv[2]), C = atoi(argv[3]);
  std::map<unsigned, const any*> byid;
  for (auto& kv : s.AllObjects()) { const any* o = (const any*)kv.first; byid[o->UhdmId()] = o; }
  for (auto& [id, o] : byid) {
    if (o->UhdmType() != uhdmoperation || (int)o->VpiLineNo() != L || (int)o->VpiColumnNo() != C) continue;
    auto* op = (const operation*)o;
    std::cout << "OP " << chain(o) << " type=" << op->VpiOpType() << "\n";
    if (op->Operands()) for (auto* x : *op->Operands()) {
      std::cout << "   opnd " << one(x) << " parent=" << one(x->VpiParent());
      if (x->UhdmType() == uhdmconstant) {
        auto* c = (const constant*)x;
        std::cout << " val=" << c->VpiValue();
        if (auto* rt = c->Typespec()) std::cout << " ref[" << rt->VpiFullName() << "]#" << rt->UhdmId() << "->" << one(rt->Actual_typespec());
        else std::cout << " noref";
      }
      std::cout << "\n";
    }
  }
}
