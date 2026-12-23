// tsinst <file.uhdm> [name-regex]: every typespec object with a vpiInstance:
// kind, name, line, parent kind/name, and the instance as <pkg>#DEF / #TOP.
#include <uhdm/uhdm.h>
#include <uhdm/vpi_uhdm.h>

#include <filesystem>
#include <iostream>
#include <map>
#include <regex>
#include <string>
using namespace UHDM;

int main(int argc, char** argv) {
    Serializer s;
    auto h = s.Restore(std::filesystem::path(argv[1]));
    auto* d = (design*)((uhdm_handle*)h[0])->object;
    std::regex rx(argc > 2 ? argv[2] : ".*");
    std::map<const void*, std::string> tag;
    for (int t = 0; t < 2; t++) {
        auto* l = t ? d->TopPackages() : d->AllPackages();
        if (!l) continue;
        for (auto* p : *l)
            tag[(const void*)p] = std::string(p->VpiName()) + (t ? "#TOP" : "#DEF");
    }
    for (int t = 0; t < 2; t++) {
        auto* l = t ? (VectorOfmodule_inst*)d->TopModules() : d->AllModules();
        if (!l) continue;
        for (auto* p : *l)
            tag[(const void*)p] = std::string(p->VpiName()) + "/" + std::string(p->VpiDefName()) + (t ? "#TOPMOD" : "#DEFMOD");
    }
    auto nameOf = [&](const BaseClass* o) -> std::string {
        if (!o) return "<null>";
        auto it = tag.find((const void*)o);
        if (it != tag.end()) return it->second;
        return std::string(UhdmName(o->UhdmType())) + "(" + std::string(o->VpiName()) + ")";
    };
    for (auto& kv : s.AllObjects()) {
        auto* o = (const BaseClass*)kv.first;
        auto* ts = dynamic_cast<const typespec*>(o);
        if (!ts || o->UhdmType() == uhdmref_typespec) continue;
        std::string nm(ts->VpiName());
        if (!std::regex_search(nm, rx)) continue;
        const BaseClass* p = o->VpiParent();
        std::string pn = p ? (std::string(UhdmName(p->UhdmType())) + "(" + std::string(p->VpiName()) + ")") : "<null>";
        if (p && tag.count(p)) pn = tag[p];
        std::string alias;
        if (auto* al = ts->Typedef_alias()) alias = std::string(" alias=") + std::string(al->VpiFullName());
        std::cout << kv.second << " " << UhdmName(o->UhdmType()) << " '" << nm << "' L" << o->VpiLineNo()
                  << " ^" << pn << " inst=" << nameOf(ts->Instance()) << alias << "\n";
    }
}
