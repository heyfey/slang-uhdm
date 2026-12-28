// tsref <file.uhdm>: every ref_typespec: "<ref id> ^<parent kind> <parent name> ^^<grandparent kind> -> <actual id> <actual kind> <actual name> ^<actual parent kind> <actual parent id>"
#include <uhdm/uhdm.h>
#include <uhdm/Serializer.h>
#include <uhdm/vpi_uhdm.h>
#include <iostream>
using namespace UHDM;
static std::string k(const any* a) { return a ? std::string(UhdmName(a->UhdmType())) : "-"; }
int main(int argc, char** argv) {
  Serializer s;
  s.Restore(std::string(argv[1]));
  s.ForEachObject(uhdmref_typespec, [](BaseClass* b) {
    auto r = (const ref_typespec*)b;
    const any* p = r->VpiParent();
    const any* pp = p ? p->VpiParent() : nullptr;
    const any* a = r->Actual_typespec();
    const any* ap = a ? a->VpiParent() : nullptr;
    std::cout << r->UhdmId() << " ^" << k(p) << " " << (p ? std::string(p->VpiName()) : "") << " ^^" << k(pp)
              << " -> " << (a ? a->UhdmId() : 0) << " " << k(a) << " " << (a ? std::string(a->VpiName()) : "")
              << " ^" << k(ap) << " " << (ap ? ap->UhdmId() : 0) << "\n";
  });
}
