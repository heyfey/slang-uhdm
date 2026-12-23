// idlist <db>: every object in UhdmId order: id type name line:col parent-type parent-name
#include <uhdm/Serializer.h>
#include <uhdm/uhdm.h>
#include <algorithm>
#include <iostream>
#include <vector>
using namespace UHDM;
int main(int argc, char** argv) {
  Serializer s;
  s.Restore(std::string(argv[1]));
  std::vector<const BaseClass*> v;
  for (auto& kv : s.AllObjects()) if (kv.first) v.push_back(kv.first);
  std::sort(v.begin(), v.end(), [](auto* a, auto* b) { return a->UhdmId() < b->UhdmId(); });
  for (auto* o : v) {
    auto* p = o->VpiParent();
    std::cout << o->UhdmId() << " " << UhdmName(o->UhdmType()) << " '" << o->VpiName() << "' "
              << o->VpiLineNo() << ":" << o->VpiColumnNo() << " ^" << (p ? UhdmName(p->UhdmType()) : "-")
              << " '" << (p ? p->VpiName() : "") << "'\n";
  }
}
