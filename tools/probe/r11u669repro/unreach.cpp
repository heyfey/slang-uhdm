// unreach <file.uhdm>: every object the UhdmListener walk from the designs does
// not reach, as "kind 'name' line:col ^parentkind 'parentname'" (the idlist key).
#include <uhdm/uhdm.h>
#include <uhdm/Serializer.h>
#include <uhdm/UhdmListener.h>
#include <uhdm/vpi_uhdm.h>
#include <iostream>
using namespace UHDM;
int main(int argc, char** argv) {
  Serializer s;
  auto hs = s.Restore(std::string(argv[1]));
  UhdmListener l;
  for (auto h : hs) l.listenDesign((const design*)((const uhdm_handle*)h)->object);
  const auto& vis = l.getVisited();
  for (auto& kv : s.AllObjects()) {
    const any* o = (const any*)kv.first;
    if (vis.count(o)) continue;
    const any* p = o->VpiParent();
    std::string k = UhdmName(o->UhdmType());
    std::string pk = p ? UhdmName(p->UhdmType()) : "-";
    std::cout << k << " '" << o->VpiName() << "' " << o->VpiLineNo() << ":" << o->VpiColumnNo()
              << " ^" << pk << " '" << (p ? std::string(p->VpiName()) : "") << "'\n";
  }
}
