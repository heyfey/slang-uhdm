// cmpwhy <golden.uhdm> <ours.uhdm>: run UHDM's Compare (as uhdm-cmp does) and, on failure, list
// every VISITED golden object whose vpiInstance is the failed lhs object (the failing typespec and
// the DFS ancestors that had not yet reached their Instance field), with its parent chain.
#include <uhdm/uhdm.h>
#include <uhdm/vpi_uhdm.h>

#include <filesystem>
#include <iostream>
#include <string>
using namespace UHDM;

static std::string desc(const BaseClass* o) {
    if (!o) return "<null>";
    std::string s = std::string(UhdmName(o->UhdmType())) + "('" + std::string(o->VpiName()) + "' L" +
                    std::to_string(o->VpiLineNo()) + " id" + std::to_string(o->UhdmId()) + ")";
    if (auto* p = dynamic_cast<const package*>(o)) s += p->VpiTop() ? "#TOP" : "#DEF";
    return s;
}
static std::string chain(const BaseClass* o) {
    std::string s;
    for (int i = 0; o && i < 8; i++, o = o->VpiParent()) s += (i ? " < " : "") + desc(o);
    return s;
}
int main(int argc, char** argv) {
    Serializer s1, s2;
    auto h1 = s1.Restore(std::filesystem::path(argv[1]));
    auto h2 = s2.Restore(std::filesystem::path(argv[2]));
    auto* d1 = (design*)((uhdm_handle*)h1[0])->object;
    auto* d2 = (design*)((uhdm_handle*)h2[0])->object;
    if (argc > 3 && std::string(argv[3]) == "--pairs") {
        // every OWN alias chain link: typespec T whose Typedef_alias reference is parented at T and
        // whose target A is parented at that reference; same/differ instance, by T's holder kind
        for (int k = 0; k < 2; k++) {
            Serializer& s = k ? s2 : s1;
            std::map<std::string, std::pair<int, int>> tally;
            for (auto& kv : s.AllObjects()) {
                auto* o = (const BaseClass*)kv.first;
                auto* t = dynamic_cast<const typespec*>(o);
                if (!t || o->UhdmType() == uhdmref_typespec || !t->Typedef_alias()) continue;
                auto* al = t->Typedef_alias();
                auto* a = al->Actual_typespec();
                if (al->VpiParent() != t || !a || a->VpiParent() != al) continue;
                const BaseClass* h = t->VpiParent();
                if (h && h->UhdmType() == uhdmref_typespec) h = h->VpiParent();
                std::string key = std::string(UhdmName(a->UhdmType())) + " under " +
                                  (h ? std::string(UhdmName(h->UhdmType())) : "<null>") +
                                  (h && h->VpiParent() ? std::string("<") + UhdmName(h->VpiParent()->UhdmType()) : "");
                auto& c = tally[key];
                if (t->Instance() == a->Instance()) c.first++; else c.second++;
                if (argc > 4 && t->Instance() != a->Instance())  // --pairs -v: each differing link
                    std::cout << (k ? "O " : "G ") << "  " << chain(t) << " inst=" << desc(t->Instance())
                              << " target " << desc(a) << " inst=" << desc(a->Instance()) << "\n";
            }
            for (auto& [kk, c] : tally)
                std::cout << (k ? "O " : "G ") << kk << " same=" << c.first << " differ=" << c.second << "\n";
        }
        return 0;
    }
    if (argc > 4 && std::string(argv[3]) == "--pa") {  // param_assigns of class_typespecs named argv[4]
        for (int k = 0; k < 2; k++) {
            Serializer& s = k ? s2 : s1;
            int n = 0;
            for (auto& kv : s.AllObjects()) {
                auto* o = (const BaseClass*)kv.first;
                if (o->UhdmType() != uhdmclass_typespec || std::string(o->VpiName()) != argv[4]) continue;
                auto* ct = (const class_typespec*)o;
                if (n++ > 2) break;
                std::cout << (k ? "O " : "G ") << chain(o) << "\n";
                if (ct->Param_assigns())
                    for (auto* pa : *ct->Param_assigns())
                        std::cout << "    pa " << desc(pa->Lhs()) << " = " << desc(pa->Rhs()) << "\n";
                if (ct->Parameters())
                    for (auto* p : *ct->Parameters()) std::cout << "    par " << desc(p) << "\n";
            }
        }
        return 0;
    }
    if (argc > 3) {  // list mode: every typespec named argv[3] whose chain holds argv[4], both files
        std::string nm = argv[3], sub = argc > 4 ? argv[4] : "";
        for (int k = 0; k < 2; k++) {
            Serializer& s = k ? s2 : s1;
            for (auto& kv : s.AllObjects()) {
                auto* o = (const BaseClass*)kv.first;
                auto* ts = dynamic_cast<const typespec*>(o);
                if (!ts || std::string(ts->VpiName()) != nm) continue;
                std::string c = chain(o);
                if (!sub.empty() && c.find(sub) == std::string::npos) continue;
                std::cout << (k ? "O " : "G ") << c << " inst=" << desc(ts->Instance())
                          << " alias->" << (ts->Typedef_alias() ? desc(ts->Typedef_alias()->Actual_typespec()) : "-") << "\n";
            }
        }
        return 0;
    }
    CompareContext ctx;
    int r = d1->Compare(d2, &ctx);
    std::cout << "r=" << r << " visited=" << ctx.m_visited.size() << "\n";
    std::cout << "failedLhs " << chain(ctx.m_failedLhs) << "\nfailedRhs " << chain(ctx.m_failedRhs) << "\n";
    if (!ctx.m_failedLhs) return 0;
    for (auto* v : ctx.m_visited) {
        auto* o = (const BaseClass*)v;
        if (auto* ts = dynamic_cast<const typespec*>(o)) {
            if (ts->Instance() == ctx.m_failedLhs)
                std::cout << "  TS " << chain(o) << "\n";
        }
        if (auto* sc = dynamic_cast<const task_func*>(o)) {
            if (sc->Instance() == ctx.m_failedLhs) std::cout << "  TF " << chain(o) << "\n";
        }
        if (auto* sc = dynamic_cast<const variables*>(o)) {
            if (sc->Instance() == ctx.m_failedLhs) std::cout << "  VAR " << chain(o) << "\n";
        }
    }
}
