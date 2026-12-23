// objwalk <db>: every object: R|U (reached by UhdmListener from the designs), id, kind, name, line:col, parent id/kind/name
// Build against the Surelog build tree of the checkout (g++ -std=c++17 with
// -I<UHDM build>/generated -I<UHDM build>/generated/uhdm and the capnproto
// source include, linked with libuhdm.a libcapnp.a libkj.a -lpthread).
// "R" = reached by UhdmListener from the designs: the walk Surelog's
// Serializer::GarbageCollect keeps, so golden's file holds no "U" object.
#include <uhdm/uhdm.h>
#include <uhdm/vpi_uhdm.h>
#include <uhdm/UhdmListener.h>
#include <uhdm/Serializer.h>
#include <iostream>
using namespace UHDM;
struct L : UhdmListener {};
int main(int argc, char** argv) {
  Serializer s;
  auto ds = s.Restore(std::string(argv[1]));
  L l;
  for (auto h : ds) { const design* d = (const design*)((const uhdm_handle*)h)->object; l.listenDesign(d); }
  auto& vis = l.getVisited();
  auto all = s.AllObjects(); all.sort();
  for (auto& [o, id] : all) {
    const any* a = (const any*)o;
    const any* p = a->VpiParent();
    std::cout << (vis.count(a) ? "R " : "U ") << id << " " << UhdmName(a->UhdmType()) << " '" << a->VpiName() << "' "
              << a->VpiLineNo() << ":" << a->VpiColumnNo() << " ^";
    if (p) { auto it = all.find(p); std::cout << (it==all.end()?0u:it->second) << " " << UhdmName(p->UhdmType()) << " '" << p->VpiName() << "'"; }
    else std::cout << "- -";
    std::cout << "\n";
  }
}
