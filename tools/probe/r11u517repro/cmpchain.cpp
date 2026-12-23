// cmpchain A B : uhdm-cmp's Compare, then the parent chain of both failing objects
#include <uhdm/uhdm.h>
#include <uhdm/vpi_visitor.h>
#include <iostream>
#include <memory>
using namespace UHDM;
static void chain(const char* tag, const any* o) {
  std::cout << tag << ":\n";
  int d = 0;
  for (; o && d < 40; o = o->VpiParent(), ++d)
    std::cout << "  " << UhdmName(o->UhdmType()) << " (" << o->VpiName() << ") line " << o->VpiLineNo() << ":" << o->VpiColumnNo() << " id " << o->UhdmId() << "\n";
}
int main(int argc, char** argv) {
  std::unique_ptr<Serializer> sa(new Serializer), sb(new Serializer);
  auto ha = sa->Restore(std::string(argv[1])); auto hb = sb->Restore(std::string(argv[2]));
  for (size_t i = 0; i < ha.size() && i < hb.size(); ++i) {
    const design* a = (const design*)((const uhdm_handle*)ha[i])->object;
    const design* b = (const design*)((const uhdm_handle*)hb[i])->object;
    CompareContext c;
    if (a->Compare(b, &c) != 0) { chain("LHS", c.m_failedLhs); chain("RHS", c.m_failedRhs); return 1; }
  }
  std::cout << "EQUAL\n"; return 0;
}
