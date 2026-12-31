//------------------------------------------------------------------------------
//! @file uhdm_main.cpp
//! @brief slang-uhdm: export a SystemVerilog design as a UHDM database
//
// SPDX-License-Identifier: MIT
//------------------------------------------------------------------------------
#include "BuiltinSv.h"
#include "UhdmExporter.h"
#include "src/law/LawSwitch.h"
#include "src/law/LawState.h"

#include <cstdio>
#include <filesystem>
#include <functional>
#include <map>
#include <regex>
#include <set>
#include <string>
#include <tuple>
#include <vector>
#include <uhdm/ElaboratorListener.h>
#include <uhdm/SynthSubset.h>
#include <uhdm/chandle_var.h>
#include <uhdm/ExprEval.h>
#include <algorithm>
#include <uhdm/UhdmAdjuster.h>
#include <uhdm/UhdmLint.h>
#include <uhdm/UhdmListener.h>
#include <unordered_map>
#include <unordered_set>
#include <uhdm/uhdm.h>

#include "slang/ast/Compilation.h"
#include "slang/ast/symbols/CompilationUnitSymbols.h"
#include "slang/ast/symbols/InstanceSymbols.h"
#include "slang/diagnostics/DiagnosticEngine.h"
#include "slang/diagnostics/GeneralDiags.h"
#include "slang/diagnostics/LookupDiags.h"
#include "slang/driver/Driver.h"
#include "slang/parsing/LexerFacts.h"
#include "slang/syntax/AllSyntax.h"
#include "slang/syntax/SyntaxTree.h"
#include "slang/util/VersionInfo.h"
#include "uhdm/uhdm-version.h"

namespace slang_uhdm {
extern bool g_svAllFiles188;  // § svModeAllFiles188 (UhdmExporter.cpp)
void defNetTpPatKeepActual275v();  // § defNetTpPatKeepsActual275v (UhdmExporter.cpp, v11u275)
void connIpsReplacedSweep622(UHDM::Serializer&, UHDM::design*);  // § connIpsBoundParamValue622 (ExprEmit.cpp, r11u622)
void genPselKeptSweep632v(UHDM::Serializer&, UHDM::design*);  // § genPselUnreachedCopyDrop632v (ModuleEmit.cpp, v11u632)
void modTdSubstOrphans619v(UHDM::Serializer&, UHDM::design*);  // § modTdSubstOrphanErased619v (TypeEmit.cpp, v11u619)
void dimFoldLeftovers650v(UHDM::Serializer&, UHDM::design*);  // § dimFoldAdjusterLeftoverErased650v (TypeEmit.cpp, v11u650)
void anonEnumLeftovers661v(UHDM::Serializer&, UHDM::design*);  // § genScopeAnonEnumLeftoverErased661v (ModuleEmit.cpp, v11u661)
void aggCopyOrphans637(UHDM::Serializer&, UHDM::design*);  // § tpAggCloneDeepCopy637 (ParamEmit.cpp, r11u637)
void relayCopyParent691();  // § tpRelayDefaultCopyPerInst691 (ParamEmit.cpp, r11u691)
void stampFollow691();  // § evalStampFollowsLocalTs691 (TaskFuncEmit.cpp, r11u691)
void foldLocalTdClone718(UHDM::Serializer&);  // § foldBindsLocalTdClone718 (TaskFuncEmit.cpp, r11u718)
void hpOpIdxOrphans647(UHDM::Serializer&, UHDM::design*);  // § elabHpMidOpIdxSel647 (ParamEmit.cpp, r11u647)
void impLeftoverGc649v(UHDM::Serializer&, UHDM::design*);  // § impLeftoverGc649v (ParamEmit.cpp, v11u649)
void aliasBitsLeftoverGc657v(UHDM::Serializer&, UHDM::design*);  // § pkgAliasBitsAdjLeftoverGc657v (TypeEmit.cpp, v11u657)
void lawLeftoverSweep648v(UHDM::Serializer&, UHDM::design*);  // § lawLeftoverDrop648v (ModuleEmit.cpp, v11u648)
void arrConnWholeSweep662(UHDM::Serializer&, UHDM::design*);  // § arrayElemWrittenConnWhole662 (ModuleEmit.cpp, r11u662)
void tfSigningLeftoverSweep664v(UHDM::Serializer&, UHDM::design*);  // § tfSigningUnreachedCopyRefErased664v (TaskFuncEmit.cpp, v11u664)
void paramTsStretchDrain650(UHDM::Serializer&);  // § paramTsCloneTakesStretchedEnd650 (UhdmExporter.cpp, r11u650)
void unsizedRefUnbind722();  // § genCaUnsizedCloneOwnRefsUnbound722 (ModuleEmit.cpp, r11u722)
void genPatCastUnparent727v(UHDM::design*);  // § genPatCastNoParent727v (ExprEmit.cpp, v11u727)
void moduleCopyArmSpan743(UHDM::Serializer&, UHDM::design*);  // § moduleCopyKeepsArmSpan743 (ParamEmit.cpp, r11u743)
void phantomFoldTs750v();  // § phantomFoldReadTs750v (ParamEmit.cpp, v11u750)
void oobPropLoopVarBind753(UHDM::Serializer&);  // § oobClsTdArrPropLoopVarShares753 (UhdmExporter.cpp, r11u753)
void phantomHdrTs782();  // § phantomHdrListImportTs782 (ParamEmit.cpp, r11u782)
}

using namespace slang;
using namespace slang::driver;

namespace slang_uhdm {
}

// § elabCloneFullNameUnstored137 (r11u137) — THE --elabuhdm CLONES READ THE
// INSTANCE PATH.  UHDM::ElaboratorListener::elabModule_inst DeepClones the
// definition's processes (defMod->Process()), the instance's task/function
// list (our instance lists share the definition's objects) and the other
// definition lists into every elaborated instance; each generated DeepClone
// starts with `*clone = *this`, so a full name STORED on the definition
// object is copied verbatim, while an unstored one is recomputed from the
// clone's own parent chain (BaseClass::ComputeFullName, the generated getter
// computes when nothing is stored).  Surelog leaves those names unstored, so
// golden's clones read the instance path (`work@top.u_dut.a`, `work@top.dut`,
// `work@top.get_a1`) where ours copied the definition's (`work@dut.a`,
// `work@dut`, `work@top.get_a1.a`): InterfInst, NoParamSubs, EmptyAssign,
// PortByName, ArrayVarName ... (the testflags-only fullname rows; map
// clusters N0124 N0280 N0282 N0652 N0695 N1124 N1286 N1837 N1849).  The law
// runs only when the listener runs, before listenDesigns: every object of a
// DEFINITION module/interface/program subtree whose stored full name EQUALS
// the name its own chain computes is left unstored (the definition view reads
// the same name either way; the clone now computes its own).  A name that
// differs from its chain is a modelled deviation and stays.  Grid
// tools/probe/r11u137repro/grid/eb.  Switch: R11U137_ELABCLONE_OFF.
namespace {
struct FullNameAcc137 {
    std::string_view (*get)(UHDM::BaseClass*);
    void (*set)(UHDM::BaseClass*, std::string_view);
};
template <class T>
FullNameAcc137 fnAcc137() {
    return {[](UHDM::BaseClass* o) { return ((T*)o)->VpiFullName(); },
            [](UHDM::BaseClass* o, std::string_view v) { ((T*)o)->VpiFullName(v); }};
}
bool fullNameAccess137(UHDM::BaseClass* o, FullNameAcc137& acc) {
#define ACC137(T)                                  \
    if (dynamic_cast<UHDM::T*>(o)) {               \
        acc = fnAcc137<UHDM::T>();                 \
        return true;                               \
    }
    ACC137(ref_obj)
    ACC137(ref_typespec)
    ACC137(scope)
    ACC137(nets)
    ACC137(variables)
    ACC137(hier_path)
    ACC137(parameter)
    ACC137(type_parameter)
    ACC137(concurrent_assertions)
    ACC137(property_decl)
    ACC137(sequence_decl)
    ACC137(named_event)
    ACC137(primitive)
    ACC137(instance_array)
    ACC137(gen_scope_array)
    ACC137(gen_var)
    ACC137(constraint)
#undef ACC137
    return false;
}
// BaseClass::ComputeFullName, reimplemented (it is protected).
std::string chainFullName137(const UHDM::BaseClass* self) {
    if (self->UhdmType() == UHDM::uhdmmodule_inst && self->VpiParent() &&
        self->VpiParent()->UhdmType() == UHDM::uhdmmodule_inst)
        return std::string(self->VpiDefName());
    std::vector<std::string_view> names;
    const UHDM::BaseClass* parent = self;
    const UHDM::BaseClass* child = nullptr;
    bool column = false;
    while (parent) {
        const UHDM::BaseClass* ap = parent->VpiParent();
        auto pt = parent->UhdmType();
        if (pt == UHDM::uhdmdesign)
            break;
        if (pt == UHDM::uhdmpackage || pt == UHDM::uhdmclass_defn)
            column = true;
        std::string_view name =
            parent->VpiName().empty() ? parent->VpiDefName() : parent->VpiName();
        bool skip = (ap && ap->UhdmType() == UHDM::uhdmref_obj) ||
                    pt == UHDM::uhdmmethod_func_call || pt == UHDM::uhdmmethod_task_call ||
                    pt == UHDM::uhdmfunc_call || pt == UHDM::uhdmtask_call ||
                    pt == UHDM::uhdmsys_func_call || pt == UHDM::uhdmsys_task_call;
        if (child) {
            auto ct = child->UhdmType();
            if (ct == UHDM::uhdmbit_select && pt == UHDM::uhdmport)
                skip = true;
            if (ct == UHDM::uhdmref_obj &&
                (pt == UHDM::uhdmbit_select || pt == UHDM::uhdmindexed_part_select ||
                 pt == UHDM::uhdmhier_path))
                skip = true;
        }
        if (!name.empty() && !skip)
            names.push_back(name);
        child = parent;
        parent = parent->VpiParent();
    }
    std::string out;
    for (auto it = names.rbegin(); it != names.rend(); ++it) {
        if (!out.empty())
            out += column ? "::" : ".";
        out += *it;
    }
    return out;
}
void elabCloneFullNameUnstored137(UHDM::design* d, UHDM::Serializer& s) {
    if (!d || !slang_uhdm::lawOn(137, "R11U137_ELABCLONE_OFF"))
        return;
    std::set<const UHDM::BaseClass*> defs;
    if (auto* v = d->AllModules())
        for (auto* m : *v)
            defs.insert(m);
    if (auto* v = d->AllInterfaces())
        for (auto* m : *v)
            defs.insert(m);
    if (auto* v = d->AllPrograms())
        for (auto* m : *v)
            defs.insert(m);
    // A package's subroutines are cloned into the calling instance by the
    // listener's scheduled task-function binding (golden
    // `work@t.simple_minus.value1` where ours kept the package's
    // `my_module_types::simple_minus::value1`: EvalFuncNamed, FileList,
    // FuncStruct).
    if (!slang_uhdm::envSet("R11U137_ELABCLONE_PKG_OFF")) {  // sub-switch of the law
        if (auto* v = d->AllPackages())
            for (auto* m : *v)
                defs.insert(m);
        if (auto* v = d->TopPackages())
            for (auto* m : *v)
                defs.insert(m);
    }
    // § elabCloneInstTreeUnstored144 (r11u144) — the listener clones out of
    // the ELABORATED instance trees too: it re-elaborates every generate
    // scope's contents (a hier_path over a generate array gets its fresh
    // `bit_select` element, and the index references beneath it read the
    // new chain: golden `…STAGE[i - 1].C.STAGE.i` where ours copied the
    // stored `…C.i`, CarryAdd; `…temp.inner.CHUNK`, GenScopeHierPath3), and it
    // clones an assertion's property/sequence instance, whose definition-view
    // copy is UNPARENTED (its chain ends at the instance: `p_triggers.a`),
    // into a parented clone (golden `work@m.a1.p_triggers.a`, SequenceInst).
    // The same equality test applies: a stored name equal to the object's own
    // chain is left unstored, which no un-cloned view can observe.  Switches:
    // R11U144_ELABINST_OFF (the instance trees), R11U144_ELABPROP_OFF (the
    // unparented property/sequence instance chains).
    const bool inst144 = slang_uhdm::lawOn(144, "R11U144_ELABINST_OFF");
    const bool prop144 = slang_uhdm::lawOn(144, "R11U144_ELABPROP_OFF");
    if (inst144)
        if (auto* v = d->TopModules())
            for (auto* m : *v)
                defs.insert(m);
    if (defs.empty())
        return;
    std::vector<UHDM::BaseClass*> all;
    for (auto& kv : s.AllObjects())
        all.push_back((UHDM::BaseClass*)kv.first);
    std::sort(all.begin(), all.end(),
              [](const UHDM::BaseClass* a, const UHDM::BaseClass* b) {
                  return a->UhdmId() < b->UhdmId();
              });
    std::vector<std::pair<UHDM::BaseClass*, FullNameAcc137>> clear;
    for (auto* o : all) {
        if (defs.count(o))
            continue;
        bool inDef = false;
        const UHDM::BaseClass* root144 = o;
        for (auto* a = o->VpiParent(); a; a = a->VpiParent()) {
            root144 = a;
            if (defs.count(a)) {
                inDef = true;
                break;
            }
            if (a->UhdmType() == UHDM::uhdmdesign)
                break;
        }
        if (!inDef && prop144 && root144 != o && !root144->VpiParent() &&
            (root144->UhdmType() == UHDM::uhdmproperty_inst ||
             root144->UhdmType() == UHDM::uhdmsequence_inst))
            inDef = true;
        if (!inDef)
            continue;
        // A PACKAGE subroutine keeps its stored `pkg::f` name in the clone
        // (golden `my_module_types::simple_minus` under work@t, EvalFuncNamed);
        // only its contents read the calling instance's path.
        if ((o->UhdmType() == UHDM::uhdmfunction || o->UhdmType() == UHDM::uhdmtask) &&
            o->VpiParent() && o->VpiParent()->UhdmType() == UHDM::uhdmpackage)
            continue;
        // § elabClassMethodKeepsName231 (r11u231) — a CLASS method of a
        // package is kept the same way: an importing module lists the class's
        // out-of-body method definitions (§ materializedPkgTfGroup, the
        // class_defn-parented objects), and golden's elaborated clone under
        // the instance keeps the stored `p::seqb::set_arbitration` where the
        // unstored name read the instance path `work@top.set_arbitration`
        // (grid tests/probe/r11u231repro/cases AL a02/a05/a07/a08, AO o05,
        // the -elabuhdm view).  Only a class a PACKAGE declares: a class
        // declared in a module is cloned with its instance and golden reads
        // the instance path there (`work@top::u::C::f`, grids r11u181repro
        // rt/g17, v11u223repro A/a30).  Switch R11U231_ELABCLSMETHOD_OFF.
        const bool clsMethod231 =
            (o->UhdmType() == UHDM::uhdmfunction || o->UhdmType() == UHDM::uhdmtask) &&
            o->VpiParent() && o->VpiParent()->UhdmType() == UHDM::uhdmclass_defn &&
            o->VpiParent()->VpiParent() &&
            o->VpiParent()->VpiParent()->UhdmType() == UHDM::uhdmpackage &&
            slang_uhdm::lawOn(231, "R11U231_ELABCLSMETHOD_OFF");
        FullNameAcc137 acc;
        if (!fullNameAccess137(o, acc))
            continue;
        std::string cur(acc.get(o));
        if (cur.empty() || cur != chainFullName137(o))
            continue;
        if (clsMethod231) {
            slang_uhdm::lawTrace(231, "elabClassMethodKeepsName231", cur);
            continue;
        }
        clear.push_back({o, acc});
    }
    for (auto& [o, acc] : clear)
        acc.set(o, std::string_view());
}

// § escapedPathNames848 (r11u848, R11U848_ESCPATHNAME_OFF) — golden names a
// hierarchical path and each of its elements by the VALUE text of an escaped
// identifier: Surelog's preprocessor writes `\abc ` as `#~@abc#~@`
// (SV3_1aPpTreeShapeListener::enterEscaped_identifier) and every name read
// from the parse tree has the sequence removed (SV3_1aTreeShapeListener,
// `regex_replace(ident, EscapeSequence, "")`), so `\$I178 .a.rcv` is the path
// `$I178.a.rcv` of the elements `$I178`, `a`, `rcv`, `u.\9num ` is `u.9num`
// with the element `9num` (full name `work@top.9num`), whatever the escaped
// text holds (a leading digit, `$`, an operator, a backtick, a keyword, a name
// a simple identifier could spell).  Every builder of a hier_path names it and
// its elements from the SOURCE text of the path (rawText and the element
// split), where an escaped identifier keeps its backslash and the white space
// that ends it; the names of every other object come from slang's symbols,
// whose names are value texts already.  So the rule stands here, once, for
// every hier_path the export wrote, before the elaborator clones and binds
// them (golden binds `9num` of `\9num .w` to the generate scope `9num`):
// in the name and full name of the path and of each element, an escaped
// identifier (a `\` at the start of the name or after a `.`, up to white
// space or the end) is written as its text without the backslash, and the
// white space after it is dropped.  Abstains (the path keeps the base's
// names): a path in which an escaped identifier holds `.`, `[`, `]` or `:`
// (`\a.b .w`, `\a[0] .w`, `\a::b .w`): the builders cut the source text
// there, so the elements are not golden's (`a.b` is one element in golden);
// and a path with a `\` anywhere else (an escaped name as a select's index,
// `u.mem[\abc ]`, whose builder drops the white space that ends it, so the
// text no longer says where it ends; golden `u.mem[abc]`).
// Grid tools/probe/r11u848repro/cases/A (genblk, hier), B and C.
std::string escValueText848(std::string_view t, bool& cut) {
    std::string out;
    out.reserve(t.size());
    for (size_t i = 0; i < t.size();) {
        if (t[i] != '\\') {
            out += t[i++];
            continue;
        }
        if (i != 0 && t[i - 1] != '.') {
            cut = true;  // inside a select (`u.mem[\abc]`), after `::` or `@`
            out += t[i++];
            continue;
        }
        size_t e = i + 1;
        while (e < t.size() && !std::isspace((unsigned char)t[e]))
            e++;
        auto v = t.substr(i + 1, e - i - 1);
        if (v.find_first_of(".[]:") != std::string_view::npos)
            cut = true;
        out.append(v);
        while (e < t.size() && std::isspace((unsigned char)t[e]))
            e++;
        i = e;
    }
    return out;
}
// § pathSourceForm848v (v11u848, R11V848_PATHSRC_OFF): not every hier_path
// builder names the path from its source text.  A path through struct members
// is joined from the members' names, which are value texts already: the member
// `\\x ` (value `\x`) gives the path `v.\x`, which reads like the source form of
// the escaped identifier `\x `, and the rewrite above made it `v.` with an
// element named `` where golden writes `v.\x` and the element `\x` (and the
// base wrote golden's names: cases tools/probe/v11u848repro/cases/Q q_mem,
// q_memmid; the same text in a path through an instance, a generate block or
// an interface port is source text, q_hier, q_gen, q_ifc).  The text alone
// cannot tell the two apart, the source can: the rewrite takes a path only when
// its name stands as a whole token in the source text of the path's own lines
// (the file the path or its nearest parent names; cell
// tools/probe/v11u848repro/cases/Y/y02, a path after four escaped identifiers
// on its line, shows the columns are not the source's there); else the path
// keeps the base's names.
bool pathSourceForm848v(const UHDM::hier_path* hp, std::string_view name,
                        std::map<std::string, std::vector<std::string>>& files) {
    std::string_view file;
    const UHDM::BaseClass* o = hp;
    for (int g = 0; o && g < 256; g++, o = o->VpiParent())
        if (!o->VpiFile().empty()) {
            file = o->VpiFile();
            break;
        }
    if (file.empty())
        return false;
    auto it = files.find(std::string(file));
    if (it == files.end()) {
        std::vector<std::string> lines;
        if (FILE* fp = fopen(std::string(file).c_str(), "rb")) {
            std::string cur;
            int ch;
            while ((ch = fgetc(fp)) != EOF) {
                if (ch == '\n') {
                    lines.push_back(cur);
                    cur.clear();
                }
                else
                    cur += (char)ch;
            }
            lines.push_back(cur);
            fclose(fp);
        }
        it = files.emplace(std::string(file), std::move(lines)).first;
    }
    const auto& lines = it->second;
    const int l = hp->VpiLineNo();
    const int el = std::max(l, (int)hp->VpiEndLineNo());
    if (l < 1 || (size_t)l > lines.size() || name.empty())
        return false;
    auto lastDot = name.rfind('.');
    const bool escLast = name.substr(lastDot == std::string_view::npos ? 0 : lastDot + 1).starts_with("\\");
    auto identCh = [](unsigned char ch) {
        return std::isalnum(ch) || ch == '_' || ch == '$' || ch == '\\';
    };
    // The columns are not the source's on a line that holds an escaped
    // identifier (the exporter writes Surelog's preprocessed columns there),
    // so the name is looked for on the path's lines, as a whole token: it
    // starts after a character no identifier holds and ends where the source's
    // name ends (an escaped last segment at white space: `v.\` of `v.\\ ` is
    // no source form; a simple one at a character no identifier holds).
    for (int k = l; k <= el && (size_t)k <= lines.size(); k++) {
        const std::string& ln = lines[k - 1];
        for (size_t p = ln.find(name); p != std::string::npos; p = ln.find(name, p + 1)) {
            if (p > 0 && identCh((unsigned char)ln[p - 1]))
                continue;
            const size_t e = p + name.size();
            if (e >= ln.size())
                return true;
            const unsigned char nx = (unsigned char)ln[e];
            if (escLast ? std::isspace(nx) != 0 : !identCh(nx))
                return true;
        }
    }
    return false;
}
void escPathNames848(UHDM::Serializer& s) {
    if (!slang_uhdm::lawOn(848, "R11U848_ESCPATHNAME_OFF"))
        return;
    const bool srcForm = slang_uhdm::fixOn(848, "R11V848_PATHSRC_OFF");
    std::map<std::string, std::vector<std::string>> files;
    auto isRef = [](const UHDM::BaseClass* o) {
        switch (o->UhdmType()) {
        case UHDM::uhdmref_obj:
        case UHDM::uhdmbit_select:
        case UHDM::uhdmpart_select:
        case UHDM::uhdmindexed_part_select:
        case UHDM::uhdmvar_select:
            return true;
        default:
            return false;
        }
    };
    std::vector<UHDM::hier_path*> paths;
    for (auto& kv : s.AllObjects())
        if (kv.first && kv.first->UhdmType() == UHDM::uhdmhier_path &&
            kv.first->VpiName().find('\\') != std::string_view::npos)
            paths.push_back((UHDM::hier_path*)kv.first);
    for (auto* hp : paths) {
        bool cut = false;
        std::string n = escValueText848(hp->VpiName(), cut);
        std::string f = escValueText848(hp->VpiFullName(), cut);
        std::vector<std::pair<UHDM::ref_obj*, std::pair<std::string, std::string>>> el;
        if (auto* pe = hp->Path_elems())
            for (auto* e : *pe)
                if (e && isRef(e)) {
                    auto* r = (UHDM::ref_obj*)e;
                    el.push_back({r, {escValueText848(r->VpiName(), cut),
                                      escValueText848(r->VpiFullName(), cut)}});
                }
        if (cut) {
            slang_uhdm::lawTrace(848, "§ escapedPathNames848 abstains (cut)", std::string(hp->VpiName()));
            continue;
        }
        if (srcForm && !pathSourceForm848v(hp, hp->VpiName(), files)) {
            slang_uhdm::lawTrace(848, "§ pathSourceForm848v abstains", std::string(hp->VpiName()));
            continue;
        }
        slang_uhdm::lawTrace(848, "§ escapedPathNames848", std::string(hp->VpiName()) + " -> " + n);
        hp->VpiName(n);
        if (!hp->VpiFullName().empty())
            hp->VpiFullName(f);
        for (auto& [r, nf] : el) {
            if (r->VpiName() != nf.first)
                r->VpiName(nf.first);
            if (!r->VpiFullName().empty() && r->VpiFullName() != nf.second)
                r->VpiFullName(nf.second);
        }
    }
}
}  // namespace

static int realMain(int argc, char** argv) {
    Driver driver;
    // § fileMacroAbs15 — `__FILE__` must expand to the file's ABSOLUTE path.
    // slang's SourceManager::cacheBuffer stores each buffer's display name as
    // `fs::proximate(path)` (relative to the CWD) and `expandIntrinsic` builds
    // the `__FILE__` string literal from exactly that name, so a UVM compiled
    // from a test directory yielded "../../UVM/uvm-1.2/src/base/uvm_object.svh"
    // where the reference tool yields the absolute path.  The string is a
    // constant's vpiDecompile/vpiSize, both of which uhdm-cmp compares, so this
    // is a VALUE difference, not the location difference it looks like in a
    // dump diff (measured: 1596 of SeqDriver's 1626 differing constants, and
    // 3179 of the UVM-4's 3451).  Everything the emitter itself writes already
    // goes through SourceManager::getFullPath, so disabling proximate paths
    // moves only `__FILE__` and slang's own diagnostic text.
    driver.sourceManager.setDisableProximatePaths(true);
    driver.addStandardArgs();

    std::optional<bool> showHelp;
    std::optional<bool> showVersion;
    std::optional<std::string> outputFile;
    driver.cmdLine.add("-h,--help", showHelp, "Display available options");
    driver.cmdLine.add("--version", showVersion, "Display version information and exit");
    driver.cmdLine.add("-o,--output", outputFile, "Output UHDM database file", "<file>");

    std::optional<bool> elabUhdm;
    driver.cmdLine.add("--elabuhdm", elabUhdm,
                       "Forces UHDM/VPI full elaboration; default is the folded model");

    // Builtins are ON by default and -nobuiltin opts out, matching Surelog's
    // spelling and its default exactly, so `slang-uhdm <src>` and
    // `surelog -parse <src>` agree without either side needing a flag.
    // --builtins is kept as an accepted no-op for invocations written against
    // the earlier opt-in spelling.
    std::optional<bool> noBuiltin;
    std::optional<bool> builtinsAlias;
    driver.cmdLine.add("--nobuiltin", noBuiltin,
                       "Do not emit the SystemVerilog builtin package or builtin.sv classes "
                       "(default is to emit them, as Surelog does)");
    driver.cmdLine.add("--builtins", builtinsAlias,
                       "Deprecated no-op: builtins are emitted by default; use --nobuiltin "
                       "to suppress them");

    // Surelog's -nogc / -gc (§ saveCollectsUnreached669 at the save).
    std::optional<bool> noGc;
    std::optional<bool> gcAlias;
    driver.cmdLine.add("--nogc", noGc,
                       "Keep the objects no walk from the designs reaches, as Surelog -nogc "
                       "does (default is to collect them, as Surelog does)");
    driver.cmdLine.add("--gc", gcAlias,
                       "Collect the objects no walk from the designs reaches (the default, "
                       "as Surelog -gc)");

    // Surelog's blackboxing flags, repeatable exactly as Surelog's are
    // (`-bb_mod a -bb_mod b`). slang's registry requires a `--` prefix for a
    // multi-character name, but its PARSER strips leading dashes before the
    // lookup, so Surelog's own single-dash spelling (`-bb_mod work@top`) is
    // accepted too.
    std::vector<std::string> bbMods;
    std::vector<std::string> bbInsts;
    driver.cmdLine.add("--bb_mod", bbMods,
                       "Blackbox the named module definition: its body is not compiled and it "
                       "instantiates nothing (Surelog -bb_mod, ex: -bb_mod work@top)",
                       "<module>");
    driver.cmdLine.add("--bb_inst", bbInsts,
                       "Blackbox the named elaborated instance path (Surelog -bb_inst, ex: "
                       "-bb_inst work@top.u1)",
                       "<instance>");

    // Surelog's `--disable-feature=<a,b,...>` / `--enable-feature=<...>`.  Both
    // are spelled with `=` and take a COMMA LIST, so they arrive as a single
    // argv word; slang's registry has no `=`-glued form, so they are registered
    // as ordinary repeatable string options and slang's parser splits on the
    // `=` itself (`--disable-feature=parametersubstitution`).  Only
    // `parametersubstitution` and `letexprsubstitution` are implemented; any
    // other feature name is a hard error rather than a silent no-op, because
    // silently ignoring a model-shaping flag manufactures a happy path
    // (GOLDEN_EQUIVALENCE 2.3).
    std::vector<std::string> disableFeatures;
    std::vector<std::string> enableFeatures;
    driver.cmdLine.add("--disable-feature", disableFeatures,
                       "Disable a Surelog compile feature (comma separated). Supported: "
                       "parametersubstitution, letexprsubstitution",
                       "<feature>[,...]");
    driver.cmdLine.add("--enable-feature", enableFeatures,
                       "Enable a Surelog compile feature (comma separated). Supported: "
                       "parametersubstitution, letexprsubstitution (both the default)",
                       "<feature>[,...]");

    // Surelog's Verilog-config selection (LRM 33).  Both flags are repeatable
    // exactly as Surelog's are, and slang's parser strips leading dashes before
    // the registry lookup, so Surelog's own `-cfg` / `-cfgfile` spelling works.
    //
    // slang implements config blocks natively (ConfigBlockSymbol: design
    // statement, default liblist, cell/instance overrides, `use lib.cfg:config`
    // recursion), so this is plumbing, not a reimplementation:
    //
    //   -cfg <name>      -> a top-level entry `<name>:config` (see the push
    //                       site below, after the sources are parsed).
    //   -cfgfile <file>  -> an ordinary source file.  Surelog parses config
    //                       files with a dedicated parser; slang parses
    //                       `config...endconfig` as normal source, so the file
    //                       only has to be handed to the compilation.  It lands
    //                       in the default library ("work"), matching Surelog's
    //                       `work@<cfg>` qualification of a -cfgfile config.
    //
    // Both are hard no-ops when absent: empty lists add nothing.
    std::vector<std::string> cfgNames;
    std::vector<std::string> cfgFiles;
    driver.cmdLine.add("--cfg", cfgNames,
                       "Select a Verilog configuration to elaborate, by config block name "
                       "(Surelog -cfg, ex: -cfg cfgReal)",
                       "<configName>");
    driver.cmdLine.add("--cfgfile", cfgFiles,
                       "Read a file of `config...endconfig` declarations (Surelog -cfgfile, "
                       "ex: -cfgfile configs.cfg)",
                       "<configFile>");

    std::optional<bool> synth;
    std::optional<bool> formal;
    driver.cmdLine.add("--synth", synth,
                       "Restrict the model to the synthesizable subset, as Surelog -synth does: "
                       "non-synthesizable constructs are filtered out and "
                       "'// pragma translate_off' regions are excluded");
    driver.cmdLine.add("--formal", formal,
                       "Like --synth but keeps model-checking constructs (Surelog -formal)");
    // § filterProtected120 (r11u120) — Surelog's `-filterprotected`.
    std::optional<bool> filterProtected;
    driver.cmdLine.add("--filterprotected", filterProtected,
                       "Exclude '// synopsys|synthesis|pragma translate_off' .. 'translate_on' "
                       "regions and reproduce Surelog -filterprotected's line accounting");

    // § svModeAllFiles188 (r11u188) — Surelog's `-sverilog` (CommandLineParser
    // m_sverilog -> ParseFile's `fullSVMode()`) parses EVERY file as
    // SystemVerilog, whatever its extension; without it a `.v` root file is
    // lexed in Verilog mode (verilogLexMode).  The flag reaches the exporter
    // through g_svAllFiles188 (UhdmExporter.cpp).  Switch R11U188_SVMODE_OFF.
    std::optional<bool> svAllFiles;
    driver.cmdLine.add("--sverilog", svAllFiles,
                       "Parse every file as SystemVerilog for the database's Verilog-mode "
                       "lexing quirks, as Surelog -sverilog does (a .v file otherwise follows "
                       "Surelog's Verilog lexer)");

    if (!driver.parseCommandLine(argc, argv))
        return 1;
    if (svAllFiles == true && !slang_uhdm::envSet("R11U188_OFF") && !slang_uhdm::envSet("R11U188_SVMODE_OFF"))
        slang_uhdm::g_svAllFiles188 = true;

    if (showHelp == true) {
        printf("%s\n",
               driver.cmdLine.getHelpText("slang-uhdm: SystemVerilog to UHDM exporter").c_str());
        return 0;
    }

    if (showVersion == true) {
#define SLANG_UHDM_STR2(x) #x
#define SLANG_UHDM_STR(x) SLANG_UHDM_STR2(x)
        printf("slang-uhdm %s\n", SLANG_UHDM_VERSION);
        printf("slang-uhdm using slang version %s\n", VersionInfo::getVersionString().c_str());
        printf("slang-uhdm using UHDM version %d.%d (%s)\n", UHDM_VERSION_MAJOR,
               UHDM_VERSION_MINOR, SLANG_UHDM_STR(UHDM_VERSION_COMMIT_SHA));
        return 0;
    }

    // Feature toggles, comma-split like CommandLineParser.cpp, unknown names
    // rejected. slang hands the two flags over as two separate lists, so argv
    // order between them is lost and `--disable-feature` is applied last: a
    // command line naming the same feature both ways ends up disabled whatever
    // the order. No suite test does that, and the two flags are documented as
    // opposites rather than as an ordered sequence.
    bool paramSubstitution = true;
    bool letExprSubstitution = true;
    {
        auto apply = [&](const std::vector<std::string>& list, bool on) -> bool {
            for (auto& item : list) {
                size_t pos = 0;
                while (pos <= item.size()) {
                    size_t comma = item.find(',', pos);
                    std::string feat = item.substr(pos, comma == std::string::npos
                                                            ? std::string::npos
                                                            : comma - pos);
                    if (feat == "parametersubstitution")
                        paramSubstitution = on;
                    else if (feat == "letexprsubstitution")
                        letExprSubstitution = on;
                    else if (!feat.empty()) {
                        fprintf(stderr, "error: unsupported feature '%s'\n", feat.c_str());
                        return false;
                    }
                    if (comma == std::string::npos)
                        break;
                    pos = comma + 1;
                }
            }
            return true;
        };
        if (!apply(enableFeatures, true) || !apply(disableFeatures, false))
            return 1;
    }

    // Surelog's -synth/-formal honour `// pragma translate_off` / `translate_on`.
    // slang already implements exactly that under --translate-off-format, so ask
    // for it rather than reimplementing the exclusion. Injected before
    // processOptions(), which is where the option is parsed into effect.
    const bool synthSubset = (synth == true || formal == true);
    if (synthSubset)
        driver.options.translateOffOptions.push_back("pragma,translate_off,translate_on");
    // § filterProtected120 (r11u120) — THE REGIONS.  Surelog's `-filterprotected`
    // (uhdm2rtlil's downstream flow passes it) drops every one-line comment
    // region `// synopsys|pragma|synthesis translate_off` .. `translate_on`
    // from the preprocessed text (SV3_1aPpTreeShapeListener::enterComment, the
    // three regexes `//\s*<word>\s+translate_(off|on)\s*`, Surelog v1.87 and
    // uhdm2rtlil's v1.87-5 alike).  slang's `--translate-off-format` is the same
    // exclusion at the lexer, so ask for it once per prefix.  Measured:
    // gen_scope_numports, whose `// synthesis translate_off` region holds the
    // only `tc_sram` instance — without the exclusion the database elaborates
    // an instance golden does not have (uhdm-cmp 9824 lines under the
    // downstream flags).  Boundary: slang also honours BLOCK comments and
    // trailing words after the keyword, Surelog neither (no corpus file has
    // either form).  `R11U120_FP_OFF=1` makes the flag a no-op.
    const bool fpRegions120 = filterProtected == true && !slang_uhdm::envSet("R11U120_OFF") &&
                              !slang_uhdm::envSet("R11U120_FP_OFF");
    if (fpRegions120) {
        driver.options.translateOffOptions.push_back("synopsys,translate_off,translate_on");
        driver.options.translateOffOptions.push_back("synthesis,translate_off,translate_on");
        if (!synthSubset)
            driver.options.translateOffOptions.push_back("pragma,translate_off,translate_on");
    }

    // Surelog predefines `SURELOG=1` for every compilation (SurelogMacro:
    // `ifdef SURELOG guards the whole design, and the golden database contains
    // work@top). It is a UHDM-relevant fact about the golden tool's
    // environment, exactly like the builtin package, so mirror it. Prepended so
    // an explicit -DSURELOG=... on the command line still wins.
    driver.options.defines.insert(driver.options.defines.begin(), "SURELOG=1");

    // ...and the LRM coverage-control macros, from the very same builtin block
    // (Surelog src/DesignCompile/Builtin.cpp addBuiltinMacros, which defines
    // `SURELOG 1` alongside them). They are UHDM-relevant: a design that spells
    // `$coverage_control(`SV_COV_CHECK, ...)` gets those numbers as sys-call
    // ARGUMENT CONSTANTS in the database (CovMacro: UINT:3 / UINT:23 / UINT:11
    // against our UINT:0 for every undefined macro). Unlike `SURELOG`, this
    // block is gated the way Surelog gates it — `-nobuiltin` turns
    // parseBuiltIn() off and takes the macros with it. Prepended in reverse so
    // the list keeps source order and an explicit -D still wins.
    if (noBuiltin != true) {
        static const char* const kCovMacros[] = {
            "SV_COV_START=0",     "SV_COV_STOP=1",      "SV_COV_RESET=2",
            "SV_COV_CHECK=3",     "SV_COV_MODULE=10",   "SV_COV_HIER=11",
            "SV_COV_ASSERTION=20", "SV_COV_FSM_STATE=21",
            "SV_COV_STATEMENT=22", "SV_COV_TOGGLE=23",  "SV_COV_OVERFLOW=-2",
            "SV_COV_ERROR=-1",    "SV_COV_NOCOV=0",     "SV_COV_OK=1",
            "SV_COV_PARTIAL=2"};
        for (size_t i = sizeof(kCovMacros) / sizeof(kCovMacros[0]); i-- > 0;)
            driver.options.defines.insert(driver.options.defines.begin(),
                                          kCovMacros[i]);
    }

    // Surelog `-P<name>=<value>` (which the harness spells `-G` because that is
    // slang's option) stores the value as an unparsed STRING:
    // `m_paramList.emplace(id, StringUtils::unquoted(value))`, and later turns
    // it into a Value with `ExprBuilder::fromString`. slang instead parses the
    // value as an EXPRESSION and hard-errors when it is not one, which is how
    // `-PSRAMInitFile=/blah` (tests/ParamFile) becomes a rejection rather than a
    // string-valued override, and how `-PA="'d7_200"` (tests/DecValue) becomes a
    // 56-bit STRING instead of the number 7200 -- the quotes are argv characters
    // that Surelog strips and slang does not.
    //
    // So: unquote exactly as Surelog does, keep the raw string for the exporter
    // (which reproduces fromString's typing -- see UhdmExporter::cliOverrideConst),
    // and hand slang a spelling it can parse so the DERIVED values (localparams
    // computed from the override) still elaborate. A value that is not a number
    // becomes a string literal, which is what Surelog's fromString falls back to.
    std::map<std::string, std::string> cliParams;
    for (auto& opt : driver.options.paramOverrides) {
        auto eq = opt.find('=');
        if (eq == std::string::npos)
            continue;
        std::string name = opt.substr(0, eq);
        // A dotted left-hand side is slang's `defparam` form, which Surelog's
        // -P does not have; leave those to slang untouched.
        if (name.find('.') != std::string::npos)
            continue;
        std::string val = opt.substr(eq + 1);
        if (val.size() >= 2 && ((val.front() == '"' && val.back() == '"') ||
                                (val.front() == '\'' && val.back() == '\'')))
            val = val.substr(1, val.size() - 2);
        cliParams[name] = val;
        // Numeric (plain integer, real, or based literal) passes through; slang
        // parses all three, including the `_` separators.
        bool numeric = !val.empty();
        {
            size_t i = (val[0] == '-' || val[0] == '+') ? 1 : 0;
            bool sawDigit = false, sawTick = false;
            // § cliBasedLetterDigits867v (v11u867, R11V867_CLIHEXDIGIT_OFF;
            // row ParamLine dut.sv@4 testflags, `-Pp='hFF`) — the digits
            // after a based literal's base letter are digits whatever their
            // spelling: `'hFF` (no decimal digit) was read as no number and
            // handed to slang as the STRING "'hFF" (32 bits), so `p ==
            // 'hFF` was false where golden (HEX:FF) instantiates genblk4;
            // `'h0FF` was a number.  A hex letter, `x`, `z` after the base
            // letter counts as a digit.
            const bool hex867v =
                slang_uhdm::lawFixOn(867, "R11V867_CLIHEXDIGIT_OFF");
            bool baseSeen867v = false;
            for (; i < val.size() && numeric; i++) {
                char c = val[i];
                if (c == '\'') {
                    if (sawTick)
                        numeric = false;
                    sawTick = true;
                }
                else if (isalnum((unsigned char)c) || c == '_' || c == '.') {
                    if (isdigit((unsigned char)c))
                        sawDigit = true;
                    else if (hex867v && sawTick && baseSeen867v &&
                             (isxdigit((unsigned char)c) || c == 'x' || c == 'X' ||
                              c == 'z' || c == 'Z'))
                        sawDigit = true;
                    else if (!sawTick && c != '.')
                        numeric = false;  // a bare identifier is not a number
                    if (sawTick && !baseSeen867v && c != 's' && c != 'S')
                        baseSeen867v = true;  // the base letter itself
                }
                else
                    numeric = false;
            }
            numeric = numeric && sawDigit;
        }
        if (!numeric) {
            std::string q = "\"";
            for (char c : val) {
                if (c == '"' || c == '\\')
                    q += '\\';
                q += c;
            }
            q += '"';
            opt = name + "=" + q;
        }
        else
            opt = name + "=" + val;
    }

    // -cfgfile sources go in before processOptions() so they take part in the
    // normal source-existence check; the -cfg tops are pushed later, once the
    // sources are parsed and the declared config names are known.
    for (auto& file : cfgFiles)
        driver.sourceLoader.addFiles(file);

    if (!driver.processOptions())
        return 2;

    bool ok = driver.parseAllSources();

    // § verilogKeywordSet844 — A FILE SURELOG LEXES AS VERILOG IS READ UNDER
    // THE KEYWORDS SURELOG READS THERE.
    //
    // Surelog's lexer guards sixteen keywords with `{ sverilog }?`
    // (grammar/SV3_1aLexer.g4: type ref new byte bit logic var context expect
    // soft global do this randomize final sample), and the flag is set once
    // per ROOT file: its extension is exactly `.sv`, or `-sverilog` (or `-sv`
    // alone) was given (ParseFile.cpp); an included file takes its includer's
    // mode, a library file (`-v`, `-y` with `+libext+`) its own name's; the
    // file form `-sv <file>` does not change it (golden grid
    // tools/probe/r11u844repro/README.md, step 0).  In such a file the words
    // are names, at every place (net, variable, port, parameter, instance,
    // module, subroutine, genvar, block label; `this` not as a net or a
    // variable, Surelog's PA0208), and golden writes them as written.  slang
    // reads every file with the 1800-2017 keywords, so it reports a syntax
    // error there.  No keyword version of slang is Surelog's Verilog set:
    // 1800-2009 frees `soft`, 1800-2005 also `global`, 1364-2005 every
    // SystemVerilog keyword.  Mapping every Verilog-named file from the start
    // rejects rows that compile today (`logic` written as a type, which
    // Surelog's Verilog lexer reads as a type NAME).  So the first parse
    // stands unless it holds parse errors, ALL of them in files Surelog lexes
    // as Verilog and each such file holding one of the sixteen as a slang
    // keyword; then those files and the files they include are parsed again
    // under the newest version that frees the words they use, and the second
    // parse is kept only when it holds no parse error and lexes no other word
    // differently from Surelog (no 1800-2017 keyword outside the sixteen read
    // as an identifier, none of the sixteen read as a keyword).  A run whose
    // first parse is clean never reaches the branch.  A `--map-keyword-version`,
    // `--sverilog` or `--std` (which sets slang's default keyword version) of
    // the user's decides alone.  Switch R11U844_VERILOGKEYWORDS_OFF: the
    // 1800-2017 reading of every file.
    if (ok && svAllFiles != true && driver.options.keywordMapping.empty() &&
        !driver.options.languageVersion.has_value() &&
        slang_uhdm::lawOn(844, "R11U844_VERILOGKEYWORDS_OFF")) {
        using parsing::KeywordVersion;
        using parsing::LexerFacts;
        using parsing::TokenKind;
        auto& sm844 = driver.sourceManager;
        static const std::set<std::string_view> words844 = {
            "type",   "ref",    "new",  "byte", "bit",  "logic",     "var",   "context",
            "expect", "soft",   "global", "do", "this", "randomize", "final", "sample"};
        auto* kw2017 = LexerFacts::getKeywordTable(KeywordVersion::v1800_2017);
        auto rootOf844 = [&](SourceLocation loc) -> BufferID {
            if (loc == SourceLocation::NoLocation || !loc.buffer().valid())
                return BufferID();
            if (sm844.isMacroLoc(loc))
                loc = sm844.getFullyOriginalLoc(loc);
            auto buf = loc.buffer();
            for (int guard = 0; guard < 64 && buf.valid(); guard++) {
                auto up = sm844.getIncludedFrom(buf);
                if (up == SourceLocation::NoLocation || !up.buffer().valid())
                    break;
                buf = up.buffer();
            }
            return buf;
        };
        auto verilogLexed844 = [&](BufferID b) {
            if (!b.valid())
                return false;
            auto& p = sm844.getFullPath(b);
            return !p.empty() && p.extension().string() != ".sv";
        };
        auto errorsOf844 = [&](const std::vector<std::shared_ptr<syntax::SyntaxTree>>& trees,
                               std::set<BufferID>& roots) {
            bool other = false;
            for (auto& tree : trees)
                for (auto& dg : tree->diagnostics()) {
                    if (driver.diagEngine.getSeverity(dg.code, dg.location) <
                        DiagnosticSeverity::Error)
                        continue;
                    auto r = rootOf844(dg.location);
                    if (verilogLexed844(r))
                        roots.insert(r);
                    else
                        other = true;
                }
            return other;
        };
        // Every token of the trees (error recovery's skipped tokens too), with
        // the root file it was lexed in.
        auto eachToken844 = [&](const std::vector<std::shared_ptr<syntax::SyntaxTree>>& trees,
                                const std::function<void(parsing::Token, BufferID)>& fn) {
            std::function<void(const syntax::SyntaxNode&)> node;
            std::function<void(parsing::Token)> tok = [&](parsing::Token t) {
                for (auto& tv : t.trivia()) {
                    if (tv.kind == parsing::TriviaKind::SkippedTokens)
                        for (auto st : tv.getSkippedTokens())
                            tok(st);
                    else if (tv.kind == parsing::TriviaKind::SkippedSyntax && tv.syntax())
                        node(*tv.syntax());
                }
                fn(t, rootOf844(t.location()));
            };
            node = [&](const syntax::SyntaxNode& n) {
                for (size_t k = 0; k < n.getChildCount(); k++) {
                    if (auto* cn = n.childNode(k))
                        node(*cn);
                    else if (auto ct = n.childToken(k))
                        tok(ct);
                }
            };
            for (auto& tree : trees)
                node(tree->root());
        };
        std::set<BufferID> errRoots;
        bool otherErr = errorsOf844(driver.syntaxTrees, errRoots);
        if (!otherErr && !errRoots.empty()) {
            std::map<BufferID, std::set<std::string_view>> used;
            eachToken844(driver.syntaxTrees, [&](parsing::Token t, BufferID r) {
                if (t.kind != TokenKind::Identifier && errRoots.count(r) &&
                    words844.count(t.rawText()) && kw2017->count(t.rawText()))
                    used[r].insert(t.rawText());
            });
            bool mappable = used.size() == errRoots.size();
            // The files each root includes take its mode, as in Surelog.
            std::map<BufferID, std::set<std::string>> files;
            for (auto r : errRoots)
                files[r].insert(sm844.getFullPath(r).string());
            for (auto& tree : driver.syntaxTrees)
                for (auto& inc : tree->getIncludeDirectives()) {
                    if (!inc.syntax || !inc.buffer.id.valid())
                        continue;
                    auto r = rootOf844(inc.syntax->sourceRange().start());
                    if (errRoots.count(r))
                        files[r].insert(sm844.getFullPath(inc.buffer.id).string());
                }
            std::vector<std::pair<std::string, KeywordVersion>> mapping;
            for (auto& [r, fs] : files) {
                auto& w = used[r];
                bool onlySoft = w.size() == 1 && w.count("soft");
                bool softGlobal = std::all_of(w.begin(), w.end(), [](std::string_view s) {
                    return s == "soft" || s == "global";
                });
                auto ver = onlySoft     ? KeywordVersion::v1800_2009
                           : softGlobal ? KeywordVersion::v1800_2005
                                        : KeywordVersion::v1364_2005;
                for (auto& f : fs) {
                    // slang matches the mapping as a glob: a path holding a
                    // wildcard cannot be named exactly.
                    if (f.find_first_of("*?") != std::string::npos ||
                        f.find("...") != std::string::npos)
                        mappable = false;
                    mapping.emplace_back(f, ver);
                }
            }
            if (mappable) {
                auto first844 = driver.syntaxTrees;
                driver.options.keywordMapping = mapping;
                auto bag844 = driver.createParseOptionBag();
                driver.syntaxTrees = driver.sourceLoader.loadAndParseSources(bag844, nullptr);
                std::set<std::string> mapped;
                for (auto& m : mapping)
                    mapped.insert(m.first);
                // slang's library search (`-y`) reads a file only when the
                // source manager has not cached it (SourceLoader::findBuffer),
                // so the second load finds none of the first's: they are
                // carried over, a mapped one parsed again, as the search
                // parses it (a library unit, the single unit's macros).
                {
                    std::set<BufferID> have;
                    // § libraryCarryByPath844v (v11u844, R11V844_LIBPATH_OFF) —
                    // a `-v` library file is named on the command line, so the
                    // second load reads it again under a new buffer: the first
                    // parse's tree of the same file is not carried over a
                    // second time (it was, and slang reported `duplicate
                    // definition` of its module where golden reads the row:
                    // tools/probe/v11u844repro/cases/lib/v_file against
                    // tools/probe/v11u844repro/cases/lib/y_dir, where the `-y`
                    // search reads nothing again and the carry stands).
                    const bool byPath844v = slang_uhdm::fixOn(844, "R11V844_LIBPATH_OFF");
                    std::set<std::string> havePath844v;
                    for (auto& t : driver.syntaxTrees)
                        for (auto b : t->getSourceBufferIds()) {
                            have.insert(b);
                            if (byPath844v)
                                havePath844v.insert(sm844.getFullPath(b).string());
                        }
                    std::span<const syntax::DefineDirectiveSyntax* const> inh;
                    if (driver.options.singleUnit == true)
                        for (auto& t : driver.syntaxTrees)
                            if (!t->isLibraryUnit)
                                inh = t->getDefinedMacros();
                    for (auto& t : first844) {
                        auto ids = t->getSourceBufferIds();
                        if (!t->isLibraryUnit || ids.empty() || have.count(ids[0]) ||
                            havePath844v.count(sm844.getFullPath(ids[0]).string()))
                            continue;
                        if (mapped.count(sm844.getFullPath(ids[0]).string())) {
                            SourceBuffer sb{sm844.getSourceText(ids[0]), sm844.getLibraryFor(ids[0]),
                                            ids[0]};
                            auto nt = syntax::SyntaxTree::fromBuffer(sb, sm844, bag844, inh);
                            nt->isLibraryUnit = true;
                            driver.syntaxTrees.push_back(nt);
                        }
                        else
                            driver.syntaxTrees.push_back(t);
                    }
                }
                std::set<BufferID> errRoots2;
                bool keep = !errorsOf844(driver.syntaxTrees, errRoots2) && errRoots2.empty();
                if (keep)
                    eachToken844(driver.syntaxTrees, [&](parsing::Token t, BufferID r) {
                        if (!keep || !r.valid() || !mapped.count(sm844.getFullPath(r).string()))
                            return;
                        auto txt = t.rawText();
                        if (t.kind == TokenKind::Identifier ? (kw2017->count(txt) && !words844.count(txt))
                                                            : (words844.count(txt) && kw2017->count(txt)))
                            keep = false;
                    });
                // § thisNamesNoVariable844v (v11u844, R11V844_THISDECL_OFF) —
                // Surelog's identifier listener (SV3_1aTreeShapeListener.cpp,
                // PA_RESERVED_KEYWORD) reports `this` as the name of a variable
                // or a net (a Variable_decl_assignment or Net_decl_assignment:
                // `wire`, `tri`, `reg`, `integer`, `real`, a function's or a
                // block's local, `wire this = ...`, a non-ANSI `reg this`) as an
                // error, in a file it lexes as Verilog too, and the harness
                // reads that golden as none; as a port (ANSI or not), a
                // subroutine's formal, a parameter, a genvar, an instance, a
                // module, a subroutine or a block label it is a name
                // (tests/probe/v11u844repro/this, tools/probe/v11u844repro/cases/this).
                // So the second parse is not kept when it reads `this` as the
                // name of a data or net declaration of a mapped file: the first
                // parse stands (a rejection, the base's diagnostics).
                if (keep && slang_uhdm::fixOn(844, "R11V844_THISDECL_OFF")) {
                    std::function<void(const syntax::SyntaxNode&)> walkThis =
                        [&](const syntax::SyntaxNode& n) {
                            if (!keep)
                                return;
                            const syntax::SeparatedSyntaxList<syntax::DeclaratorSyntax>* ds = nullptr;
                            if (n.kind == syntax::SyntaxKind::DataDeclaration)
                                ds = &n.as<syntax::DataDeclarationSyntax>().declarators;
                            else if (n.kind == syntax::SyntaxKind::NetDeclaration)
                                ds = &n.as<syntax::NetDeclarationSyntax>().declarators;
                            if (ds)
                                for (auto* d : *ds) {
                                    if (!d || d->name.kind != TokenKind::Identifier ||
                                        d->name.rawText() != "this")
                                        continue;
                                    auto r = rootOf844(d->name.location());
                                    if (r.valid() && mapped.count(sm844.getFullPath(r).string()))
                                        keep = false;
                                }
                            for (size_t k = 0; k < n.getChildCount(); k++)
                                if (auto* cn = n.childNode(k))
                                    walkThis(*cn);
                        };
                    for (auto& t : driver.syntaxTrees)
                        walkThis(t->root());
                    if (!keep)
                        slang_uhdm::lawTrace(844, "§ thisNamesNoVariable844v", "abstain");
                }
                // § secondParseCompiles844v (v11u844, R11V844_TRIALCOMPILE_OFF) —
                // the second parse is kept only when its compilation holds no
                // error.  A file Surelog lexes as Verilog can use a word as a
                // name AND another of the sixteen as a type (`logic [1:0] x;`
                // beside `wire new;`): Surelog reads both (golden), the
                // 1364-2005 reading parses both and its elaboration reports
                // `use of undeclared identifier 'logic'`; no keyword version of
                // slang reads the file.  Kept, that second parse's diagnostic
                // replaced the first's (`expected a declaration name` at the
                // name) on a row that is rejected either way; not kept, the row
                // prints the base's diagnostics and exit status, byte for byte
                // (tools/probe/v11u844repro/cases/y04, m04, m06, m07).
                if (keep && slang_uhdm::fixOn(844, "R11V844_TRIALCOMPILE_OFF")) {
                    auto trial844 = driver.createCompilation();
                    for (auto& dg : trial844->getAllDiagnostics())
                        if (driver.diagEngine.getSeverity(dg.code, dg.location) >=
                            DiagnosticSeverity::Error) {
                            keep = false;
                            break;
                        }
                    if (!keep)
                        slang_uhdm::lawTrace(844, "§ secondParseCompiles844v", "abstain");
                }
                if (keep) {
                    for (auto& m : mapping)
                        slang_uhdm::lawTrace(844, "§ verilogKeywordSet844",
                                             std::string(m.second == KeywordVersion::v1800_2009   ? "1800-2009"
                                                         : m.second == KeywordVersion::v1800_2005 ? "1800-2005"
                                                                                                  : "1364-2005") +
                                                 " " + m.first);
                }
                else {
                    driver.options.keywordMapping.clear();
                    driver.syntaxTrees = first844;
                    slang_uhdm::lawTrace(844, "§ verilogKeywordSet844", "abstain: second parse");
                }
            }
        }
    }
    // § keywordNameLookup844 — the exporter's name lookups when a source is
    // read under another keyword version than 1800-2017: a mapping (the law
    // above's, or the user's), or a `begin_keywords directive (LawState.h
    // kwName844; the rows Keywords1364 and sv_tests/begin-keywords were
    // rejected by the lookup, not by slang).  Switch R11U844_KWLOOKUP_OFF.
    if (slang_uhdm::lawOn(844, "R11U844_KWLOOKUP_OFF")) {
        bool other844 = !driver.options.keywordMapping.empty();
        for (auto& tree : driver.syntaxTrees) {
            if (other844)
                break;
            for (auto b : tree->getSourceBufferIds())
                if (driver.sourceManager.getSourceText(b).find("`begin_keywords") !=
                    std::string_view::npos) {
                    other844 = true;
                    break;
                }
        }
        if (other844)
            slang_uhdm::kwMapped844() = true;
    }

    // § fpAbstainOnMatcherSplit120v (v11u120, the verifier) — L6 STANDS ONLY
    // WHERE slang's translate-off MATCHER AND SURELOG'S AGREE.
    //
    // slang's handler (Lexer::tryApplyCommentHandler / scanDisabledRegion)
    // opens a region on `//` OR `/*` followed by `<prefix> translate_off` with
    // ANY trailing text, and closes it only at the SAME prefix's
    // `translate_on` (again `//` or `/*`, any trailing text), scanning RAW text
    // straight through preprocessor directives.  Surelog's
    // (SV3_1aPpTreeShapeListener::enterComment) takes a ONE-LINE comment only,
    // `regex_match` of `//\s*<prefix>\s+translate_(off|on)\s*` (no trailing
    // text), closes at ANY prefix's translate_on, and keeps processing
    // `define/`include/`ifdef inside the region.  Where they split, L6 moved
    // legal designs AWAY from golden (verifier grid F, pristine -> L6):
    // trailing words on translate_off (x01, x03) EQUIVALENT -> STATUS_DIFF,
    // a block-comment pair (x02) IDENTICAL -> STATUS_DIFF, mixed prefixes
    // (x04) and a translate_off in an inactive branch closed after the
    // `endif (x05) EQUIVALENT -> SLANG_REJECT.  So: every translate-off region
    // slang made is checked against Surelog's reading (a one-line opener that
    // regex_matches, a one-line closer that regex_matches and ends the region,
    // no other prefix's translate_on inside, no `define/`undef/`include
    // inside, conditionals balanced inside); on ANY disagreement the sources
    // are re-parsed WITHOUT the three handlers and L7 stands down too, i.e.
    // the pristine reading (pristine bytes) for the whole run.  Grid
    // tests/probe/r11v120repro/grid/F: x01-x05 and x20 back at their pristine
    // verdicts, x06-x19 and x21 keep L6/L7's bytes.  `R11V120_FPSPLIT_OFF=1`
    // drops it.
    bool fpSplit120v = false;
    if (fpRegions120 && !slang_uhdm::envSet("R11V120_FPSPLIT_OFF")) {
        static const std::regex onReV(
            R"(//\s*(synopsys|pragma|synthesis)\s+translate_on\s*)");
        static const std::regex offReV(
            R"(//\s*(synopsys|pragma|synthesis)\s+translate_off\s*)");
        // A directive line inside a region: Surelog still EXECUTES it (only the
        // text is filtered), slang skips it raw.  Balanced conditionals agree
        // (both drop the text between them: pulp common_cells' `ifndef
        // VERILATOR .. `endif inside its regions); a define/undef/include or
        // a conditional that crosses the region boundary does not.
        static const std::regex dirReV(
            R"(\s*`\s*(define|undef|undefineall|include|ifdef|ifndef|elsif|else|endif)\b[\s\S]*)");
        // slang's opener rule, for the prefixes L6 registered.
        auto slangRegionV = [&](std::string_view t) -> bool {
            if (t.size() < 2 || t[0] != '/' || (t[1] != '/' && t[1] != '*'))
                return false;
            size_t i = 2;
            auto word = [&]() {
                while (i < t.size() && (t[i] == ' ' || t[i] == '\t'))
                    i++;
                size_t st = i;
                while (i < t.size() &&
                       (isalnum((unsigned char)t[i]) || t[i] == '_' || t[i] == '-'))
                    i++;
                return t.substr(st, i - st);
            };
            auto w1 = word();
            bool pfx = w1 == "synopsys" || w1 == "synthesis" ||
                       (w1 == "pragma" && !synthSubset);
            return pfx && word() == "translate_off";
        };
        int depthV = 0;
        auto lineSplitsV = [&](std::string_view line) -> bool {
            std::match_results<std::string_view::const_iterator> mV;
            if (std::regex_match(line.begin(), line.end(), mV, dirReV)) {
                auto kw = mV[1].str();
                if (kw == "ifdef" || kw == "ifndef")
                    depthV++;
                else if (kw == "endif") {
                    if (--depthV < 0)
                        return true;
                }
                else if (kw == "else" || kw == "elsif") {
                    if (depthV == 0)
                        return true;
                }
                // § fpRegionDefineDropped702 (r11u702) — Surelog v1.96 no
                // longer executes a macro DEFINITION inside a filtered
                // region: every macro-definition rule of its preprocessor
                // listener and exitDefine_directive return early while the
                // region is open (SV3_1aPpTreeShapeListener.cpp, the
                // `m_filterProtectedRegions` guards), so a `define there,
                // with or without arguments, one line or continued, is
                // dropped with the region's text, as slang drops it: the
                // two agree and the line no longer splits (golden grid
                // tests/probe/r11u702repro/cases/F f01 f02 f04 f06 f07 f08
                // against f05, the define outside the region; Surelog
                // FilterProtectedMacroDef, testflags).  `undef,
                // `undefineall and `include are still executed by Surelog
                // and keep splitting (f03).  Switch
                // R11U702_FPREGIONDEFINE_OFF.
                else if (kw == "define" && slang_uhdm::lawOn(702, "R11U702_FPREGIONDEFINE_OFF")) {
                    slang_uhdm::lawTrace(702, "§ fpRegionDefineDropped702", std::string(line));
                    return false;
                }
                else
                    return true;  // define / undef / undefineall / include
            }
            for (size_t c = line.find("//"); c != std::string_view::npos;
                 c = line.find("//", c + 2)) {
                auto sub = line.substr(c);
                if (std::regex_match(sub.begin(), sub.end(), onReV))
                    return true;
            }
            return false;
        };
        auto surelogAgreesV = [&](std::string_view t) -> bool {
            if (t[1] != '/')
                return false;  // a block-comment opener
            size_t nl = t.find('\n');
            size_t lastNl = t.rfind('\n');
            if (nl == std::string_view::npos)
                return false;  // unclosed on its own line
            std::string_view first = t.substr(0, nl);
            if (!std::regex_match(first.begin(), first.end(), offReV))
                return false;  // trailing text: Surelog opens nothing
            std::string_view tail = t.substr(lastNl + 1);
            size_t cs = tail.find("//");
            if (cs == std::string_view::npos)
                return false;  // a block-comment closer, or unclosed
            std::string_view closing = tail.substr(cs);
            if (!std::regex_match(closing.begin(), closing.end(), onReV))
                return false;  // trailing text: Surelog does not close here
            depthV = 0;
            for (size_t p = nl + 1; p < lastNl + 1;) {
                size_t e = t.find('\n', p);
                if (lineSplitsV(t.substr(p, e - p)))
                    return false;  // another prefix closes / a directive inside
                p = e + 1;
            }
            if (lineSplitsV(tail.substr(0, cs)))
                return false;
            return depthV == 0;  // a conditional left open crosses the boundary
        };
        std::function<void(const syntax::SyntaxNode&)> nodeV;
        std::function<void(parsing::Token)> tokV = [&](parsing::Token tk) {
            for (auto& v : tk.trivia()) {
                if (fpSplit120v)
                    return;
                if (v.kind == parsing::TriviaKind::Directive) {
                    if (auto* syn = v.syntax())
                        nodeV(*syn);
                    continue;
                }
                if (v.kind != parsing::TriviaKind::DisabledText)
                    continue;
                auto text = v.getRawText();
                if (slangRegionV(text) && !surelogAgreesV(text))
                    fpSplit120v = true;
            }
        };
        nodeV = [&](const syntax::SyntaxNode& n) {
            using syntax::SyntaxKind;
            if (fpSplit120v)
                return;
            if (n.kind == SyntaxKind::IfDefDirective || n.kind == SyntaxKind::IfNDefDirective ||
                n.kind == SyntaxKind::ElsIfDirective) {
                auto& c = n.as<syntax::ConditionalBranchDirectiveSyntax>();
                tokV(c.directive);
                nodeV(*c.expr);
                for (auto dt : c.disabledTokens)
                    tokV(dt);
                return;
            }
            if (n.kind == SyntaxKind::ElseDirective) {
                auto& c = n.as<syntax::UnconditionalBranchDirectiveSyntax>();
                tokV(c.directive);
                for (auto dt : c.disabledTokens)
                    tokV(dt);
                return;
            }
            for (size_t k = 0; k < n.getChildCount(); k++) {
                if (auto* cn = n.childNode(k))
                    nodeV(*cn);
                else if (auto ct = n.childToken(k))
                    tokV(ct);
            }
        };
        for (auto& tree : driver.syntaxTrees)
            nodeV(tree->root());
        if (fpSplit120v) {
            auto bagV = driver.createParseOptionBag();
            auto& loV = bagV.insertOrGet<parsing::LexerOptions>();
            loV.commentHandlers.erase("synopsys");
            loV.commentHandlers.erase("synthesis");
            if (!synthSubset)
                if (auto it = loV.commentHandlers.find("pragma");
                    it != loV.commentHandlers.end())
                    it->second.erase("translate_off");
            driver.syntaxTrees = driver.sourceLoader.loadAndParseSources(bagV, nullptr);
            if (slang_uhdm::envSet("R11U120_FPDBG"))
                fprintf(stderr, "R11V120 FPSPLIT: re-parsed without the translate-off handlers\n");
        }
    }

    // Surelog (unless given -nobuiltin) parses an embedded builtin.sv as a fake
    // file in the CURRENT WORKING DIRECTORY; the UHDM class spans reference that
    // path. Feed slang the same text under the same reported path so the parser
    // yields identical line:column information.
    const bool emitBuiltins = (noBuiltin != true);
    std::string builtinPath;
    if (emitBuiltins) {
        builtinPath = (std::filesystem::current_path() / "builtin.sv").string();
        auto buffer = driver.sourceManager.assignText(builtinPath, slang_uhdm::kBuiltinSvText);
        auto tree = syntax::SyntaxTree::fromBuffer(buffer, driver.sourceManager,
                                                   driver.createParseOptionBag());
        driver.syntaxTrees.push_back(tree);
    }

    // § firstDeclDefines872 (r11u872, R11U872_FIRSTDECL_OFF; grids
    // tools/probe/r11u872repro/cases/U and E, CLAUSES) — WHICH DECLARATION OF
    // A NAME IS THE DEFINITION: THE FIRST ONE, AN `extern module` INCLUDED.
    // Surelog files every declaration of a module, an interface or a program
    // under its library and name, the first one in the order of the
    // preprocessed text winning (files in command-line order, an included
    // file at its `include`): golden lists and elaborates the FIRST of two
    // `module a` (U/u01 one file, u02 / u03 two files in either order, u04
    // neither instantiated, u06 / u07 one of them in an included file), of
    // two `interface i` (u05), of two `program a` (u09) and of a `module a`
    // before an `interface a` (u11, whatever the kinds); the later one
    // leaves no object, while the names it instantiates still count as
    // instantiated (u10: `b`, instantiated only by the dropped `a`, is listed
    // and is no top).  An `extern module` is such a declaration: with no
    // declaration before it, it is the definition, its header and no body
    // (E/e01 the instance's def listed, e03 uninstantiated it is a top, e04
    // with parameters, e05 a non-ANSI port list), and the `module` of the
    // same name after it is the dropped later one (e02).  slang keeps the
    // LAST of two same-library declarations (Compilation::createDefinition
    // inserts the newcomer before the one of equal priority) and makes no
    // definition of an `extern module` (MissingExternModuleImpl, silenced by
    // --ignore-unknown-modules).  So, once, before anything compiles: in each
    // syntax tree that is no library unit, in tree order, a root member that
    // declares a name already declared (same source library; a module, an
    // interface or a program) is replaced by an empty member (its
    // leading trivia kept), and a first `extern module` becomes a module
    // declaration of its own header with no members, ending where the header
    // ends.  Its instantiations stay in the tree's metadata, which is what
    // slang's top detection reads.
    if (slang_uhdm::lawOn(872, "R11U872_FIRSTDECL_OFF")) {
        static BumpAllocator alloc872;
        std::set<std::pair<const SourceLibrary*, std::string>> seen872;
        auto kindOf872 = [](syntax::SyntaxKind k) -> int {
            switch (k) {
                case syntax::SyntaxKind::ModuleDeclaration:
                case syntax::SyntaxKind::ModuleHeader:
                    return 0;
                case syntax::SyntaxKind::InterfaceDeclaration:
                case syntax::SyntaxKind::InterfaceHeader:
                    return 1;
                case syntax::SyntaxKind::ProgramDeclaration:
                case syntax::SyntaxKind::ProgramHeader:
                    return 2;
                default:
                    return -1;
            }
        };
        for (auto& tree : driver.syntaxTrees) {
            if (!tree || tree->isLibraryUnit ||
                tree->root().kind != syntax::SyntaxKind::CompilationUnit)
                continue;
            auto& cu = const_cast<syntax::CompilationUnitSyntax&>(
                tree->root().as<syntax::CompilationUnitSyntax>());
            // § externKeepsDirectives872v: the declarations made of an
            // extern, and the later members dropped once they are made.
            std::vector<const syntax::ModuleDeclarationSyntax*> made872v;
            std::vector<std::pair<size_t, syntax::MemberSyntax*>> drops872v;
            for (size_t i = 0; i < cu.members.size(); i++) {
                syntax::MemberSyntax* mem = cu.members[i];
                const bool ext = mem->kind == syntax::SyntaxKind::ExternModuleDecl;
                syntax::ModuleHeaderSyntax* hd = nullptr;
                int kind = -1;
                if (ext) {
                    hd = mem->as<syntax::ExternModuleDeclSyntax>().header;
                    kind = kindOf872(hd->kind);
                }
                else if (syntax::ModuleDeclarationSyntax::isKind(mem->kind)) {
                    hd = mem->as<syntax::ModuleDeclarationSyntax>().header;
                    kind = kindOf872(mem->kind);
                }
                if (!hd || kind < 0 || hd->name.valueText().empty())
                    continue;
                std::string nm(hd->name.valueText());
                // Abstains: an `extern module` whose port list is non-ANSI
                // (`extern module m(a, b);`): its ports have no declaration a
                // body could hold (golden: inout ports on untyped nets, E/e05);
                // it is left as it was, and declares nothing here.
                if (ext && hd->ports && hd->ports->kind == syntax::SyntaxKind::NonAnsiPortList) {
                    slang_uhdm::lawTrace(872, "§ firstDeclDefines872", "abstain non-ANSI extern " + nm);
                    continue;
                }
                if (!seen872.emplace(tree->getSourceLibrary(), nm).second) {
                    auto first = mem->getFirstToken();
                    parsing::Token semi(alloc872, parsing::TokenKind::Semicolon, first.trivia(),
                                        ";", first.location());
                    auto* em = alloc872.emplace<syntax::EmptyMemberSyntax>(
                        syntax::SyntaxList<syntax::AttributeInstanceSyntax>(nullptr),
                        syntax::TokenList(nullptr), semi);
                    em->parent = &cu;
                    drops872v.emplace_back(i, em);
                    slang_uhdm::lawTrace(872, "§ firstDeclDefines872", "drop later " + nm);
                    continue;
                }
                if (!ext)
                    continue;
                auto& ed = mem->as<syntax::ExternModuleDeclSyntax>();
                // The `extern` keyword's leading trivia (directives, comments)
                // moves onto the header's keyword; its location stays.
                if (!ed.externKeyword.trivia().empty()) {
                    SmallVector<parsing::Trivia, 8> tr;
                    for (auto& t : ed.externKeyword.trivia())
                        tr.push_back(t);
                    for (auto& t : hd->moduleKeyword.trivia())
                        tr.push_back(t);
                    hd->moduleKeyword = hd->moduleKeyword.withTrivia(alloc872, tr.copy(alloc872));
                }
                const auto dk = kind == 0   ? syntax::SyntaxKind::ModuleDeclaration
                                : kind == 1 ? syntax::SyntaxKind::InterfaceDeclaration
                                            : syntax::SyntaxKind::ProgramDeclaration;
                const auto ek = kind == 0   ? parsing::TokenKind::EndModuleKeyword
                                : kind == 1 ? parsing::TokenKind::EndInterfaceKeyword
                                            : parsing::TokenKind::EndProgramKeyword;
                // The declaration ends where the header ends (golden E/e01
                // `line:1:8, endln:1:36`): a missing keyword token, whose
                // text is the keyword's, placed so that its end is there.
                auto hEnd = hd->semi.location() + hd->semi.rawText().length();
                auto kwLen = parsing::LexerFacts::getTokenKindText(ek).length();
                auto endTok = parsing::Token::createMissing(
                    alloc872, ek,
                    SourceLocation(hEnd.buffer(),
                                   hEnd.offset() >= kwLen ? hEnd.offset() - kwLen : 0));
                auto* md = alloc872.emplace<syntax::ModuleDeclarationSyntax>(
                    dk, ed.actualAttributes, *hd,
                    syntax::SyntaxList<syntax::MemberSyntax>(nullptr), endTok, nullptr);
                md->parent = &cu;
                cu.members[i] = md;
                made872v.push_back(md);
                slang_uhdm::lawTrace(872, "§ firstDeclDefines872", "extern defines " + nm);
            }
            // § externKeepsDirectives872v (v11u872, R11V872_EXTERNMETA_OFF;
            // cells tools/probe/v11u872repro/cases/X/x11 against x11c,
            // x12, x13) — a declaration made of an `extern module` carries
            // the directives in force where the extern stands (`timescale`,
            // `default_nettype`, `celldefine`, `unconnected_drive`), as every
            // parsed module does: slang reads them from the tree's metadata,
            // which the parser writes for parsed module declarations only, so
            // the made one had no time scale while the others had one (slang:
            // "design element does not have a time scale defined but others
            // in the design do", the compilation rejected: X/x11, golden
            // writes the design).  slang's own metadata visitor is run over
            // the unit before any later member is dropped (the directives
            // inside a dropped member's text still count), and the entries of
            // the made declarations are added to the tree's metadata.
            if (!made872v.empty() && slang_uhdm::lawFixOn(872, "R11V872_EXTERNMETA_OFF")) {
                auto pm872v = parsing::ParserMetadata::fromSyntax(cu);
                auto& tm872v = const_cast<parsing::ParserMetadata&>(tree->getMetadata());
                for (auto& [decl872v, node872v] : pm872v.nodeMeta)
                    if (std::find(made872v.begin(), made872v.end(), decl872v) != made872v.end()) {
                        tm872v.nodeMeta.emplace_back(decl872v, node872v);
                        slang_uhdm::lawTrace(872, "§ externKeepsDirectives872v",
                                             std::string(decl872v->header->name.valueText()));
                    }
            }
            for (auto& [i872v, em872v] : drops872v)
                cu.members[i872v] = em872v;
        }
    }

    // § fpLineFiller120 (r11u120) — THE LINE ACCOUNTING of `-filterprotected`.
    //
    // Producer (SV3_1aPpTreeShapeListener.cpp, enterComment/exitComment):
    // under the flag, a one-line comment matching `//\s*(synopsys|pragma|
    // synthesis)\s+translate_on\s*` ALWAYS calls `addLineFiller(ctx)`, which
    // appends the comment's newline to the preprocessed text.  That filler is
    // the only newline the comment contributes when it CLOSES a region in
    // active text (enterComment skipped the append because the region was
    // still on).  Anywhere else it is a SECOND newline: in an INACTIVE
    // `ifdef branch exitComment adds its own filler for the comment, and a
    // STRAY one in active text (no region open) was already appended whole.
    // Each such comment pushes every later preprocessed line down by one.
    // Positions are mapped back to the file through the IncludeFileInfo
    // records only a macro expansion (or include) writes: a WITH-ARGS macro
    // invocation (PUSH + POP, even for an empty body) re-anchors at its own
    // source line — the whole line, tokens before the backtick included — and
    // so does a no-arg macro whose body spans lines (its POP is recorded only
    // when the body holds a newline); a single-line no-arg macro records
    // nothing.  So per file: +1 for every line after each such comment, reset
    // to 0 from the line of the next re-anchoring expansion on.
    //
    // Measured with uhdm2rtlil's own Surelog, -DSYNTHESIS with vs without
    // -filterprotected (tests/probe/r11u120repro/grid/gF, fpspans.sh):
    // inactive `ifndef/`else translate_on +1 (f01, f07), twice +2 (f05), a
    // stray active translate_on +1 (f03), a closing one 0 (f04, f06), a
    // with-args macro re-anchors from its line (f02, f09, f12), a no-arg
    // single-line macro does not (f08), across module boundaries (f10).
    // ibex_controller.sv: the `ifndef SYNTHESIS region at 171-183 shifts
    // lines 183-207 until `ASSERT(...)` at 208 (34 RTLIL src lines).
    //
    // Here: one walk over every syntax tree classifying each translate_on
    // comment by where slang keeps it — an active LineComment trivia (a stray),
    // a branch's disabled tokens' trivia or a not-taken branch's terminator
    // trivia rewritten to DisabledText (inactive), or the tail of a
    // translate-off region's DisabledText (closing: counts only when the
    // region itself sits in an inactive branch).  The shift is applied as a
    // post-pass over every object's line fields right before the save, keyed
    // by the object's file.  `R11U120_FPLINE_OFF=1` drops it alone.
    struct FpEv120 {
        size_t off;
        bool resync;
    };
    std::map<std::string, std::vector<FpEv120>> fpEvents120;
    const bool fpLines120 = filterProtected == true && !slang_uhdm::envSet("R11U120_OFF") &&
                            !slang_uhdm::envSet("R11U120_FPLINE_OFF") && !fpSplit120v;
    if (fpLines120) {
        auto& sm120 = driver.sourceManager;
        struct Buf120 {
            const char* b;
            const char* e;
            std::string path;
        };
        std::vector<Buf120> bufs120;
        for (auto id : sm120.getAllBuffers()) {
            auto t = sm120.getSourceText(id);
            if (t.empty())
                continue;
            bufs120.push_back({t.data(), t.data() + t.size(), sm120.getFullPath(id).string()});
        }
        // (path, offset) of a pointer into some file buffer's text.
        auto where120 = [&](const char* p) -> std::pair<const Buf120*, size_t> {
            for (auto& b : bufs120)
                if (p >= b.b && p < b.e)
                    return {&b, (size_t)(p - b.b)};
            return {nullptr, 0};
        };
        static const std::regex onRe120(
            R"(//\s*(synopsys|pragma|synthesis)\s+translate_on\s*)");
        static const std::regex offRe120(
            R"(//\s*(synopsys|pragma|synthesis)\s+translate_off\s*)");
        auto addEv120 = [&](const char* p, bool resync) {
            auto [b, off] = where120(p);
            if (b)
                fpEvents120[b->path].push_back({off, resync});
        };
        std::map<std::string, bool> multiLineDef120;
        std::function<void(const syntax::SyntaxNode&, bool)> node120;
        std::function<void(parsing::Token, bool)> tok120;
        tok120 = [&](parsing::Token t, bool inactive) {
            auto tr = t.trivia();
            for (size_t i = 0; i < tr.size(); i++) {
                auto& v = tr[i];
                if (v.kind == parsing::TriviaKind::Directive) {
                    if (auto* syn = v.syntax())
                        node120(*syn, inactive);
                    continue;
                }
                auto text = v.getRawText();
                if (text.empty())
                    continue;
                if (v.kind == parsing::TriviaKind::LineComment) {
                    // Active: a stray; inactive: inside a skipped branch.
                    if (std::regex_match(text.begin(), text.end(), onRe120))
                        addEv120(text.data(), false);
                    continue;
                }
                if (v.kind != parsing::TriviaKind::DisabledText)
                    continue;
                // A not-taken branch's terminator comment, rewritten.
                if (std::regex_match(text.begin(), text.end(), onRe120)) {
                    addEv120(text.data(), false);
                    continue;
                }
                // A translate-off REGION: its first line is the opening
                // comment, its tail the closing one.
                size_t nl = text.find('\n');
                std::string_view first = text.substr(0, nl);
                if (!std::regex_match(first.begin(), first.end(), offRe120))
                    continue;
                size_t lastNl = text.rfind('\n');
                if (lastNl == std::string_view::npos)
                    continue;  // unclosed on its own line: no closing comment
                std::string_view tail = text.substr(lastNl + 1);
                size_t cs = tail.find("//");
                if (cs == std::string_view::npos)
                    continue;
                std::string_view closing = tail.substr(cs);
                if (!std::regex_match(closing.begin(), closing.end(), onRe120))
                    continue;
                bool regionInactive = inactive;
                if (!regionInactive)
                    for (size_t j = i + 1; j < tr.size(); j++) {
                        if (tr[j].kind == parsing::TriviaKind::EndOfLine)
                            break;
                        if (tr[j].kind == parsing::TriviaKind::DisabledText) {
                            regionInactive = true;
                            break;
                        }
                    }
                if (regionInactive)
                    addEv120(closing.data(), false);
            }
        };
        node120 = [&](const syntax::SyntaxNode& n, bool inactive) {
            using syntax::SyntaxKind;
            if (n.kind == SyntaxKind::IfDefDirective || n.kind == SyntaxKind::IfNDefDirective ||
                n.kind == SyntaxKind::ElsIfDirective) {
                auto& c = n.as<syntax::ConditionalBranchDirectiveSyntax>();
                tok120(c.directive, inactive);
                node120(*c.expr, inactive);
                for (auto dt : c.disabledTokens)
                    tok120(dt, true);
                return;
            }
            if (n.kind == SyntaxKind::ElseDirective) {
                auto& c = n.as<syntax::UnconditionalBranchDirectiveSyntax>();
                tok120(c.directive, inactive);
                for (auto dt : c.disabledTokens)
                    tok120(dt, true);
                return;
            }
            if (n.kind == SyntaxKind::DefineDirective && !inactive) {
                auto& d = n.as<syntax::DefineDirectiveSyntax>();
                bool ml = false;
                if (!d.body.empty()) {
                    auto s0 = d.body[0].rawText().data();
                    auto s1 = d.body[d.body.size() - 1].rawText().data();
                    auto [b0, o0] = where120(s0);
                    auto [b1, o1] = where120(s1);
                    if (b0 && b0 == b1)
                        for (size_t k = o0; k < o1; k++)
                            if (b0->b[k] == '\n') {
                                ml = true;
                                break;
                            }
                }
                multiLineDef120[std::string(d.name.valueText())] = ml;
            }
            if (n.kind == SyntaxKind::MacroUsage && !inactive) {
                auto& m = n.as<syntax::MacroUsageSyntax>();
                std::string nm(m.directive.valueText());
                if (!nm.empty() && nm[0] == '`')
                    nm.erase(0, 1);
                auto it = multiLineDef120.find(nm);
                if (m.args || (it != multiLineDef120.end() && it->second))
                    addEv120(m.directive.rawText().data(), true);
            }
            if (n.kind == SyntaxKind::IncludeDirective && !inactive) {
                auto& inc = n.as<syntax::IncludeDirectiveSyntax>();
                addEv120(inc.directive.rawText().data(), true);
            }
            for (size_t k = 0; k < n.getChildCount(); k++) {
                if (auto* cn = n.childNode(k))
                    node120(*cn, inactive);
                else if (auto ct = n.childToken(k))
                    tok120(ct, inactive);
            }
        };
        for (auto& tree : driver.syntaxTrees)
            node120(tree->root(), false);
        for (auto& [p, evs] : fpEvents120)
            std::stable_sort(evs.begin(), evs.end(),
                             [](const FpEv120& a, const FpEv120& b) { return a.off < b.off; });
        if (slang_uhdm::envSet("R11U120_FPDBG"))
            for (auto& [p, evs] : fpEvents120)
                for (auto& e : evs)
                    fprintf(stderr, "R11U120 FP %s off=%zu %s\n", p.c_str(), e.off,
                            e.resync ? "RESYNC" : "SHIFT");
    }

    // One syntax walk collecting two bind facts plus the declared config names:
    //   * bindInstRanges -- the source range of every `bind` directive's
    //     INSTANTIATION (instance name, parameter overrides, port connections).
    //     Only the instantiation, never the bind TARGET name: an unresolvable
    //     target stays a hard error.  See the leniency below.
    //   * bindCarriers / instantiated -- which module lexically holds a bind,
    //     and which module names are instantiated anywhere.  See syntheticTops.
    //   * declaredConfigs -- every `config <name>; ... endconfig`, used to drop
    //     unmatched -cfg names below.
    std::vector<SourceRange> bindInstRanges;
    std::set<std::string> bindCarriers, instantiated, declaredConfigs;
    // § primFormInstNotTop864: the declared module names and the type names
    // of the primitive-form instantiations (`a #66 u(...)`).
    std::set<std::string> declaredMods864, primInst864;
    for (auto& tree : driver.syntaxTrees) {
        std::function<void(const syntax::SyntaxNode&, const std::string&)> walk =
            [&](const syntax::SyntaxNode& node, const std::string& mod) {
                std::string cur = mod;
                if (node.kind == syntax::SyntaxKind::ModuleDeclaration ||
                    node.kind == syntax::SyntaxKind::InterfaceDeclaration ||
                    node.kind == syntax::SyntaxKind::ProgramDeclaration)
                    declaredMods864.insert(std::string(
                        node.as<syntax::ModuleDeclarationSyntax>().header->name.valueText()));
                if (node.kind == syntax::SyntaxKind::PrimitiveInstantiation)
                    primInst864.insert(std::string(
                        node.as<syntax::PrimitiveInstantiationSyntax>().type.valueText()));
                if (node.kind == syntax::SyntaxKind::ModuleDeclaration)
                    cur = std::string(node.as<syntax::ModuleDeclarationSyntax>()
                                          .header->name.valueText());
                else if (node.kind == syntax::SyntaxKind::ConfigDeclaration)
                    declaredConfigs.insert(std::string(
                        node.as<syntax::ConfigDeclarationSyntax>().name.valueText()));
                else if (node.kind == syntax::SyntaxKind::HierarchyInstantiation)
                    instantiated.insert(std::string(
                        node.as<syntax::HierarchyInstantiationSyntax>()
                            .type.valueText()));
                else if (node.kind == syntax::SyntaxKind::BindDirective) {
                    auto& bd = node.as<syntax::BindDirectiveSyntax>();
                    bindInstRanges.push_back(bd.instantiation->sourceRange());
                    if (!cur.empty())
                        bindCarriers.insert(cur);
                }
                for (size_t i = 0; i < node.getChildCount(); i++)
                    if (auto* ch = node.childNode(i))
                        walk(*ch, cur);
            };
        walk(tree->root(), "");
    }

    // -cfg: each selected config becomes a top-level entry.  The `:config`
    // suffix restricts slang's top lookup to config blocks, which is what
    // Surelog's -cfg does (its ConfigSet is searched alone, never the module
    // table) -- UnitLibrary passes `-cfg top` while also declaring a module
    // named `top`.
    //
    // An UNMATCHED -cfg name is dropped with a warning rather than being handed
    // to slang, because Surelog treats it as a non-fatal error (CM0028
    // "Undefined configuration") and still writes its database, while slang's
    // InvalidTopModule is fatal.  Names carrying a library qualifier are passed
    // through untouched: this walk only sees the parsed trees, and a config in
    // a non-default library may not be among them.
    for (auto& name : cfgNames) {
        constexpr std::string_view configSuffix = ":config";
        std::string bare = name;
        if (bare.ends_with(configSuffix))
            bare.resize(bare.size() - configSuffix.size());
        if (bare.find('.') == std::string::npos && !declaredConfigs.count(bare)) {
            fprintf(stderr, "slang-uhdm: warning: undefined configuration '%s'\n", bare.c_str());
            continue;
        }
        driver.options.topModules.push_back(bare + std::string(configSuffix));
    }

    // A `bind` directive inside a module that is never instantiated (an SVA
    // wrapper holding only the bind) never fires in slang's elaboration when
    // --top prunes that module, but Surelog applies such binds globally
    // (mriscv_bind_sva: `bind mriscvcore_top_s2qed s2qed ...` inside module
    // Wrapper). Make the carrier module an extra top so the bind elaborates,
    // and tell the exporter it is synthetic (def view only, not a design top).
    // Only needed when --top was given: without it slang auto-selects the
    // uninstantiated carrier as a top already, so the bind fires on its own.
    std::set<std::string> syntheticTops;
    if (!driver.options.topModules.empty()) {
        std::set<std::string> tops(driver.options.topModules.begin(),
                                   driver.options.topModules.end());
        for (auto& mod : bindCarriers)
            if (!instantiated.count(mod) && !tops.count(mod)) {
                driver.options.topModules.push_back(mod);
                syntheticTops.insert(mod);
            }
    }

    // § ansiContPortPrevUnpacked527 (r11u527, R11U527_CONTDIMS_OFF;
    // tests/probe/r11u527repro/cases/CU) — A CONTINUATION ANSI PORT HAS THE
    // UNPACKED DIMENSIONS OF THE PORT BEFORE IT, NEVER ITS OWN.  Surelog v1.88
    // compileAnsiPortDeclaration (CompileHelper.cpp:2246-2262, the last
    // branch: no direction, no data type) builds the port from
    // `component->getPorts().back()`: its type, packed dimension, typespec id
    // AND `last->getUnpackedDimension()`; the declarator's own
    // `[20:0]` (sibling of the identifier) is never read there.  So
    // `input logic [7:0] a, b [3:0]` gives `b` a logic_net typed by the
    // header (CU c01, c03, c06, c13; sv-tests hdlconvertor p489 `in_array
    // [20:0]`), and `input logic [7:0] a [1:0], b, c [5:0]` gives `b` and `c`
    // a's `[1:0]`, located at a's dimension (CU c05, c15, c16, c18).  The
    // rule is applied to the parse tree before slang elaborates it: each
    // continuation declarator takes the dimension list of the port before it
    // (already rewritten, so a chain carries the head's).  Abstains when the
    // owning header names a type (an interface, a typedef: slang's
    // interface-port reading would change) or the previous port is not an
    // implicit ANSI port.
    // § blockImportOnModule670 (r11u670, R11U670_BLKIMPORT_OFF) — an import
    // declaration written as an item of a begin-end or fork-join block inside
    // an initial / always / final construct of a MODULE or an INTERFACE is
    // listed by Surelog v1.96 exactly as the same import written as a module
    // item (the import_typespec, the package's subroutines and parameters on
    // the module, both views): golden of every block form equals golden of
    // the hand-hoisted source modulo positions (grid
    // tools/probe/r11u670repro/cases/BI, m03 m04 m05 m08 m09 m12 m14 m16 m17
    // and k01 k02 k05 k06 k12 against their hoisted twins).  So the import is
    // moved, tokens and positions unchanged, to the module's item list just
    // before the procedural construct that holds it.  Abstains (named
    // residues): a subroutine body (m01, m02, m13: golden's body and order
    // differ), a program (m15), a generate block (m07), a package, `$unit`
    // and a class (m06, m10, m11).  A trial elaboration with any error puts
    // every list back.
    if (slang_uhdm::lawOn(670, "R11U670_BLKIMPORT_OFF")) {
        using syntax::SyntaxKind;
        std::vector<std::pair<syntax::ModuleDeclarationSyntax*, syntax::SyntaxList<syntax::MemberSyntax>>>
            undoMod670;
        std::vector<std::pair<syntax::BlockStatementSyntax*, syntax::SyntaxList<syntax::SyntaxNode>>>
            undoBlk670;
        // § blockImportNoRebind670v: per module, each moved import with the
        // block it came from (the block's undo entry is undoBlk670[index]).
        std::map<syntax::ModuleDeclarationSyntax*,
                 std::vector<std::pair<syntax::MemberSyntax*, syntax::BlockStatementSyntax*>>>
            hoist670v;
        std::map<syntax::ModuleDeclarationSyntax*, std::vector<size_t>> modBlk670v;
        auto isProc670 = [](SyntaxKind k) {
            return k == SyntaxKind::InitialBlock || k == SyntaxKind::FinalBlock ||
                   k == SyntaxKind::AlwaysBlock || k == SyntaxKind::AlwaysCombBlock ||
                   k == SyntaxKind::AlwaysFFBlock || k == SyntaxKind::AlwaysLatchBlock;
        };
        for (auto& tree : driver.syntaxTrees) {
            auto& alloc670 = tree->allocator();
            syntax::ModuleDeclarationSyntax* curMod670 = nullptr;
            std::function<void(syntax::SyntaxNode&,
                               std::vector<std::pair<syntax::MemberSyntax*,
                                                     syntax::BlockStatementSyntax*>>&)>
                pull670 = [&](syntax::SyntaxNode& n,
                              std::vector<std::pair<syntax::MemberSyntax*,
                                                    syntax::BlockStatementSyntax*>>& out) {
                    if (n.kind == SyntaxKind::SequentialBlockStatement ||
                        n.kind == SyntaxKind::ParallelBlockStatement) {
                        auto& b = n.as<syntax::BlockStatementSyntax>();
                        std::vector<syntax::SyntaxNode*> keep;
                        bool any = false;
                        for (auto* it : b.items) {
                            if (it && it->kind == SyntaxKind::PackageImportDeclaration) {
                                out.push_back({&it->as<syntax::MemberSyntax>(), &b});
                                any = true;
                            }
                            else
                                keep.push_back(it);
                        }
                        if (any) {
                            modBlk670v[curMod670].push_back(undoBlk670.size());
                            undoBlk670.push_back({&b, b.items});
                            b.items = syntax::SyntaxList<syntax::SyntaxNode>(alloc670, keep);
                        }
                    }
                    for (size_t k = 0; k < n.getChildCount(); k++)
                        if (auto* cn = n.childNode(k))
                            pull670(*cn, out);
                };
            std::function<void(syntax::SyntaxNode&)> walk670 = [&](syntax::SyntaxNode& n) {
                if (n.kind == SyntaxKind::ModuleDeclaration ||
                    n.kind == SyntaxKind::InterfaceDeclaration) {
                    auto& md = n.as<syntax::ModuleDeclarationSyntax>();
                    curMod670 = &md;
                    std::vector<syntax::MemberSyntax*> mem;
                    bool moved = false;
                    for (auto* m : md.members) {
                        if (m && isProc670(m->kind)) {
                            std::vector<std::pair<syntax::MemberSyntax*,
                                                  syntax::BlockStatementSyntax*>>
                                imps;
                            pull670(*m, imps);
                            for (auto& [ip, blk] : imps) {
                                ip->parent = &md;
                                mem.push_back(ip);
                                hoist670v[&md].push_back({ip, blk});
                                moved = true;
                                slang_uhdm::lawTrace(670, "§ blockImportOnModule670",
                                                     std::string(ip->toString()));
                            }
                        }
                        mem.push_back(m);
                    }
                    if (moved) {
                        undoMod670.push_back({&md, md.members});
                        md.members = syntax::SyntaxList<syntax::MemberSyntax>(alloc670, mem);
                    }
                    return;
                }
                for (size_t k = 0; k < n.getChildCount(); k++)
                    if (auto* cn = n.childNode(k))
                        walk670(*cn);
            };
            walk670(tree->root());
        }
        auto undoOne670 = [&](syntax::ModuleDeclarationSyntax* md) {
            for (auto& u : undoMod670)
                if (u.first == md)
                    u.first->members = u.second;
            for (size_t bi : modBlk670v[md]) {
                auto& u = undoBlk670[bi];
                u.first->items = u.second;
                for (auto* it : u.first->items)
                    if (it && it->kind == SyntaxKind::PackageImportDeclaration)
                        it->parent = u.first;
            }
        };
        if (!undoMod670.empty()) {
            bool err670 = false;
            std::set<syntax::ModuleDeclarationSyntax*> unsafe670v;
            {
                auto trial670 = driver.createCompilation();
                for (auto& dg : trial670->getAllDiagnostics())
                    if (driver.diagEngine.getSeverity(dg.code, dg.location) >=
                        DiagnosticSeverity::Error) {
                        err670 = true;
                        break;
                    }
                // § blockImportNoRebind670v (v11u670, R11V670_BLKIMPORTSAFE_OFF)
                // — the move must not change what any name outside the
                // block means: Surelog lists the import on the module but
                // binds every name by the source's own scopes (lc670 b01:
                // golden binds `assign a = P;` at module scope to the
                // compilation unit's `P` while it lists pk's `P` on the
                // module; b06 the same with a unit function `f` and `pk::f`).
                // A module keeps its source when any identifier of a module,
                // an interface, a program or a bind directive (outside
                // import declarations and outside the right part of a
                // scoped name) names something one of its moved imports makes visible (a
                // wildcard: a name the package declares; an explicit
                // import: the imported name), unless the identifier stands
                // in a block that itself imported that name from the same
                // package (there both forms bind it to the package's
                // member).  A package with an export declaration keeps the
                // source too (its visible names are not its own members).
                // Pairs tools/probe/v11u670repro/cases/BS.
                if (!err670 && slang_uhdm::fixOn(670, "R11V670_BLKIMPORTSAFE_OFF")) {
                    std::set<std::string> exporting670v;
                    for (auto& tree : driver.syntaxTrees) {
                        if (tree->root().kind != SyntaxKind::CompilationUnit)
                            continue;
                        for (auto* m0 : tree->root().as<syntax::CompilationUnitSyntax>().members)
                            if (m0 && m0->kind == SyntaxKind::PackageDeclaration) {
                                auto& pd = m0->as<syntax::ModuleDeclarationSyntax>();
                                for (auto* pm : pd.members)
                                    if (pm && (pm->kind == SyntaxKind::PackageExportDeclaration ||
                                               pm->kind == SyntaxKind::PackageExportAllDeclaration))
                                        exporting670v.insert(
                                            std::string(pd.header->name.valueText()));
                            }
                    }
                    // block -> the (package, item) pairs it imported ("*" for a wildcard)
                    std::map<const syntax::SyntaxNode*,
                             std::vector<std::pair<std::string, std::string>>>
                        blkImps670v;
                    for (auto& [md, lst] : hoist670v)
                        for (auto& [ip, blk] : lst)
                            for (auto* it : ip->as<syntax::PackageImportDeclarationSyntax>().items)
                                blkImps670v[blk].push_back(
                                    {std::string(it->package.valueText()),
                                     it->item.kind == parsing::TokenKind::Star
                                         ? std::string("*")
                                         : std::string(it->item.valueText())});
                    // A module's own explicit imports (header or item, not
                    // the moved ones) cover their name in the whole module:
                    // there the name binds to the imported member in both
                    // forms (lc670 b05: `import pk::n_t;` at module scope and
                    // `import pk::n_t;` in a block).
                    std::set<const syntax::SyntaxNode*> moved670v;
                    for (auto& [md, lst] : hoist670v)
                        for (auto& [ip, blk] : lst)
                            moved670v.insert(ip);
                    for (auto& [md, lst] : hoist670v) {
                        auto addExplicit = [&](const syntax::SyntaxNode* d) {
                            if (!d || d->kind != SyntaxKind::PackageImportDeclaration ||
                                moved670v.count(d))
                                return;
                            for (auto* it : d->as<syntax::PackageImportDeclarationSyntax>().items)
                                if (it->item.kind != parsing::TokenKind::Star)
                                    blkImps670v[md].push_back(
                                        {std::string(it->package.valueText()),
                                         std::string(it->item.valueText())});
                        };
                        for (auto* d : md->header->imports)
                            addExplicit(d);
                        for (auto* d : md->members)
                            addExplicit(d);
                    }
                    for (auto& [md, lst] : hoist670v) {
                        // what this module's moved imports make visible
                        struct Vis670 {
                            std::string pkg, item;
                            const ast::PackageSymbol* sym;
                        };
                        std::vector<Vis670> vis;
                        bool bad = false;
                        for (auto& [ip, blk] : lst)
                            for (auto* it : ip->as<syntax::PackageImportDeclarationSyntax>().items) {
                                std::string pk(it->package.valueText());
                                bool star = it->item.kind == parsing::TokenKind::Star;
                                const ast::PackageSymbol* ps = trial670->getPackage(pk);
                                if (!ps || exporting670v.count(pk))
                                    bad = true;
                                vis.push_back({pk, star ? std::string("*")
                                                        : std::string(it->item.valueText()),
                                               ps});
                            }
                        std::vector<std::vector<std::pair<std::string, std::string>>> stack;
                        std::function<void(const syntax::SyntaxNode&)> scan =
                            [&](const syntax::SyntaxNode& n) {
                                if (bad)
                                    return;
                                if (n.kind == SyntaxKind::PackageDeclaration ||
                                    n.kind == SyntaxKind::PackageImportDeclaration)
                                    return;
                                // at the compilation unit only a module, an
                                // interface, a program or a bind directive
                                // can name what a module scope holds
                                if (n.kind == SyntaxKind::CompilationUnit) {
                                    for (auto* m0 :
                                         n.as<syntax::CompilationUnitSyntax>().members)
                                        if (m0 && (m0->kind == SyntaxKind::ModuleDeclaration ||
                                                   m0->kind == SyntaxKind::InterfaceDeclaration ||
                                                   m0->kind == SyntaxKind::ProgramDeclaration ||
                                                   m0->kind == SyntaxKind::BindDirective))
                                            scan(*m0);
                                    return;
                                }
                                // only the left part of `a::b` / `a.b` is looked
                                // up in the scopes an import can reach
                                if (n.kind == SyntaxKind::ScopedName) {
                                    auto& sn = n.as<syntax::ScopedNameSyntax>();
                                    scan(*sn.left);
                                    if (sn.right->kind != SyntaxKind::IdentifierName)
                                        scan(*sn.right);
                                    return;
                                }
                                // the imports that cover a name here: a moved
                                // block's own, the module's explicit ones, and
                                // an import left in a block or generate block
                                std::vector<std::pair<std::string, std::string>> here;
                                if (auto bi = blkImps670v.find(&n); bi != blkImps670v.end())
                                    here = bi->second;
                                auto remain = [&](const syntax::SyntaxNode* d) {
                                    if (!d || d->kind != SyntaxKind::PackageImportDeclaration)
                                        return;
                                    for (auto* it :
                                         d->as<syntax::PackageImportDeclarationSyntax>().items)
                                        here.push_back(
                                            {std::string(it->package.valueText()),
                                             it->item.kind == parsing::TokenKind::Star
                                                 ? std::string("*")
                                                 : std::string(it->item.valueText())});
                                };
                                if (n.kind == SyntaxKind::SequentialBlockStatement ||
                                    n.kind == SyntaxKind::ParallelBlockStatement)
                                    for (auto* it : n.as<syntax::BlockStatementSyntax>().items)
                                        remain(it);
                                if (n.kind == SyntaxKind::GenerateBlock)
                                    for (auto* it : n.as<syntax::GenerateBlockSyntax>().members)
                                        remain(it);
                                bool pushed = !here.empty();
                                if (pushed)
                                    stack.push_back(std::move(here));
                                for (size_t k = 0; k < n.getChildCount() && !bad; k++) {
                                    if (auto* cn = n.childNode(k)) {
                                        scan(*cn);
                                        continue;
                                    }
                                    auto tk = n.childToken(k);
                                    if (tk.kind != parsing::TokenKind::Identifier)
                                        continue;
                                    std::string_view t = tk.valueText();
                                    for (auto& v : vis) {
                                        bool sees = v.item == "*"
                                                        ? (v.sym && v.sym->find(t) != nullptr)
                                                        : v.item == t;
                                        if (!sees)
                                            continue;
                                        bool covered = false;
                                        for (auto& b : stack)
                                            for (auto& [bp, bi] : b)
                                                if (bp == v.pkg && (bi == "*" || bi == t))
                                                    covered = true;
                                        if (!covered) {
                                            bad = true;
                                            slang_uhdm::lawTrace(
                                                670, "§ blockImportNoRebind670v",
                                                "abstain: " + std::string(t) + " from " + v.pkg);
                                            break;
                                        }
                                    }
                                }
                                if (pushed)
                                    stack.pop_back();
                            };
                        for (auto& tree : driver.syntaxTrees)
                            scan(tree->root());
                        if (bad)
                            unsafe670v.insert(md);
                    }
                }
            }
            if (err670) {
                for (auto& u : undoMod670)
                    u.first->members = u.second;
                for (auto& u : undoBlk670) {
                    u.first->items = u.second;
                    for (auto* it : u.first->items)
                        if (it && it->kind == SyntaxKind::PackageImportDeclaration)
                            it->parent = u.first;
                }
                slang_uhdm::lawTrace(670, "§ blockImportOnModule670", "abstain: trial error");
            }
            else
                for (auto* md : unsafe670v)
                    undoOne670(md);
        }
    }
    if (slang_uhdm::lawOn(527, "R11U527_CONTDIMS_OFF")) {
        using syntax::SyntaxKind;
        std::vector<std::pair<syntax::DeclaratorSyntax*,
                              syntax::SyntaxList<syntax::VariableDimensionSyntax>>>
            undo527;
        auto inherited527 = [](const syntax::PortHeaderSyntax& hd) {
            if (hd.kind != SyntaxKind::VariablePortHeader)
                return false;
            auto& h = hd.as<syntax::VariablePortHeaderSyntax>();
            if (h.direction.valid() || h.varKeyword.valid() || h.constKeyword.valid())
                return false;
            if (h.dataType->kind != SyntaxKind::ImplicitType)
                return false;
            auto& it = h.dataType->as<syntax::ImplicitTypeSyntax>();
            return !it.signing.valid() && it.dimensions.empty();
        };
        auto builtin527 = [](const syntax::DataTypeSyntax& dt) {
            switch (dt.kind) {
                case SyntaxKind::ImplicitType:
                case SyntaxKind::LogicType:
                case SyntaxKind::RegType:
                case SyntaxKind::BitType:
                case SyntaxKind::IntType:
                case SyntaxKind::IntegerType:
                case SyntaxKind::ShortIntType:
                case SyntaxKind::LongIntType:
                case SyntaxKind::ByteType:
                    return true;
                default:
                    return false;
            }
        };
        std::function<void(syntax::SyntaxNode&)> walk527 = [&](syntax::SyntaxNode& n) {
            if (n.kind == SyntaxKind::ModuleDeclaration ||
                n.kind == SyntaxKind::InterfaceDeclaration ||
                n.kind == SyntaxKind::ProgramDeclaration) {
                auto& md = n.as<syntax::ModuleDeclarationSyntax>();
                if (md.header && md.header->ports &&
                    md.header->ports->kind == SyntaxKind::AnsiPortList) {
                    syntax::ImplicitAnsiPortSyntax* prev = nullptr;
                    bool ownerOk = false;
                    for (auto* pm : md.header->ports->as<syntax::AnsiPortListSyntax>().ports) {
                        if (!pm || pm->kind != SyntaxKind::ImplicitAnsiPort) {
                            prev = nullptr;
                            ownerOk = false;
                            continue;
                        }
                        auto& ip = pm->as<syntax::ImplicitAnsiPortSyntax>();
                        if (!inherited527(*ip.header)) {
                            const syntax::DataTypeSyntax* dt = nullptr;
                            if (ip.header->kind == SyntaxKind::VariablePortHeader)
                                dt = ip.header->as<syntax::VariablePortHeaderSyntax>().dataType;
                            else if (ip.header->kind == SyntaxKind::NetPortHeader)
                                dt = ip.header->as<syntax::NetPortHeaderSyntax>().dataType;
                            ownerOk = dt && builtin527(*dt);
                            prev = &ip;
                            continue;
                        }
                        if (prev && ownerOk) {
                            auto& d = *ip.declarator;
                            auto& pd = *prev->declarator;
                            if (!d.dimensions.empty() || !pd.dimensions.empty()) {
                                undo527.push_back({&d, d.dimensions});
                                d.dimensions = pd.dimensions;
                                slang_uhdm::lawTrace(527, "ansiContPortPrevUnpacked527",
                                                     std::string(d.name.valueText()));
                            }
                        }
                        prev = &ip;
                    }
                }
            }
            for (size_t k = 0; k < n.getChildCount(); k++)
                if (auto* cn = n.childNode(k))
                    walk527(*cn);
        };
        for (auto& tree : driver.syntaxTrees)
            walk527(tree->root());
        // The rewrite must not turn an accepted design into a rejected one
        // (`b[1][0]` on a port that lost its dimension, an unpacked actual
        // bound to it: CU c08, c12): a trial elaboration with any error puts
        // every declarator back.
        auto hasErr527 = [&]() {
            auto trial527 = driver.createCompilation();
            for (auto& dg : trial527->getAllDiagnostics())
                if (driver.diagEngine.getSeverity(dg.code, dg.location) >=
                    DiagnosticSeverity::Error)
                    return true;
            return false;
        };
        // (v11u527, R11V527_PRIERR_OFF) Nor may it turn a rejected design
        // into an accepted one: slang rejects `input logic [7:0] a, b [3:0]`
        // bound to a scalar actual (`.b(z)`: value of type 'logic[7:0]'
        // cannot be assigned to type 'logic[7:0]$[3:0]'), and without the
        // dimension it would compile; slang-uhdm accepts what slang accepts
        // (tools/probe/v11u527repro CA a03, a13, a14, a17, a18, a23).  The
        // design as written is compiled first; with any error every
        // declarator keeps its own dimensions and the rejection stands.
        bool priErr527 = false;
        if (!undo527.empty() && slang_uhdm::fixOn(527, "R11V527_PRIERR_OFF")) {
            std::vector<syntax::SyntaxList<syntax::VariableDimensionSyntax>> redo527;
            for (auto& [d, dims] : undo527) {
                redo527.push_back(d->dimensions);
                d->dimensions = dims;
            }
            priErr527 = hasErr527();
            if (priErr527)
                slang_uhdm::lawTrace(527, "ansiContPortPrevUnpacked527",
                                     "abstain-prierror");
            else
                for (size_t k = 0; k < undo527.size(); k++)
                    undo527[k].first->dimensions = redo527[k];
        }
        if (!undo527.empty() && !priErr527) {
            bool err527 = hasErr527();
            if (err527) {
                for (auto& [d, dims] : undo527)
                    d->dimensions = dims;
                slang_uhdm::lawTrace(527, "ansiContPortPrevUnpacked527",
                                     "abstain-error");
            }
        }
    }

    // § specparamIsLocalparam562 (r11u562, R11U562_SPECPARAM_OFF) — A
    // SPECPARAM IS A LOCALPARAM, LISTED WHERE IT IS DECLARED, ITS TYPE SPAN
    // THE ASSIGNMENT LIST.  Surelog v1.92 (commit 36d9a5bcbe) compiles
    // `specparam` in a module body or in a specify block exactly as a
    // localparam: CompileModule::collectModuleObjects_
    // (third_party/Surelog/src/DesignCompile/CompileModule.cpp:1119-1137, the
    // DEFINITION pass, in tree order) hands the declaration's
    // List_of_specparam_assignments to compileParameterDeclaration with
    // localParam=true, isLocalParamDecl (DesignElaboration.cpp:90-91) keeps it
    // local in the elaborated instance, and a single-expression mintypmax
    // value is that expression (CompileExpression.cpp:2155-2163).  Because
    // the node handed over is the LIST, not the declaration, the implicit
    // typespec spans the assignment list (`d = 1, e = 2`), not
    // `localparam d = 1, e = 2`; the declaration's packed dimension
    // (`specparam [3:0] w = 8'h1`) is a sibling of the list and is never
    // read, so the typespec is the one of an unranged localparam (its range
    // comes from the literal).  Measured on a v1.92 golden grid
    // (tools/probe/r11u562repro, grid S): every cell's golden equals the
    // golden of the same text with `localparam` written at the list's
    // column, except that typespec span.  So the parse tree is rewritten
    // before slang elaborates it: each specparam declaration becomes a
    // localparam declaration whose keyword sits at the first declarator, with
    // no packed dimension; one inside a specify block moves out of it, to the
    // module body just before that block (its tree-order place).  On v1.88
    // nothing of a specparam was written, and the emitters' SymbolKind::
    // Specparam branches transcribe that; on this matrix a converted
    // specparam reaches them as a Parameter instead, and they still serve
    // the abstained ones.  Abstains: a
    // pulse-control declarator `PATHPULSE$ = (r, e)` (Surelog v1.92 rejects
    // the two-value form with a syntax error), and the whole rewrite when the
    // design as written has an error (slang rejects a specparam in a
    // parameter value; a localparam would be accepted) or the rewritten one
    // does.
    if (slang_uhdm::lawOn(562, "R11U562_SPECPARAM_OFF")) {
        using syntax::SyntaxKind;
        // Every member list replaced, with its old value, and every value
        // expression re-parented, with its old parent: the undo.
        std::vector<std::pair<syntax::SyntaxList<syntax::MemberSyntax>*,
                              syntax::SyntaxList<syntax::MemberSyntax>>>
            undoList562;
        std::vector<std::pair<syntax::ExpressionSyntax*, syntax::SyntaxNode*>> undoParent562;
        auto convertible562 = [](const syntax::SpecparamDeclarationSyntax& sp) {
            if (sp.declarators.empty())
                return false;
            for (auto* d : sp.declarators)
                if (!d || d->openParen.valid() || d->comma.valid() || d->value2 ||
                    !d->value1)
                    return false;
            return true;
        };
        auto convert562 = [&](BumpAllocator& alloc, syntax::SpecparamDeclarationSyntax& sp)
            -> syntax::MemberSyntax* {
            auto at = sp.declarators[0]->name.location();
            parsing::Token kw(alloc, parsing::TokenKind::LocalParamKeyword, sp.keyword.trivia(),
                              "localparam", at);
            auto* ty = alloc.emplace<syntax::ImplicitTypeSyntax>(
                sp.type->signing, syntax::SyntaxList<syntax::VariableDimensionSyntax>(nullptr),
                sp.type->placeholder);
            std::vector<syntax::TokenOrSyntax> elems;
            for (size_t i = 0, n = sp.declarators.getChildCount(); i < n; i++) {
                auto ch = sp.declarators.getChild(i);
                if (ch.isToken()) {
                    elems.push_back(ch.token());
                    continue;
                }
                auto& sd = ch.node()->as<syntax::SpecparamDeclaratorSyntax>();
                undoParent562.push_back({sd.value1, sd.value1->parent});
                auto* eq = alloc.emplace<syntax::EqualsValueClauseSyntax>(sd.equals, *sd.value1);
                auto* dc = alloc.emplace<syntax::DeclaratorSyntax>(
                    sd.name, syntax::SyntaxList<syntax::VariableDimensionSyntax>(nullptr), eq);
                elems.push_back(dc);
                slang_uhdm::lawTrace(562, "specparamIsLocalparam562",
                                     std::string(sd.name.valueText()));
            }
            syntax::SeparatedSyntaxList<syntax::DeclaratorSyntax> decls(alloc, elems);
            auto* pd = alloc.emplace<syntax::ParameterDeclarationSyntax>(kw, *ty, decls);
            return alloc.emplace<syntax::ParameterDeclarationStatementSyntax>(sp.attributes, *pd,
                                                                             sp.semi);
        };
        std::function<void(BumpAllocator&, syntax::SyntaxNode&)> walk562 =
            [&](BumpAllocator& alloc, syntax::SyntaxNode& n) {
                if (n.kind == SyntaxKind::ModuleDeclaration) {
                    auto& md = n.as<syntax::ModuleDeclarationSyntax>();
                    std::vector<syntax::MemberSyntax*> out;
                    bool changed = false;
                    for (auto* mem : md.members) {
                        if (mem->kind == SyntaxKind::SpecparamDeclaration &&
                            convertible562(mem->as<syntax::SpecparamDeclarationSyntax>())) {
                            auto* nm = convert562(alloc,
                                                  mem->as<syntax::SpecparamDeclarationSyntax>());
                            nm->parent = &md;
                            out.push_back(nm);
                            changed = true;
                            continue;
                        }
                        if (mem->kind == SyntaxKind::SpecifyBlock) {
                            auto& sb = mem->as<syntax::SpecifyBlockSyntax>();
                            std::vector<syntax::MemberSyntax*> keep;
                            bool moved = false;
                            for (auto* it : sb.items) {
                                if (it->kind == SyntaxKind::SpecparamDeclaration &&
                                    convertible562(it->as<syntax::SpecparamDeclarationSyntax>())) {
                                    auto* nm = convert562(
                                        alloc, it->as<syntax::SpecparamDeclarationSyntax>());
                                    nm->parent = &md;
                                    out.push_back(nm);
                                    moved = true;
                                    continue;
                                }
                                keep.push_back(it);
                            }
                            if (moved) {
                                undoList562.push_back({&sb.items, sb.items});
                                sb.items = syntax::SyntaxList<syntax::MemberSyntax>(alloc, keep);
                                changed = true;
                            }
                        }
                        out.push_back(mem);
                        walk562(alloc, *mem);
                    }
                    if (changed) {
                        undoList562.push_back({&md.members, md.members});
                        md.members = syntax::SyntaxList<syntax::MemberSyntax>(alloc, out);
                    }
                    return;
                }
                for (size_t k = 0; k < n.getChildCount(); k++)
                    if (auto* cn = n.childNode(k))
                        walk562(alloc, *cn);
            };
        // The design as written must compile without error, and so must the
        // rewritten one; otherwise every list is put back.
        auto hasErr562 = [&]() {
            auto trial562 = driver.createCompilation();
            for (auto& dg : trial562->getAllDiagnostics())
                if (driver.diagEngine.getSeverity(dg.code, dg.location) >=
                    DiagnosticSeverity::Error)
                    return true;
            return false;
        };
        bool any562 = false;
        for (auto& tree : driver.syntaxTrees) {
            size_t before = undoList562.size();
            walk562(tree->allocator(), tree->root());
            any562 = any562 || undoList562.size() != before;
        }
        if (any562) {
            // Put back, judge the design as written, then rewrite again.
            std::vector<syntax::SyntaxList<syntax::MemberSyntax>> redo562;
            for (auto& [l, old] : undoList562) {
                redo562.push_back(*l);
            }
            for (size_t k = undoList562.size(); k-- > 0;)
                *undoList562[k].first = undoList562[k].second;
            std::vector<syntax::SyntaxNode*> newParent562;
            for (auto& [e, p] : undoParent562) {
                newParent562.push_back(e->parent);
                e->parent = p;
            }
            bool priErr562 = hasErr562();
            if (priErr562) {
                slang_uhdm::lawTrace(562, "specparamIsLocalparam562", "abstain-prierror");
            }
            else {
                for (size_t k = 0; k < undoList562.size(); k++)
                    *undoList562[k].first = redo562[k];
                for (size_t k = 0; k < undoParent562.size(); k++)
                    undoParent562[k].first->parent = newParent562[k];
                if (hasErr562()) {
                    for (size_t k = undoList562.size(); k-- > 0;)
                        *undoList562[k].first = undoList562[k].second;
                    for (auto& [e, p] : undoParent562)
                        e->parent = p;
                    slang_uhdm::lawTrace(562, "specparamIsLocalparam562", "abstain-error");
                }
            }
        }
    }

    // § primFormInstNotTop864 (r11u864, R11U864_PRIMTOP_OFF;
    // tests/probe/r11u864repro/cases/T) — A MODULE AN INSTANTIATION NAMES IS
    // NO TOP, WHATEVER FORM THE INSTANTIATION TAKES.  Surelog's top list is
    // every module no instantiation names; `a #66 u(...)` (a bare parameter
    // value, accepted under --allow-bare-value-param-assigment) is parsed by
    // slang as a PRIMITIVE instantiation, which its top detection
    // (Compilation.cpp, globalInstantiations: HierarchyInstantiation syntax
    // only) does not count, so slang elaborates `a` both under its parent and
    // as a second top, and the design took its name from it (golden T/t01
    // one top `work@b` against the parenthesized `a #(66) u(...)` of T/t02,
    // which slang already counts).  The fix is made once, where the design's
    // top list is made: when the operator gave no --top, slang's own top list
    // without the modules a primitive-form instantiation names becomes the
    // --top list (a trial compilation reads slang's list; the rest of it, its
    // order and its uninstantiated modules, are slang's).
    if (driver.options.topModules.empty() && !primInst864.empty() &&
        slang_uhdm::lawOn(864, "R11U864_PRIMTOP_OFF")) {
        bool named864 = false;
        for (auto& n : primInst864)
            if (declaredMods864.count(n) && !instantiated.count(n))
                named864 = true;
        if (named864) {
            auto trial864 = driver.createCompilation();
            std::vector<std::string> tops864;
            bool drop864 = false;
            for (auto* ti : trial864->getRoot().topInstances) {
                std::string dn864(ti->getDefinition().name);
                if (primInst864.count(dn864)) {
                    drop864 = true;
                    slang_uhdm::lawTrace(864, "§ primFormInstNotTop864", "drop " + dn864);
                    continue;
                }
                tops864.push_back(std::string(ti->name));
            }
            if (drop864 && !tops864.empty()) {
                driver.options.topModules = tops864;
                // § primTopNotOperatorTop864v (v11u864): the list is ours,
                // Surelog was given none (B/b27 against b26).
                slang_uhdm::primTopSynth864v() = true;
            }
        }
    }

    auto compilation = driver.createCompilation();

    // § std2023Default833 — THE LANGUAGE VERSION SURELOG READS: 1800-2017,
    // AND THE 1800-2023 CONSTRUCTS IT READS WHERE 2017 HAS NONE.
    //
    // Measured on a golden grid (tools/probe/r11u833repro/README.md): Surelog
    // v2.3 writes a clean database for three constructs slang guards behind
    // `--std=1800-2023` (a `union soft`, an `inside` range with `+/-`, the
    // array method `map`; the suite tests Sv2023SoftUnionTolerance,
    // lrm_soft_union, lrm_inside_tolerance, lrm_array_map), rejects the other
    // guarded ones it was given (a triple-quoted string, an `ifdef`
    // expression, `: final`, a `default` argument, `ref static`, a type
    // parameter restriction), and keeps reading two 1800-2017 forms slang's
    // 1800-2023 reading rejects (`class automatic`, a `timescale inside a
    // module: PP0129 warning; the suite's TimescaleInModule) and the 1800-2017
    // value of an unsized literal wider than 32 bits (slang's 1800-2023
    // reading widens it and moves the database away from golden). So the
    // reading stays 1800-2017, and only a run that 1800-2017 rejects with
    // `WrongLanguageVersion` (a 2023 construct, an error: such a run writes
    // nothing) reads the sources again at 1800-2023: the process re-executes
    // itself with `--std=1800-2023` before it prints anything. A `--std` of
    // the user's own decides alone. Every run 1800-2017 accepts is untouched,
    // byte for byte. Switch R11U833_STD2023_OFF: the 1800-2017 rejection.
    if (!driver.options.languageVersion.has_value() &&
        slang_uhdm::lawOn(833, "R11U833_STD2023_OFF")) {
        bool wrongVersion = false;
        for (auto& d : compilation->getAllDiagnostics())
            if (d.code == diag::WrongLanguageVersion) {
                wrongVersion = true;
                break;
            }
        if (wrongVersion) {
            static char std2023[] = "--std=1800-2023";
            std::vector<char*> args(argv, argv + argc);
            args.push_back(std2023);
            args.push_back(nullptr);
            slang_uhdm::lawTrace(833, "§ std2023Default833", "re-read at 1800-2023");
            fflush(nullptr);
            execv("/proc/self/exe", args.data());
            execvp(argv[0], args.data());
            // neither exec ran: the 1800-2017 reading reports below
        }
    }

    driver.reportCompilation(*compilation, /* quiet */ true);
    ok &= driver.reportDiagnostics(/* quiet */ true);
    slang_uhdm::slangVerdict853() = true;  // § slangExceptionCrash853
    const bool clean848 = ok;  // § toolFailureExit848: no error of slang's
    if (!ok && !bindInstRanges.empty()) {
        // Surelog accepts an unresolvable hierarchical name in a bind's port
        // connections leniently -- it emits an unresolved hier_path and keeps
        // going -- where slang hard-errors (mriscv_bind_sva
        // .cpu0_rs1i(mriscvcore_inst0.DECODE_INSTR_inst.rs1i): the instance is
        // really named DECO_INSTR_inst, so the path cannot resolve).
        //
        // Deliberately narrow, so this cannot mask a real rejection: it fires
        // only when EVERY error in the compilation is that ONE diagnostic
        // (CouldNotResolveHierarchicalPath) AND every one of them is located
        // inside a bind directive's instantiation. Any other error code, or the
        // same code anywhere outside a bind, still rejects.
        bool excusable = false;
        for (auto& diag : compilation->getAllDiagnostics()) {
            if (driver.diagEngine.getSeverity(diag.code, diag.location) <
                DiagnosticSeverity::Error)
                continue;
            bool inBindInst = false;
            if (diag.code == diag::CouldNotResolveHierarchicalPath)
                for (auto& br : bindInstRanges)
                    if (diag.location.buffer() == br.start().buffer() &&
                        diag.location >= br.start() &&
                        diag.location <= br.end()) {
                        inBindInst = true;
                        break;
                    }
            if (!inBindInst) {
                excusable = false;
                break;
            }
            excusable = true;
        }
        ok = excusable;
    }
    if (!ok)
        return 3;
    slang_uhdm::cleanCompile848() = clean848;
    slang_uhdm::nameComp848v() = compilation.get();  // § parseNameCheck848v

    UHDM::Serializer serializer;
    // § saveCollectsUnreached669 — Surelog saves through UHDM's
    // Serializer::Save with the garbage collection on (CommandLineParser
    // m_gc(true); UhdmWriter passes it to SetGCEnabled; only -nogc turns it
    // off, and no corpus test passes it): before the write, every object a
    // UhdmListener walk from the designs does not reach is erased. So golden
    // holds no such object, folded or elaborated, while the elaborator and
    // the compile leave some behind in both tools (Surelog with -nogc on the
    // case gc/c01: 190 of 419 objects elaborated, 49 of 203 folded). The same
    // collection runs here. The walk visits the parent of every object it
    // reaches, so nothing kept refers to an erased object. Neither comparator
    // reads an unreached object, so no verdict moves: measured on 228 cells
    // in both modes (tools/probe/r11u669repro/README.md) and by the full
    // gate. Before this law the collection was off (a choice of the
    // first passes) and each pass removed its own leftovers by hand.
    // `--nogc` turns the collection off as Surelog's -nogc does (`--gc`, the
    // default, is accepted for Surelog's other spelling and changes nothing).
    serializer.SetGCEnabled(slang_uhdm::lawOn(669, "R11U669_SAVEGC_OFF") && noGc != true);
    slang_uhdm::UhdmExporter exporter(*compilation, serializer);
    if (emitBuiltins)
        exporter.enableBuiltins(builtinPath);
    if (!syntheticTops.empty())
        exporter.setSyntheticTops(syntheticTops);
    if (!paramSubstitution)
        exporter.setNoParamSubst();
    if (!driver.options.singleUnit.value_or(false))
        exporter.setFileUnit552();
    if (!letExprSubstitution)
        exporter.setNoLetSubst();
    if (!cliParams.empty())
        exporter.setCmdLineParams(cliParams);
    if (!bbMods.empty() || !bbInsts.empty())
        exporter.setBlackBoxes(std::set<std::string>(bbMods.begin(), bbMods.end()),
                               std::set<std::string>(bbInsts.begin(), bbInsts.end()));
    // § genCaPatKeepTagDefView121 (r10earl121) — the emitter has to know which
    // of the two views it is writing, because ONE of the flattens it models is
    // performed by `UHDM::ElaboratorListener` (`cont_assign::DeepClone`) and
    // not by Surelog's writer.  The test is the SAME `elabUhdm == true` that
    // gates the `ElaboratorContext` run below, so the flag can never disagree
    // with whether that listener actually runs.
    if (elabUhdm == true)
        exporter.setElabUhdmView121();
    UHDM::design* design = exporter.exportDesign();
    escPathNames848(serializer);  // § escapedPathNames848, before the elaborator
    // § ovPat2DBindsParamTs729 — the override tree of a parameter with two or
    // more unpacked dimensions binds the elaborated parameter's own array
    // typespec, which the exporter's deferred drains mint after the tree.
    for (auto& [rt729, pa729] : slang_uhdm::ovPat2DTs729())
        if (auto* l729 = pa729 ? pa729->Lhs() : nullptr;
            l729 && l729->UhdmType() == UHDM::uhdmparameter)
            if (auto* prt729 = ((const UHDM::parameter*)l729)->Typespec())
                if (auto* a729 = prt729->Actual_typespec())
                    rt729->Actual_typespec(const_cast<UHDM::typespec*>(a729));
    slang_uhdm::ovPat2DTs729().clear();

    // § genCaCastFoldDefaultView119 (r10earl119) — the DEFAULT-view half of
    // § genCaCastFoldAdjustSize106.  Surelog folds and `adjustSize`s a
    // bound-Lhs gen-scope cast Rhs inside `UhdmWriter::writeCont_assign`, the
    // INSTANCE-tree writer, which is not conditioned on `-elabuhdm` at all --
    // measured on r10earl106's four arms built twice by the real Surelog:
    // golden's default and elaborated views hold the SAME constant on every
    // bound-Lhs cell and differ only where the bind FAILS.  Our own fold is
    // `UHDM::UhdmAdjuster`'s, which runs only below, so without this the
    // default view keeps the unfolded `vpiCastOp` operation (the
    // Earlgrey_0_1/default head at padctrl.sv:39:24).  Placed HERE, and
    // guarded so that it and `applyCaCastAdjust106` are MUTUALLY EXCLUSIVE:
    // one law, one application, whichever view is being written.
    if (elabUhdm != true)
        exporter.applyCaCastFoldDef119(design);

    // Post-export UHDM passes, in the order Surelog's UhdmWriter runs them:
    // the elaborator and the adjuster (-elabuhdm), UhdmLint (always), then
    // SynthSubset (-synth), then Save (UhdmWriter.cpp:5334-5377 at v1.88).
    //
    // § lintEnumParamTs508 (r11u508, the v1.88 sv-tests head of 355
    // generated/basejump rows: `ref_typespec` under an `operation`, golden
    // only) — Surelog runs UhdmLint unconditionally after the elaborated
    // model is built (UhdmWriter.cpp:5341-5342).  Up to v1.87 the lint was
    // read-only and was deliberately not run here.  At v1.88 it is not:
    // UhdmLint::leaveEnum_typespec (UHDM templates/UhdmLint.cpp:214-232)
    // sizes every enum's base typespec with ExprEval::size, inst = the
    // enum's vpiInstance (else its parent).  Reducing each range bound
    // reaches ExprEval::getValue (templates/ExprEval.cpp:324), which walks
    // inst and its parents' param_assigns.  When the matching param_assign's
    // Rhs is an `operation` without a typespec and its Lhs parameter has a
    // typespec, getValue gives the operation, IN PLACE, a new location-less
    // ref_typespec to the parameter's typespec (ExprEval.cpp:383-399, UHDM
    // 99071e8 "fold pattern values against declared geometry", the companion
    // of Surelog 4764cf8ffb).  It then reduces that Rhs with the same inst,
    // so every typed parameter the reduction reaches is stamped (`c = b * 2`,
    // `b = a + 1`: both).  Only the definition views keep an operation Rhs:
    // packages, modules, interfaces and classes (tools/probe/r11u508repro/
    // cases/PT).  An enum reading `p::b` resolves in the top package, whose
    // Rhs is folded; an enum in a generate scope resolves in the elaborated
    // instance; an untyped parameter has no typespec: none is stamped.  The
    // lint is run here as Surelog runs it, so its reach is ExprEval's own.
    // CompileHelper::getObject (CompileExpression.cpp:346-377), which stamps
    // the same way, is not reached by any grid cell (gdb on p07 p16 p27 p30 p35 p45: no call).
    // Lint diagnostics are not printed (Surelog logs them; no byte of the
    // database depends on them).  Switch R11U508_LINT_OFF.
    auto runLint508 = [&]() {
        if (!slang_uhdm::lawOn(508, "R11U508_LINT_OFF"))
            return;
        std::vector<vpiHandle> lintDesigns{
            reinterpret_cast<vpiHandle>(new uhdm_handle(UHDM::uhdmdesign, design))};
        // Trace only: the param_assigns whose operation Rhs has no typespec
        // before the lint, reported after it when the lint stamped one.
        std::vector<UHDM::param_assign*> untyped508;
        if (slang_uhdm::lawTraceOn(508))
            for (auto& kv : serializer.AllObjects())
                if (kv.first && kv.first->UhdmType() == UHDM::uhdmparam_assign) {
                    auto* pa = (UHDM::param_assign*)kv.first;
                    if (pa->Rhs() && pa->Rhs()->UhdmType() == UHDM::uhdmoperation &&
                        !((UHDM::operation*)pa->Rhs())->Typespec())
                        untyped508.push_back(pa);
                }
        UHDM::ErrorHandler saved508 = serializer.GetErrorHandler();
        serializer.SetErrorHandler(
            [](UHDM::ErrorType, const std::string&, const UHDM::any*, const UHDM::any*) {});
        {
            UHDM::UhdmLint linter(&serializer, design);
            linter.listenDesigns(lintDesigns);
        }
        serializer.SetErrorHandler(saved508);
        for (auto* pa : untyped508)
            if (((UHDM::operation*)pa->Rhs())->Typespec())
                slang_uhdm::lawTrace(508, "§ lintEnumParamTs508",
                                     std::string(pa->Lhs() ? pa->Lhs()->VpiName() : "?") +
                                         " " + std::string(pa->VpiFile()) + ":" +
                                         std::to_string(pa->VpiLineNo()));
    };

    if (elabUhdm == true || synthSubset) {
        std::vector<vpiHandle> designs{
            reinterpret_cast<vpiHandle>(new uhdm_handle(UHDM::uhdmdesign, design))};

        if (elabUhdm == true) {
            // UHDM elaborates its own model, then UhdmAdjuster rewrites the
            // elaborated tree. uniquifyTypespec(false) is Surelog's non-default
            // choice (the listener defaults it to true).
            // § elabCloneFullNameUnstored137 — before the listener clones
            // (law and decode at the function).
            elabCloneFullNameUnstored137(design, serializer);
            // § castPatIndexCloneCollected639v (v11u639, R11V639_IDXGC_OFF)
            // -- the elaborator's bit_select clone reduces the select's index
            // to bind the selected element (UHDM classes.py, bit_select
            // DeepCopy: `eval.reduceExpr(VpiIndex(), ...)`); a cast written
            // over a typed pattern in that index (§ castPatternUnderCastOp639)
            // reaches ExprEval's vpiCastOp arm, which folds the pattern
            // against its typespec (foldPatternToConstant) and, when the cast
            // reduces, mints its result too.  The value only names the bound
            // element; what was minted is attached nowhere.  Surelog saves
            // with its garbage collection on (CommandLineParser m_gc(true)),
            // which drops it; this exporter saves without it.  So when such a
            // cast exists, what the elaborator created and attached nowhere,
            // with what hangs below it, leaves the serializer (golden v11u639
            // V v26, I i01 i03 i04 struct, i05 int keyed, i06 vector
            // positional, elaborated: no `constant ^-`).  Every other design
            // keeps the base's bytes.
            std::unordered_set<const UHDM::any*> preIdx639v;
            bool idxGc639v = false;
            if (slang_uhdm::lawOn(639, "R11U639_CASTPAT_OFF") &&
                slang_uhdm::fixOn(639, "R11V639_IDXGC_OFF")) {
                serializer.ForEachObject(UHDM::uhdmoperation, [&](UHDM::BaseClass* k) {
                    if (idxGc639v)
                        return;
                    auto* c = (UHDM::operation*)k;
                    if (c->VpiOpType() != vpiCastOp || !c->Operands() ||
                        c->Operands()->size() != 1 || !c->Typespec())
                        return;
                    auto* p = c->Operands()->at(0);
                    if (!p || p->UhdmType() != UHDM::uhdmoperation)
                        return;
                    const int pt = ((UHDM::operation*)p)->VpiOpType();
                    if (pt != vpiAssignmentPatternOp && pt != vpiConcatOp)
                        return;
                    const UHDM::any* below = c;
                    const UHDM::any* up = c->VpiParent();
                    for (int d = 0; up && d < 16; d++) {
                        if (up->UhdmType() == UHDM::uhdmbit_select) {
                            if (((const UHDM::bit_select*)up)->VpiIndex() == below)
                                idxGc639v = true;
                            return;
                        }
                        if (up->UhdmType() != UHDM::uhdmoperation)
                            return;
                        below = up;
                        up = up->VpiParent();
                    }
                });
                if (idxGc639v)
                    for (auto& kv : serializer.AllObjects())
                        preIdx639v.insert((const UHDM::any*)kv.first);
            }
            // § pvTpListGc641v (v11u641, R11V641_TPLISTGC_OFF) -- a port view
            // lists the DEFINITION's type_parameter objects
            // (§ ifcPortViewTypeParamList641).  When such a view sits in a
            // generate scope (an interface or child instantiated under
            // `for` / `if` generate), the elaborator's clone of that scope
            // reaches the shared object once per copy and re-points its
            // vpiTypespec to a fresh ref_typespec each time; the earlier
            // ones stay below the type_parameter, attached nowhere.  Surelog
            // saves with its garbage collection on (CommandLineParser
            // m_gc(true)), which drops them; golden holds none
            // (tests/probe/v11u641repro/cases/B b_genloop, the landing check's
            // n11_child_in_genif_default_bit, elaborated).  So the
            // ref_typespecs below a listed object that the design no longer
            // reaches after the elaborator leave the serializer.  Nothing else is touched.
            const bool gc641v = !slang_uhdm::pvTpListed641v().empty() &&
                                slang_uhdm::lawOn(641, "R11U641_PVTPLIST_OFF") &&
                                slang_uhdm::fixOn(641, "R11V641_TPLISTGC_OFF");
            // § elabHpMidOpIdxSel647 (src/ExprEmit.cpp): the constants
            // before the elaborator, when the law minted an operator index.
            if (!slang_uhdm::hpOpIdx647().empty())
                serializer.ForEachObject(UHDM::uhdmconstant, [&](UHDM::BaseClass* k) {
                    slang_uhdm::hpOpIdxPre647().insert(k);
                });
            // § pkgAliasBitsAdjLeftoverGc657v (aliasBitsLeftoverGc657v,
            // src/TypeEmit.cpp, last before the save): the objects before
            // the elaborator, when § pkgAliasBitsKeeps657 kept a call.
            if (!slang_uhdm::aliasBitsCalls657v().empty() &&
                slang_uhdm::lawOn(657, "R11U657_ALIASBITS_OFF") &&
                slang_uhdm::fixOn(657, "R11V657_ADJGC_OFF")) {
                slang_uhdm::aliasBitsGcArmed657v() = true;
                for (auto& kv : serializer.AllObjects())
                    if (kv.first)
                        slang_uhdm::aliasBitsPre657v().insert((const UHDM::any*)kv.first);
            }
            // § streamSliceRefGc665v (after the adjuster): the objects before
            // the elaborator, when the law bound a slice to an enum constant.
            // (a law reference named as an enum constant: the elaborator binds
            // it, the emitter may not have)
            std::unordered_set<const UHDM::any*> pre665v;
            if (!slang_uhdm::streamSliceRefs665v().empty() &&
                slang_uhdm::lawOn(665, "R11U665_STREAMSLICEVAL_OFF") &&
                slang_uhdm::fixOn(665, "R11V665_STREAMGC_OFF")) {
                std::set<std::string> ecNames665v;
                serializer.ForEachObject(UHDM::uhdmenum_const, [&](UHDM::BaseClass* k) {
                    ecNames665v.insert(std::string(((UHDM::any*)k)->VpiName()));
                });
                bool enumRef665v = false;
                for (auto* o : slang_uhdm::streamSliceRefs665v())
                    if (o && ecNames665v.count(std::string(o->VpiName())))
                        enumRef665v = true;
                if (enumRef665v)
                    for (auto& kv : serializer.AllObjects())
                        if (kv.first)
                            pre665v.insert((const UHDM::any*)kv.first);
            }
            // § clsFormalTpNoStoredFullName698 (r11u698,
            // R11U698_CLSTPFULLNAME_OFF) — a class_defn's own formal type
            // parameter carries no STORED full name in Surelog's database: its
            // name is computed from the parent chain when first read
            // (type_parameter::VpiFullName -> BaseClass::ComputeFullName).  The
            // difference shows only where the elaborator clones it: a
            // class_typespec specialization's param_assign names the formal
            // as its Lhs, and param_assign::DeepCopy clones that Lhs under the
            // param_assign (`*clone = *this` keeps a stored name), so golden's
            // clone reads `work@types::sh_t::T` (computed under its new
            // parent) where ours kept `work@shared::T` (uhdm2rtlil
            // ClassScopedTypedefMember, -elabuhdm).  In the default mode the
            // computed name equals the stored one, so only this mode clears
            // it.  Pair tests/probe/r11u698repro/cases/SA a04 (a
            // specialization: golden's Lhs clone named under sh_t) against
            // a11 (no specialization: no param_assign, nothing cloned).
            if (slang_uhdm::lawOn(698, "R11U698_CLSTPFULLNAME_OFF"))
                serializer.ForEachObject(UHDM::uhdmclass_defn, [&](UHDM::BaseClass* k) {
                    auto* cd698 = (UHDM::class_defn*)k;
                    if (auto* ps698 = cd698->Parameters())
                        for (auto* p698 : *ps698)
                            if (p698 && p698->UhdmType() == UHDM::uhdmtype_parameter &&
                                p698->VpiParent() == cd698)
                                ((UHDM::type_parameter*)p698)->VpiFullName("");
                });
            // § elabPropCycleGuard793 (r11u793, R11U793_ELABCYCLE_OFF; cases
            // tools/probe/r11u793repro/cases/X) — a guard, not a rule of
            // golden.  UHDM's ElaboratorListener::enterVariables
            // (templates/ElaboratorListener.cpp:107-127) hands every
            // param_assign of an in-hierarchy class_var's class_typespec to
            // propagateParamAssign (:34-105).  That function walks class_defn
            // -> extends' class_typespec / variables -> class_var -> its
            // typespec -> class_typespec -> class_defn with no visited set, so
            // a class graph with a cycle (a property typed by the class's own
            // specialization, through a typedef, through a second class or a
            // base class) recurses until the stack overflows.  Our binary died
            // that way under --elabuhdm on v11u769repro D/d16 and on X/x01 x02
            // x03 x05 x07; Surelog dies the same way on each (-elabuhdm,
            // rc 139), so golden has no elaborated view there.  The parse
            // view, which is the same as golden's, is what we keep: the
            // param_assigns of such a class_typespec are hidden from the
            // elaborator and put back on the same object afterwards.  This
            // works because uniquifyTypespec(false) shares the typespec with
            // every clone.  No object we write changes.  The only change is
            // that the walk, which would never end, does not run.  A design
            // without such a cycle keeps the base's bytes.
            std::vector<std::pair<UHDM::class_typespec*, UHDM::VectorOfparam_assign*>>
                hidden793;
            if (slang_uhdm::lawOn(793, "R11U793_ELABCYCLE_OFF")) {
                // 0 unseen, 1 on the walk's path, 2 done without a cycle,
                // 3 done and reaches a cycle; the walk is propagateParamAssign's.
                std::unordered_map<const UHDM::any*, int> st793;
                std::function<bool(const UHDM::any*)> cyc793 =
                    [&](const UHDM::any* t) -> bool {
                    if (!t)
                        return false;
                    const auto k = t->UhdmType();
                    if (k != UHDM::uhdmclass_defn && k != UHDM::uhdmclass_var &&
                        k != UHDM::uhdmclass_typespec)
                        return false;
                    int& s = st793[t];
                    if (s == 1 || s == 3)
                        return true;
                    if (s == 2)
                        return false;
                    s = 1;
                    bool r = false;
                    if (k == UHDM::uhdmclass_defn) {
                        auto* d = (const UHDM::class_defn*)t;
                        if (const UHDM::extends* e = d->Extends())
                            if (const UHDM::ref_typespec* rt = e->Class_typespec())
                                r = cyc793(rt->Actual_typespec<UHDM::class_typespec>());
                        if (auto* vs = d->Variables())
                            for (auto* v : *vs)
                                if (!r)
                                    r = cyc793(v);
                    } else if (k == UHDM::uhdmclass_var) {
                        if (const UHDM::ref_typespec* rt = ((const UHDM::class_var*)t)->Typespec())
                            r = cyc793(rt->Actual_typespec());
                    } else {
                        r = cyc793(((const UHDM::class_typespec*)t)->Class_defn());
                    }
                    st793[t] = r ? 3 : 2;
                    return r;
                };
                // The walk's starts are enterVariables': a class_var that the
                // listener reaches inside the hierarchy.  That is a variable
                // whose nearest enclosing instance is a hierarchy instance
                // (named; the listener's flat test treats an unnamed one as a
                // definition), with no class_defn or package between them.
                auto inHier793 = [](const UHDM::any* v) -> bool {
                    for (const UHDM::any* p = v->VpiParent(); p; p = p->VpiParent()) {
                        switch (p->UhdmType()) {
                            case UHDM::uhdmmodule_inst:
                            case UHDM::uhdminterface_inst:
                            case UHDM::uhdmprogram:
                                return !p->VpiName().empty();
                            case UHDM::uhdmclass_defn:
                            case UHDM::uhdmpackage:
                            case UHDM::uhdmdesign:
                                return false;
                            default:
                                break;
                        }
                    }
                    return false;
                };
                // § elabPropCycleAnyStart831 (r11u831, R11U831_ELABCYCLEANY_OFF;
                // cases tools/probe/r11u831repro/cases/S) — the listener does
                // not reach a class_var by its parent chain only: it enters the
                // actual of every ref_obj it walks (VpiListener::listenRef_obj
                // -> listenAny -> ElaboratorListener::enterAny ->
                // enterVariables), so a CLASS MEMBER read through a
                // hierarchical name (`dut.w`, `m_ap.connect(dut.m_imp)` of the
                // Surelog row Scoreboard) or a subroutine's local read by name
                // is entered while inHierarchy_ is set.  793's start set left
                // those out and the release binary died there (rc 139, the same
                // recursion; Surelog -elabuhdm dies the same way on each, so
                // golden has no elaborated view).  The listener binds those
                // ref_objs itself (their actual is empty here), so the start
                // is taken by name: a class_var is also a start when a ref_obj
                // whose parent chain reaches a module, interface or program
                // carries its name -- a definition's too (its name is empty in
                // allModules; the listener clones its processes into each
                // instance), but not a class's or a package's own subroutine.
                // Not every class_var: a hidden vector is
                // also missing from every class_typespec the listener
                // DeepClones meanwhile (class_typespec::DeepCopy copies
                // Param_assigns), so a cyclic typespec the listener never
                // propagates must keep its vector
                // (tests/probe/r11u271repro/cases/T/t29_uvm_registry: a static
                // member read only inside its own class).
                const bool any831 = slang_uhdm::lawOn(831, "R11U831_ELABCYCLEANY_OFF");
                auto inScope831 = [](const UHDM::any* v) -> bool {
                    for (const UHDM::any* p = v->VpiParent(); p; p = p->VpiParent()) {
                        switch (p->UhdmType()) {
                            case UHDM::uhdmmodule_inst:
                            case UHDM::uhdminterface_inst:
                            case UHDM::uhdmprogram:
                                return true;
                            case UHDM::uhdmclass_defn:
                            case UHDM::uhdmpackage:
                            case UHDM::uhdmdesign:
                                return false;
                            default:
                                break;
                        }
                    }
                    return false;
                };
                // § elabCycleModScope831v (v11u831, R11V831_MODSCOPE_OFF;
                // cases tests/probe/v11u831repro/cases/A a05 a32 a32b a35 and
                // the locals' grid tools/probe/v11u831repro/cases/A) -- the listener
                // enters more class_vars than 793's named-instance variables:
                // VpiListener::listenInstance_ walks a module's class_defns
                // (a member of a class declared in a module, read or not:
                // a05, a32), and the processes and subroutines of a
                // definition are cloned into each instance and walked there
                // (a local of a task, a function, a begin, a named begin, a
                // fork, an always: a01 a03 a18 a25 a26 a30; in an interface
                // a27, in a child instance a28).  None of them carries a
                // ref_obj of its name, so elabPropCycleAnyStart831 missed
                // them and the binary still died (rc 139).  So a class_var
                // is a start, too, when its own parent chain reaches a
                // module, interface or program before a package or the
                // design, class_defns, subroutines and blocks between; and a
                // ref_obj of a method of such a class counts for the name
                // match like one of the module's own (a35).
                const bool mod831v =
                    any831 && slang_uhdm::fixOn(831, "R11V831_MODSCOPE_OFF");
                auto inMod831v = [](const UHDM::any* v) -> bool {
                    for (const UHDM::any* p = v->VpiParent(); p; p = p->VpiParent()) {
                        switch (p->UhdmType()) {
                            case UHDM::uhdmmodule_inst:
                            case UHDM::uhdminterface_inst:
                            case UHDM::uhdmprogram:
                                return true;
                            case UHDM::uhdmpackage:
                            case UHDM::uhdmdesign:
                                return false;
                            default:
                                break;
                        }
                    }
                    return false;
                };
                // § elabCycleMemberPath831v (v11u831, R11V831_MEMBERPATH_OFF;
                // cases tests/probe/v11u831repro/cases/F) -- the name of a
                // plain ref_obj names a declaration of its own scope (a net,
                // a variable, a subroutine's local: f01, f02), not a class
                // member; a class member reached from a module is written
                // as a later element of a hier_path (`dut.w`, `q[0].w`,
                // `dut.w.v`, `dut.m_imp`).  Taking every ref_obj's name hid
                // the param_assigns of a class the listener never enters
                // and changed the elaborated bytes where the base did not
                // die (t29's registry beside a net `me`, f01, or a task's
                // `int me`, f02: Surelog -elabuhdm writes a database there
                // and the base's is STRICT_EQUAL to it; hidden, CMP_FAIL).  With
                // elabCycleModScope831v the plain read of a local (s09) is
                // a start by its own scope.
                const bool path831v =
                    any831 && slang_uhdm::fixOn(831, "R11V831_MEMBERPATH_OFF");
                auto memberElem831v = [](const UHDM::ref_obj* ro) -> bool {
                    const UHDM::any* hp = ro->VpiParent();
                    if (!hp || hp->UhdmType() != UHDM::uhdmhier_path)
                        return false;
                    auto* pe = ((const UHDM::hier_path*)hp)->Path_elems();
                    return pe && !pe->empty() && pe->front() != ro;
                };
                std::set<std::string_view> refName831;
                if (any831)
                    serializer.ForEachObject(UHDM::uhdmref_obj, [&](UHDM::BaseClass* k) {
                        auto* ro = (UHDM::ref_obj*)k;
                        if (!ro->VpiName().empty() &&
                            (mod831v ? inMod831v(ro) : inScope831(ro)) &&
                            (!path831v || memberElem831v(ro)))
                            refName831.insert(ro->VpiName());
                    });
                std::set<UHDM::class_typespec*> seen793;
                serializer.ForEachObject(UHDM::uhdmclass_var, [&](UHDM::BaseClass* k) {
                    auto* cv = (UHDM::class_var*)k;
                    const bool hier793 = inHier793(cv);
                    const bool modv = !hier793 && mod831v && inMod831v(cv);
                    if (!hier793 && !modv && !refName831.count(cv->VpiName()))
                        return;
                    const UHDM::ref_typespec* rt = cv->Typespec();
                    auto* ct = rt ? (UHDM::class_typespec*)rt->Actual_typespec<UHDM::class_typespec>()
                                  : nullptr;
                    if (!ct || !ct->Param_assigns() || ct->Param_assigns()->empty() ||
                        !seen793.insert(ct).second)
                        return;
                    if (cyc793(ct->Class_defn())) {
                        if (hier793)
                            slang_uhdm::lawTrace(793, "§ elabPropCycleGuard793",
                                                 std::string(cv->VpiName()));
                        else if (modv)
                            slang_uhdm::lawTrace(831, "§ elabCycleModScope831v",
                                                 std::string(cv->VpiName()));
                        else
                            slang_uhdm::lawTrace(831, "§ elabPropCycleAnyStart831",
                                                 std::string(cv->VpiName()));
                        hidden793.emplace_back(ct, ct->Param_assigns());
                    }
                });
                for (auto& h : hidden793)
                    h.first->Param_assigns(nullptr);
            }
            UHDM::ElaboratorContext elaboratorContext(&serializer, false, false);
            elaboratorContext.m_elaborator.uniquifyTypespec(false);
            elaboratorContext.m_elaborator.listenDesigns(designs);
            for (auto& h : hidden793)
                h.first->Param_assigns(h.second);
            if (gc641v) {
                struct Reach641v final : public UHDM::UhdmListener {};
                Reach641v reach641v;
                reach641v.listenDesign(design);
                const auto& seen641v = reach641v.getVisited();
                std::vector<UHDM::any*> drop641v;
                serializer.ForEachObject(UHDM::uhdmref_typespec, [&](UHDM::BaseClass* k) {
                    auto* o = (UHDM::any*)k;
                    if (!seen641v.count(o) && o->VpiParent() &&
                        slang_uhdm::pvTpListed641v().count(o->VpiParent()))
                        drop641v.push_back(o);
                });
                for (auto* o : drop641v) {
                    slang_uhdm::lawTrace(641, "§ pvTpListGc641v", "ref_typespec");
                    serializer.Erase(o);
                }
            }
            if (idxGc639v) {
                struct Reach639v final : public UHDM::UhdmListener {};
                Reach639v reach639v;
                reach639v.listenDesign(design);
                const auto& seen639v = reach639v.getVisited();
                std::vector<const UHDM::any*> fresh639v;
                for (auto& kv : serializer.AllObjects()) {
                    auto* o = (const UHDM::any*)kv.first;
                    if (o && !preIdx639v.count(o) && !seen639v.count(o))
                        fresh639v.push_back(o);
                }
                // an unreached new object whose parent chain ends unparented
                // among the unreached new objects
                std::unordered_set<const UHDM::any*> fs639v(fresh639v.begin(), fresh639v.end());
                std::vector<UHDM::any*> drop639v;
                for (auto* o : fresh639v) {
                    const UHDM::any* r = o;
                    while (r->VpiParent() && fs639v.count(r->VpiParent()))
                        r = r->VpiParent();
                    if (!r->VpiParent())
                        drop639v.push_back((UHDM::any*)o);
                }
                for (auto* o : drop639v)
                    slang_uhdm::lawTrace(639, "§ castPatIndexCloneCollected639v",
                                         UHDM::UhdmName(o->UhdmType()));
                for (auto* o : drop639v)
                    serializer.Erase(o);
            }
            // § bareLetLeftoverGc645v (v11u645, R11V645_LETGC_OFF; cases
            // tests/probe/v11u645repro/cases/L l10 l22 a17 a20 to a23 a25
            // a32 a34 a35, AC c01 c08) -- the elaborator clones every
            // reference and operation of an instance's cells and leaves the
            // emitter's originals attached nowhere; a constant it shares, so
            // where § bareLetReadIsName645 writes the reference golden holds
            // in place of the base's folded constant, the original reference
            // (a generate block's cell, a net initializer) or the whole cell
            // the law cloned (an operation over the read) stays behind
            // unreached, an object neither golden (Surelog saves with its
            // garbage collection on) nor the base held.  After the
            // elaborator the law's unreached cells leave the serializer with
            // their unreached content, and the law's unreached references
            // leave their unreached holder (a cont_assign's or an
            // assignment's right side, an operation's operand).  Nothing
            // reached and nothing the law did not write is touched.
            if (!slang_uhdm::bareLetGc645v().empty() &&
                slang_uhdm::lawOn(645, "R11U645_BARELET_OFF") &&
                slang_uhdm::fixOn(645, "R11V645_LETGC_OFF")) {
                struct Reach645v final : public UHDM::UhdmListener {};
                Reach645v reach645v;
                reach645v.listenDesign(design);
                const auto& seen645v = reach645v.getVisited();
                std::unordered_set<const UHDM::any*> live645v;
                for (auto& kv : serializer.AllObjects())
                    if (kv.first)
                        live645v.insert((const UHDM::any*)kv.first);
                std::unordered_set<const UHDM::any*> roots645v, drop645v;
                // the law's unreached cells, and its unreached references
                // whose unreached holder can let go of them
                std::vector<std::pair<UHDM::any*, UHDM::any*>> detach645v;
                for (auto* o : slang_uhdm::bareLetGc645v()) {
                    if (!o || !live645v.count(o) || seen645v.count(o) || roots645v.count(o))
                        continue;
                    if (o->UhdmType() == UHDM::uhdmcont_assign) {
                        roots645v.insert(o);
                        continue;
                    }
                    if (o->UhdmType() != UHDM::uhdmref_obj)
                        continue;
                    auto* h = (UHDM::any*)o->VpiParent();
                    if (!h || seen645v.count(h))
                        continue;
                    bool can = false;
                    if (h->UhdmType() == UHDM::uhdmcont_assign)
                        can = ((UHDM::cont_assign*)h)->Rhs() == o;
                    else if (h->UhdmType() == UHDM::uhdmassignment)
                        can = ((UHDM::assignment*)h)->Rhs() == o;
                    else if (h->UhdmType() == UHDM::uhdmoperation)
                        if (auto* ops = ((UHDM::operation*)h)->Operands())
                            can = std::find(ops->begin(), ops->end(), o) != ops->end();
                    if (can) {
                        roots645v.insert(o);
                        detach645v.push_back({h, o});
                    }
                    else
                        slang_uhdm::lawTrace(645, "§ bareLetLeftoverGc645v",
                                             std::string("kept under ") +
                                                 UHDM::UhdmName(h->UhdmType()));
                }
                // a root's content: the unreached objects whose parent chain
                // reaches it
                if (!roots645v.empty())
                    for (auto* o : live645v) {
                        if (seen645v.count(o))
                            continue;
                        const UHDM::any* r = o;
                        for (int d = 0; r && d < 64; ++d, r = r->VpiParent())
                            if (roots645v.count(r)) {
                                drop645v.insert(o);
                                break;
                            }
                    }
                // a holder that goes too lets go of nothing
                detach645v.erase(std::remove_if(detach645v.begin(), detach645v.end(),
                                                [&](auto& hr) { return drop645v.count(hr.first) > 0; }),
                                 detach645v.end());
                // nothing left behind may name a dropped object as its parent
                bool safe645v = true;
                for (auto* o : live645v)
                    if (!drop645v.count(o) && o->VpiParent() &&
                        drop645v.count(o->VpiParent())) {
                        safe645v = false;
                        slang_uhdm::lawTrace(645, "§ bareLetLeftoverGc645v",
                                             std::string("abstain: child ") +
                                                 UHDM::UhdmName(o->UhdmType()));
                        break;
                    }
                if (safe645v) {
                    for (auto& [h, o] : detach645v) {
                        if (h->UhdmType() == UHDM::uhdmcont_assign)
                            ((UHDM::cont_assign*)h)->Rhs(nullptr);
                        else if (h->UhdmType() == UHDM::uhdmassignment)
                            ((UHDM::assignment*)h)->Rhs(nullptr);
                        else if (auto* ops = ((UHDM::operation*)h)->Operands())
                            ops->erase(std::find(ops->begin(), ops->end(), o));
                    }
                    for (auto* o : drop645v) {
                        slang_uhdm::lawTrace(645, "§ bareLetLeftoverGc645v",
                                             UHDM::UhdmName(o->UhdmType()));
                        serializer.Erase(o);
                    }
                }
            }
            // § defNetTpPatKeepsActual275v (v11u275, law and decode at
            // UhdmExporter's defNetTpDimLastInstPat275).  Switch
            // R11V275_KEEPACTUAL_OFF.
            slang_uhdm::defNetTpPatKeepActual275v();

            // § unsizedInnerSizeDeclines223 (r11u223, pass 219's residue: the
            // elaborated view's rc 139 on `$size` of `int md [4][]` / `int
            // mq [4][$]`) — an array_var whose first unsized dimension is
            // dynamic or a queue behind a fixed one carries no vpiReg element
            // in golden (tools/probe/r11u223repro/cases/C c02, c03, c07), and
            // UHDM's ExprEval::size reads `array_var->Variables()->at(0)`
            // unguarded, so the adjuster's `$size`/`$bits` fold segfaulted
            // (Surelog itself fails on those cases).  For the adjuster's run
            // only, every array_var without an element holds a placeholder
            // element of a kind ExprEval::size does not size (a chandle_var,
            // its default arm: invalidValue), so the fold declines and the
            // call stays; the placeholder lives outside the serializer and is
            // removed right after, so no written byte can come from it.
            // Switch R11U223_SIZEDECLINE_OFF.
            std::vector<UHDM::array_var*> noElem223;
            static UHDM::chandle_var placeholder223;
            static std::vector<UHDM::variables*> phVec223{&placeholder223};
            // § sizeDeclineTsInvalid223v (v11u223, the adversarial verification
            // of r11u223) — ExprEval::size's array_var arm does not size the
            // element variable itself: it sizes `regv->Typespec()`'s actual,
            // so a placeholder with no typespec adds 0 bits WITHOUT setting
            // invalidValue; the `$size` generic handler then multiplies 0 by
            // the array's last range and the adjuster wrote the invented
            // constant `UINT:0` in place of the call (r11u223repro S/s02,
            // v11u219repro S/s01 and s01b: `$size` of `int md [4][]` came
            // out `UINT:0`, sized 8 and location-less by
            // § ndaAdjSizeFoldSized223, where the dimension's size is 4 and
            // Surelog writes no database).  The placeholder now carries a
            // chandle_typespec, a kind ExprEval::size does not size (its
            // default arm sets invalidValue), so
            // updateParentWithReducedExpression returns and the call stays,
            // as the law intends.  Both objects live outside the serializer
            // like the placeholder.  Switch R11V223_SIZEINVALID_OFF
            // (R11V223_OFF drops every v11u223 refinement).
            static UHDM::ref_typespec phRt223v;
            static UHDM::chandle_typespec phTs223v;
            if (slang_uhdm::lawFixOn(223, "R11V223_SIZEINVALID_OFF")) {
                phRt223v.Actual_typespec(&phTs223v);
                placeholder223.Typespec(&phRt223v);
            } else {
                placeholder223.Typespec(nullptr);
            }
            if (slang_uhdm::lawOn(223, "R11U223_SIZEDECLINE_OFF")) {
                for (auto& kv : serializer.AllObjects())
                    if (kv.first && kv.first->UhdmType() == UHDM::uhdmarray_var) {
                        auto* av223 = (UHDM::array_var*)kv.first;
                        if (!av223->Variables()) {
                            noElem223.push_back(av223);
                            av223->Variables(&phVec223);
                        }
                    }
            }
            // § ndaAdjSizeFoldSized223 (r11u223, pass 219's residue: golden's
            // generic-handler `$size` values, v11u219 cases S s04 s08) — a
            // net declaration's whole-initializer `$size` call that
            // § ndaSizeQueryFold216's reach declines is left to the adjuster,
            // whose ExprEval reduce writes golden's VALUE (the generic handler
            // included) but at the call's span with size 64; Surelog's
            // writeCont_assign folds it before writing, and adjustSize masks
            // and sizes it to the net, location-less, parented at the
            // assignment (golden s08 `UINT:2` size 8, no span).  The same
            // shape § ndaSizeQueryFold216 writes itself.  Recorded here after
            // the elaborator (the objects the adjuster sees), applied after
            // the adjuster to the constant that replaced the call.  Switch
            // R11U223_ADJSIZE_OFF.
            struct AdjSz223 {
                UHDM::cont_assign* ca;
                const UHDM::any* call;
                int64_t width;
            };
            std::vector<AdjSz223> adjSz223;
            if (slang_uhdm::lawOn(223, "R11U223_ADJSIZE_OFF")) {
                std::vector<UHDM::cont_assign*> cas223;
                for (auto& kv : serializer.AllObjects())
                    if (kv.first && kv.first->UhdmType() == UHDM::uhdmcont_assign)
                        cas223.push_back((UHDM::cont_assign*)kv.first);
                std::sort(cas223.begin(), cas223.end(),
                          [](const UHDM::cont_assign* a, const UHDM::cont_assign* b) {
                              return a->UhdmId() < b->UhdmId();
                          });
                for (auto* ca : cas223) {
                    if (!ca->VpiNetDeclAssign() || !ca->Rhs() || !ca->Lhs() ||
                        ca->Rhs()->UhdmType() != UHDM::uhdmsys_func_call ||
                        ((const UHDM::sys_func_call*)ca->Rhs())->VpiName() != "$size")
                        continue;
                    const UHDM::any* lhs = ca->Lhs();
                    const UHDM::ref_typespec* lrt = nullptr;
                    if (lhs->UhdmType() == UHDM::uhdmlogic_net)
                        lrt = ((const UHDM::logic_net*)lhs)->Typespec();
                    const UHDM::logic_typespec* lts =
                        lrt ? lrt->Actual_typespec<UHDM::logic_typespec>() : nullptr;
                    if (!lts)
                        continue;
                    int64_t w = 1;
                    bool ok = true;
                    if (auto* rs = lts->Ranges())
                        for (auto* r : *rs) {
                            auto* l = r ? r->Left_expr<UHDM::constant>() : nullptr;
                            auto* rr = r ? r->Right_expr<UHDM::constant>() : nullptr;
                            if (!l || !rr) {
                                ok = false;
                                break;
                            }
                            UHDM::ExprEval ev;
                            bool inv = false;
                            int64_t lv = ev.get_value(inv, l), rv = ev.get_value(inv, rr);
                            if (inv) {
                                ok = false;
                                break;
                            }
                            w *= (lv > rv ? lv - rv : rv - lv) + 1;
                        }
                    if (ok && w > 0)
                        adjSz223.push_back({ca, ca->Rhs(), w});
                }
            }
            // § adjusterMintsOfCopyCollected617v (v11u617, R11V617_ADJGC_OFF)
            // -- the adjuster reduces the operations in a range of a 617 copy
            // (the loop variable's, the type parameter clone's: both are
            // reached through a ref_typespec of the elaborated tree, in
            // golden's run as in ours): an operation under an operation is
            // replaced by the minted constant, which leaves the replaced
            // operand subtree referenced by nothing, and an operation under
            // the range itself mints a constant attached nowhere.  Surelog
            // saves with its garbage collection on (CommandLineParser
            // m_gc(true)), which drops every object its listener does not
            // reach; this exporter saves without it.  So what the adjuster
            // cut out of a copy, and what it minted in a copy's span and
            // attached nowhere, leaves the serializer here (landing check
            // lc617: e01_asc, e10_two_ops elaborated: a `constant ^-`, a
            // detached `2*N`, golden lists neither).  Every other object
            // keeps the base's bytes.  An object still referenced by an
            // expression holder, or the parent of a kept object, stays.
            const bool adjGc617 = !slang_uhdm::copyRange617().empty() &&
                                  slang_uhdm::fixOn(617, "R11V617_ADJGC_OFF");
            auto copyTree617 = [](std::set<const UHDM::any*>& out) {
                std::function<void(const UHDM::any*)> walk = [&](const UHDM::any* o) {
                    if (!o || !out.insert(o).second)
                        return;
                    if (o->UhdmType() == UHDM::uhdmoperation) {
                        if (auto* ops = ((const UHDM::operation*)o)->Operands())
                            for (auto* x : *ops)
                                walk(x);
                    }
                    else if (o->UhdmType() == UHDM::uhdmsys_func_call) {
                        if (auto* as = ((const UHDM::sys_func_call*)o)->Tf_call_args())
                            for (auto* x : *as)
                                walk(x);
                    }
                    else if (o->UhdmType() == UHDM::uhdmconstant)
                        walk(((const UHDM::constant*)o)->Typespec());
                };
                for (auto& c : slang_uhdm::copyRange617()) {
                    walk(c.r->Left_expr());
                    walk(c.r->Right_expr());
                }
            };
            std::set<const UHDM::any*> pre617, t0617;
            if (adjGc617) {
                for (auto& kv : serializer.AllObjects())
                    pre617.insert((const UHDM::any*)kv.first);
                copyTree617(t0617);
            }
            // § castPatternUnderCastOp639 (r11u639) — the adjuster reduces
            // the cast written over a typed pattern: ExprEval's vpiCastOp arm
            // first folds the pattern against ITS typespec
            // (foldPatternToConstant, UHDM ExprEval.cpp), minting a constant
            // (or, for a keyed pattern against a predefined integer type, a
            // logic_typespec, a range and two constants) before it learns the
            // cast does not reduce: a target other than an integer, bit, logic
            // or enum typespec (a struct, a union, an array, a byte) has no
            // arm, and a keyed pattern never folds against an integer type; or
            // it folds and has no holder to install the result in (a cast
            // under an assignment: golden r11u639 c43).  What it minted is
            // attached nowhere; Surelog's save collects it
            // (CommandLineParser m_gc(true)), this exporter's does not (golden
            // r11u639 c03, c13 elaborated: no constant ^-).  For exactly those
            // casts the pattern's typespec reference is held back while the
            // adjuster runs, so nothing is minted; nothing else reads it there
            // and the reference is put back unchanged.  Switch
            // R11U639_CASTPAT_OFF.
            std::vector<std::pair<UHDM::operation*, UHDM::ref_typespec*>> held639;
            if (slang_uhdm::lawOn(639, "R11U639_CASTPAT_OFF")) {
                serializer.ForEachObject(UHDM::uhdmoperation, [&](UHDM::BaseClass* k) {
                    auto* c = (UHDM::operation*)k;
                    if (c->VpiOpType() != vpiCastOp || !c->Operands() ||
                        c->Operands()->size() != 1 || !c->Typespec() ||
                        !c->Typespec()->Actual_typespec())
                        return;
                    auto* p = c->Operands()->at(0);
                    if (!p || p->UhdmType() != UHDM::uhdmoperation)
                        return;
                    auto* po = (UHDM::operation*)p;
                    if (po->VpiOpType() != vpiAssignmentPatternOp || !po->Typespec())
                        return;
                    const auto tk = c->Typespec()->Actual_typespec()->UhdmType();
                    bool allTagged = po->Operands() && !po->Operands()->empty();
                    if (po->Operands())
                        for (auto* o : *po->Operands())
                            if (!o || o->UhdmType() != UHDM::uhdmtagged_pattern)
                                allTagged = false;
                    const bool intLike = tk == UHDM::uhdmint_typespec ||
                                         tk == UHDM::uhdminteger_typespec ||
                                         tk == UHDM::uhdmshort_int_typespec ||
                                         tk == UHDM::uhdmlong_int_typespec;
                    const bool noArm = !intLike && tk != UHDM::uhdmbit_typespec &&
                                       tk != UHDM::uhdmlogic_typespec &&
                                       tk != UHDM::uhdmenum_typespec;
                    const bool intKeyed = allTagged && intLike;
                    // (updateParentWithReducedExpression installs a result
                    // only under these holders; under any other — an
                    // assignment — what a foldable cast mints is dropped too)
                    const auto pk = c->VpiParent() ? c->VpiParent()->UhdmType()
                                                   : UHDM::uhdmdesign;
                    const bool installs = pk == UHDM::uhdmoperation ||
                                          pk == UHDM::uhdmcont_assign ||
                                          pk == UHDM::uhdmindexed_part_select ||
                                          pk == UHDM::uhdmpart_select ||
                                          pk == UHDM::uhdmbit_select ||
                                          pk == UHDM::uhdmreturn_stmt ||
                                          pk == UHDM::uhdmcase_stmt ||
                                          pk == UHDM::uhdmcase_item;
                    // § castPatHoldCa639v (v11u639, R11V639_HOLDCA_OFF) — a
                    // cast the law leaves under an elaborated continuous
                    // assignment is one whose reduction fails (§
                    // castPatVecFold639v: the reducing ones are written
                    // folded there), so nothing is installed and what the
                    // adjuster mints for it is attached nowhere (golden
                    // v11u639 F f02 a 2-state target: no constant ^-).
                    static const bool holdCa639v =
                        slang_uhdm::fixOn(639, "R11V639_HOLDCA_OFF");
                    if (!noArm && !intKeyed && installs &&
                        !(holdCa639v && pk == UHDM::uhdmcont_assign))
                        return;
                    held639.push_back({po, po->Typespec()});
                    po->Typespec(nullptr);
                });
            }
            UHDM::UhdmAdjuster adjuster(&serializer, design);
            adjuster.listenDesigns(designs);
            // § foldIndexReadTsCopy729 — the typedef copy a folded parameter's
            // constant binds is reached by no walk from its own parent (an
            // unparented constant), so UhdmAdjuster never left its bound's
            // operations; golden's copy has them reduced as leaveOperation
            // reduces every operation under another operation (the reduced
            // operand an unparented constant: `2**W` -> INT:16 in `2**W-1`,
            // golden r11u729 R r00 and the row's --elabuhdm view).
            for (auto& [t729, sc729] : slang_uhdm::foldTsCopy729()) {
                auto* lt729 = t729 && t729->UhdmType() == UHDM::uhdmlogic_typespec
                                  ? (UHDM::logic_typespec*)t729
                                  : nullptr;
                if (!lt729 || !lt729->Ranges())
                    continue;
                std::function<void(UHDM::any*)> red729 = [&](UHDM::any* e) {
                    if (!e || e->UhdmType() != UHDM::uhdmoperation)
                        return;
                    auto* op = (UHDM::operation*)e;
                    if (op->Operands())
                        for (size_t i = 0; i < op->Operands()->size(); ++i)
                            red729((*op->Operands())[i]);
                    auto* par = (UHDM::any*)op->VpiParent();
                    if (!par || par->UhdmType() != UHDM::uhdmoperation)
                        return;
                    bool inv729 = false;
                    UHDM::ExprEval ev729(true);
                    ev729.reduceExceptions({vpiAssignmentPatternOp, vpiMultiAssignmentPatternOp,
                                            vpiConcatOp, vpiMultiConcatOp, vpiBitNegOp});
                    UHDM::expr* tmp = ev729.reduceExpr(op, inv729, sc729, par, true);
                    if (inv729 || !tmp || tmp->UhdmType() != UHDM::uhdmconstant)
                        return;
                    tmp->VpiFile(op->VpiFile());
                    tmp->VpiLineNo(op->VpiLineNo());
                    tmp->VpiColumnNo(op->VpiColumnNo());
                    tmp->VpiEndLineNo(op->VpiEndLineNo());
                    tmp->VpiEndColumnNo(op->VpiEndColumnNo());
                    if (auto* ov = ((UHDM::operation*)par)->Operands())
                        for (auto& o : *ov)
                            if (o == e) {
                                o = tmp;
                                break;
                            }
                };
                for (auto* rg : *lt729->Ranges()) {
                    red729((UHDM::any*)rg->Left_expr());
                    red729((UHDM::any*)rg->Right_expr());
                }
            }
            slang_uhdm::foldTsCopy729().clear();
            for (auto& h : held639)
                h.first->Typespec(h.second);
            if (adjGc617) {
                auto inCopy617 = [](const UHDM::any* o) {
                    if (o->VpiLineNo() == 0)
                        return false;
                    for (auto& c : slang_uhdm::copyRange617()) {
                        if (o->VpiFile() != c.file)
                            continue;
                        auto a = std::make_pair(o->VpiLineNo(), o->VpiColumnNo());
                        auto b = std::make_pair(o->VpiEndLineNo(), o->VpiEndColumnNo());
                        if (a >= std::make_pair(c.line, c.col) &&
                            b <= std::make_pair(c.endLine, c.endCol))
                            return true;
                    }
                    return false;
                };
                std::set<const UHDM::any*> t1617, gone617;
                copyTree617(t1617);
                std::vector<const UHDM::any*> all617;
                for (auto& kv : serializer.AllObjects())
                    all617.push_back((const UHDM::any*)kv.first);
                for (auto* o : t0617)
                    if (!t1617.count(o))
                        gone617.insert(o);
                for (auto* o : all617)
                    if (!pre617.count(o) && !t1617.count(o) && inCopy617(o))
                        gone617.insert(o);
                // (a reduction's location-less intermediate constants -- the
                // value of `$clog2(N)` in `$clog2(N)-1` -- are minted just
                // before its located result: in creation order, a run of new
                // unparented location-less constants followed by a new
                // constant in a copy's span belongs to that copy's reduction;
                // verifier cells f26_clog2, t13_clog2, fe/a42, tp/b14)
                {
                    std::vector<const UHDM::any*> ks;
                    serializer.ForEachObject(UHDM::uhdmconstant, [&](UHDM::BaseClass* k) {
                        ks.push_back((const UHDM::any*)k);
                    });
                    std::vector<const UHDM::any*> run;
                    for (auto* k : ks) {
                        if (pre617.count(k)) {
                            run.clear();
                            continue;
                        }
                        if (k->VpiLineNo() == 0 && !k->VpiParent()) {
                            run.push_back(k);
                            continue;
                        }
                        if (inCopy617(k))
                            gone617.insert(run.begin(), run.end());
                        run.clear();
                    }
                }
                // (a typespec reference a detached constant owns goes with it)
                for (auto* o : all617)
                    if (o->UhdmType() == UHDM::uhdmref_typespec && o->VpiParent() &&
                        gone617.count(o->VpiParent()))
                        gone617.insert(o);
                for (bool changed = !gone617.empty(); changed;) {
                    changed = false;
                    std::set<const UHDM::any*> ref;
                    auto add = [&](const UHDM::any* x) {
                        if (x)
                            ref.insert(x);
                    };
                    for (auto* o : all617) {
                        if (gone617.count(o))
                            continue;
                        add(o->VpiParent() && gone617.count(o->VpiParent()) ? o->VpiParent()
                                                                            : nullptr);
                        switch (o->UhdmType()) {
                            case UHDM::uhdmoperation:
                                if (auto* ops = ((const UHDM::operation*)o)->Operands())
                                    for (auto* x : *ops)
                                        add(x);
                                break;
                            case UHDM::uhdmsys_func_call:
                                if (auto* as = ((const UHDM::sys_func_call*)o)->Tf_call_args())
                                    for (auto* x : *as)
                                        add(x);
                                break;
                            case UHDM::uhdmconstant:
                                add(((const UHDM::constant*)o)->Typespec());
                                break;
                            case UHDM::uhdmrange:
                                add(((const UHDM::range*)o)->Left_expr());
                                add(((const UHDM::range*)o)->Right_expr());
                                break;
                            case UHDM::uhdmcont_assign:
                                add(((const UHDM::cont_assign*)o)->Lhs());
                                add(((const UHDM::cont_assign*)o)->Rhs());
                                break;
                            case UHDM::uhdmpart_select:
                                add(((const UHDM::part_select*)o)->Left_range());
                                add(((const UHDM::part_select*)o)->Right_range());
                                break;
                            case UHDM::uhdmindexed_part_select:
                                add(((const UHDM::indexed_part_select*)o)->Base_expr());
                                add(((const UHDM::indexed_part_select*)o)->Width_expr());
                                break;
                            case UHDM::uhdmbit_select:
                                add(((const UHDM::bit_select*)o)->VpiIndex());
                                break;
                            case UHDM::uhdmreturn_stmt:
                                add(((const UHDM::return_stmt*)o)->VpiCondition());
                                break;
                            case UHDM::uhdmcase_stmt:
                                add(((const UHDM::case_stmt*)o)->VpiCondition());
                                break;
                            case UHDM::uhdmcase_item:
                                if (auto* es = ((const UHDM::case_item*)o)->VpiExprs())
                                    for (auto* x : *es)
                                        add(x);
                                break;
                            default:
                                break;
                        }
                    }
                    for (auto* x : ref)
                        if (gone617.erase(x))
                            changed = true;
                }
                for (auto* o : gone617) {
                    slang_uhdm::lawTrace(617, "adjusterMintsOfCopyCollected617v",
                                         std::to_string(o->UhdmType()) + " " +
                                             std::to_string(o->VpiLineNo()) + ":" +
                                             std::to_string(o->VpiColumnNo()));
                    serializer.Erase(o);
                }
            }
            for (auto* av223 : noElem223)
                if (av223->Variables() == &phVec223)
                    av223->Variables(nullptr);
            for (auto& a223 : adjSz223) {
                auto* c = a223.ca->Rhs();
                if (!c || c == a223.call || c->UhdmType() != UHDM::uhdmconstant)
                    continue;
                auto* k = (UHDM::constant*)c;
                std::string_view v = k->VpiValue();
                if (v.rfind("UINT:", 0) != 0)
                    continue;
                uint64_t uv = strtoull(std::string(v.substr(5)).c_str(), nullptr, 10);
                if (a223.width < 64)
                    uv &= (((uint64_t)1 << a223.width) - 1);
                k->VpiValue("UINT:" + std::to_string(uv));
                k->VpiDecompile(std::to_string(uv));
                k->VpiSize((int32_t)a223.width);
                k->VpiFile("");
                k->VpiLineNo(0);
                k->VpiColumnNo(0);
                k->VpiEndLineNo(0);
                k->VpiEndColumnNo(0);
                k->VpiParent(a223.ca);
                slang_uhdm::lawTrace(223, "ndaAdjSizeFoldSized223", std::string(a223.ca->Lhs()->VpiName()));
            }

            // § genCaCastFoldAdjustSize106 (r10earl106) — the CONSUMER half of
            // Surelog's `UhdmWriter::writeCont_assign`.  It has to run HERE,
            // after the adjuster, because the adjuster is what folds a
            // gen-scope cast Rhs to a constant on our side at all; Surelog
            // replaced that Rhs with the ADJUSTED constant before the adjuster
            // ever saw it.  A no-op when the Rhs is still an operation.
            exporter.applyCaCastAdjust106(design);

            // § patGenCaHierPathElemNoBind115 (r10earl115) — the CONSUMER half
            // of the pattern-carried `hier_path` element law.  It has to run
            // HERE, after the elaborator, because the elaborator is what binds
            // those elements at all: `hier_path::DeepClone`'s pairwise
            // resolver reaches our pre-flattened operand list where Surelog's
            // tagged-pattern list keeps it out.  A no-op wherever nothing was
            // recorded (the whole uhdm2rtlil corpus, measured).
            exporter.applyPatCaElemUnbind115(design);

            // § modTdSubstOrphanErased619v (v11u619, law and decode at the
            // function in TypeEmit.cpp): after the adjuster, the detached
            // operations holding § modTdBoundPkgParamSubst619's constants
            // leave the serializer.  Switch R11V619_ORPHAN_OFF.
            slang_uhdm::modTdSubstOrphans619v(serializer, design);
            // § dimFoldAdjusterLeftoverErased650v (v11u650, law and decode at
            // the function in TypeEmit.cpp): the fold constants the adjuster
            // replaced leave the serializer.  Switch R11V650_DIMFOLDGC_OFF.
            slang_uhdm::dimFoldLeftovers650v(serializer, design);
            // § genScopeAnonEnumLeftoverErased661v (v11u661, law and decode
            // at the function in ModuleEmit.cpp): the unreached copies of
            // § genScopeAnonEnumVar661's variables leave the serializer.
            // Switch R11V661_ENUMGC_OFF.
            slang_uhdm::anonEnumLeftovers661v(serializer, design);
            // § streamSliceRefGc665v (v11u665, R11V665_STREAMGC_OFF; cases
            // tests/probe/v11u665repro/cases/SS) -- the elaborator clones an
            // instance's cells and leaves the emitter's originals attached
            // nowhere; it shares a constant, so the base's slice constant
            // was reached through the clone, but the reference
            // § streamSliceValueRef665 writes is cloned and its original
            // stays below the original stream operation, unreached: an
            // object neither golden (Surelog saves with its garbage
            // collection on) nor the base held (the landing check's s01,
            // s04, s05, s07; v11u665 SS s01 s02 s04 s06 s07 s08).  After
            // the elaborator and the adjuster (last in this branch) a law
            // reference that nothing reaches, or an unreached copy of one
            // (same name and span: the adjuster's copy of a generate
            // scope's cell over a genvar slice, v11u665 SS s06), leaves its
            // unreached operation's operands and the serializer.  Where the
            // law bound a slice to an enum constant, the adjuster's reduce
            // leaves one parentless constant (the member's value) nothing
            // reaches (v11u665 SS s11: the base reached its minted slice
            // constant): the parentless constants the elaborator or the
            // adjuster created that nothing reaches and nothing holds leave
            // too.  Nothing
            // reached and nothing the law did not write is touched.
            if (!slang_uhdm::streamSliceRefs665v().empty() &&
                slang_uhdm::lawOn(665, "R11U665_STREAMSLICEVAL_OFF") &&
                slang_uhdm::fixOn(665, "R11V665_STREAMGC_OFF")) {
                struct Reach665v final : public UHDM::UhdmListener {};
                Reach665v reach665v;
                reach665v.listenDesign(design);
                const auto& seen665v = reach665v.getVisited();
                std::unordered_set<const UHDM::any*> live665v, cand665v;
                for (auto& kv : serializer.AllObjects())
                    if (kv.first)
                        live665v.insert((const UHDM::any*)kv.first);
                // the law's references and their unreached copies
                std::set<std::tuple<std::string, int, int>> keys665v;
                for (auto* o : slang_uhdm::streamSliceRefs665v())
                    if (o && live665v.count(o))
                        keys665v.insert({std::string(o->VpiName()), o->VpiLineNo(),
                                         o->VpiColumnNo()});
                std::vector<UHDM::any*> refs665v(slang_uhdm::streamSliceRefs665v());
                serializer.ForEachObject(UHDM::uhdmref_obj, [&](UHDM::BaseClass* k) {
                    auto* o = (UHDM::any*)k;
                    if (!seen665v.count(o) &&
                        keys665v.count({std::string(o->VpiName()), o->VpiLineNo(),
                                        o->VpiColumnNo()}))
                        refs665v.push_back(o);
                });
                std::vector<UHDM::any*> orphans665v;
                if (!pre665v.empty())
                    serializer.ForEachObject(UHDM::uhdmconstant, [&](UHDM::BaseClass* k) {
                        auto* o = (UHDM::any*)k;
                        if (!pre665v.count(o) && !seen665v.count(o) && !o->VpiParent())
                            orphans665v.push_back(o);
                    });
                std::vector<std::pair<UHDM::operation*, UHDM::any*>> drop665v;
                if (slang_uhdm::lawTraceOn(665))
                    for (auto* o : slang_uhdm::streamSliceRefs665v()) {
                        const bool lv = o && live665v.count(o);
                        const UHDM::any* h = lv ? o->VpiParent() : nullptr;
                        slang_uhdm::lawTrace(
                            665, "§ streamSliceRefGc665v rec",
                            std::string(lv ? "live " : "dead ") +
                                (lv ? std::string(o->VpiName()) + " " +
                                          std::to_string(o->VpiLineNo()) + ":" +
                                          std::to_string(o->VpiColumnNo()) +
                                          (seen665v.count(o) ? " seen" : " unseen") +
                                          (h ? std::string(" ^") + UHDM::UhdmName(h->UhdmType()) +
                                                   (seen665v.count(h) ? " seen" : " unseen")
                                             : std::string(" ^-"))
                                    : std::string()));
                    }
                for (auto* o : refs665v) {
                    if (!o || !live665v.count(o) || seen665v.count(o) || cand665v.count(o) ||
                        o->UhdmType() != UHDM::uhdmref_obj)
                        continue;
                    auto* h = (UHDM::any*)o->VpiParent();
                    if (!h || seen665v.count(h) || h->UhdmType() != UHDM::uhdmoperation)
                        continue;
                    auto* ops = ((UHDM::operation*)h)->Operands();
                    if (!ops || std::find(ops->begin(), ops->end(), o) == ops->end())
                        continue;
                    cand665v.insert(o);
                    drop665v.push_back({(UHDM::operation*)h, o});
                }
                // a constant some object still holds (an operand, a right
                // side) stays
                if (!orphans665v.empty()) {
                    std::unordered_set<const UHDM::any*> held665v;
                    serializer.ForEachObject(UHDM::uhdmoperation, [&](UHDM::BaseClass* k) {
                        if (auto* ops = ((UHDM::operation*)k)->Operands())
                            for (auto* x : *ops)
                                held665v.insert(x);
                    });
                    serializer.ForEachObject(UHDM::uhdmcont_assign, [&](UHDM::BaseClass* k) {
                        held665v.insert(((UHDM::cont_assign*)k)->Rhs());
                    });
                    serializer.ForEachObject(UHDM::uhdmassignment, [&](UHDM::BaseClass* k) {
                        held665v.insert(((UHDM::assignment*)k)->Rhs());
                    });
                    orphans665v.erase(std::remove_if(orphans665v.begin(), orphans665v.end(),
                                                     [&](UHDM::any* o) { return held665v.count(o) > 0; }),
                                      orphans665v.end());
                }
                for (auto* o : orphans665v)
                    cand665v.insert(o);
                // nothing left behind may name a dropped object as its
                // parent
                bool safe665v = !cand665v.empty();
                for (auto* o : live665v)
                    if (o->VpiParent() && cand665v.count(o->VpiParent())) {
                        safe665v = false;
                        slang_uhdm::lawTrace(665, "§ streamSliceRefGc665v",
                                             std::string("abstain: child ") +
                                                 UHDM::UhdmName(o->UhdmType()));
                        break;
                    }
                slang_uhdm::lawTrace(665, "§ streamSliceRefGc665v",
                                     "refs " + std::to_string(refs665v.size()) + " drop " +
                                         std::to_string(drop665v.size()) + " orphans " +
                                         std::to_string(orphans665v.size()) + " pre " +
                                         std::to_string(pre665v.size()));
                if (safe665v) {
                    for (auto& [h, o] : drop665v) {
                        auto* ops = h->Operands();
                        ops->erase(std::find(ops->begin(), ops->end(), o));
                        slang_uhdm::lawTrace(665, "§ streamSliceRefGc665v", "ref_obj");
                        serializer.Erase(o);
                    }
                    for (auto* o : orphans665v) {
                        slang_uhdm::lawTrace(665, "§ streamSliceRefGc665v", "constant");
                        serializer.Erase(o);
                    }
                }
            }
        }

        if (synthSubset) {
            runLint508();  // § lintEnumParamTs508: before SynthSubset, as Surelog
            // SynthSubset ships with UHDM, so -synth is reused rather than
            // reimplemented. reportErrors mirrors Surelog's `true`; allowFormal
            // is what separates -formal from -synth.
            std::set<const UHDM::any*> nonSynthesizableObjects;
            UHDM::SynthSubset synth_(&serializer, nonSynthesizableObjects, design,
                                     /*reportErrors*/ true,
                                     /*allowFormal*/ formal == true);
            synth_.listenDesigns(designs);
            synth_.filterNonSynthesizable();
        }
    }

    // § parseViewSizeExprEval228 (r11u228, pass 223's residue 5 and v11u223's
    // residue 6: the parse view's `$size`, downstream-visible) — in the parse
    // view (no -elabuhdm) Surelog writes a module instance's net declaration
    // `wire [1:0] w = $size(bp);` with the call already reduced by UHDM
    // ExprEval (its `$size` dimension walker, else the generic `$bits`-style
    // handler: `$size(bp)` of `bit [3:0][1:0]` is 2, `$size(ea, 2)` of
    // `e_t ea [5]` is 15), then adjustSize masks and sizes it to the net,
    // location-less, parented at the assignment: the same constant the
    // -elabuhdm view gets from the adjuster and § ndaAdjSizeFoldSized223
    // (cases v11u223repro/cases/S s01-s05, v11u219repro/cases/S s04 s08,
    // whose -elabuhdm views are EQUAL and whose parse views were not).  Ours
    // kept the call wherever § ndaSizeQueryFold216's reach declines, and the
    // downstream plugin evaluated the call to the language's count (4), so
    // those designs synthesized differently (DIVERGENT).  Here ExprEval runs
    // on exactly those calls, as the adjuster runs it (inst = the enclosing
    // instance or generate scope, pexpr = the assignment), and its constant
    // replaces the call, sized as § ndaAdjSizeFoldSized223 sizes it.  Only a
    // net or variable operand (a parameter operand keeps the call in golden,
    // § ndaSizeQueryFold216's n15), only an elaborated listing's assignment
    // (the definition listing keeps it), never an array variable without its
    // element (ExprEval reads that element unguarded; Surelog writes no
    // database there).  Switch R11U228_PVSIZE_OFF.
    if (!(elabUhdm == true) && !synthSubset &&
        slang_uhdm::lawOn(228, "R11U228_PVSIZE_OFF")) {
        std::set<const UHDM::any*> defCas228;
        if (auto* am = design->AllModules())
            for (auto* m228 : *am)
                if (m228 && m228->Cont_assigns())
                    for (auto* c228 : *m228->Cont_assigns())
                        defCas228.insert(c228);
        std::vector<UHDM::cont_assign*> cas228;
        for (auto& kv : serializer.AllObjects())
            if (kv.first && kv.first->UhdmType() == UHDM::uhdmcont_assign)
                cas228.push_back((UHDM::cont_assign*)kv.first);
        std::sort(cas228.begin(), cas228.end(),
                  [](const UHDM::cont_assign* a, const UHDM::cont_assign* b) {
                      return a->UhdmId() < b->UhdmId();
                  });
        // § pvSizeNoElemDeclines228v (v11u228, the adversarial verification
        // of r11u228: the law binary exited rc 139 in the parse view on
        // v11u219repro/cases/S s01_dyn_inner and s01b_queue_inner and
        // v11u223repro/cases/S s09_genfor_dyn and s10_dyn_queue_decline,
        // `$size` of `int mq [3][$]`, `logic [1:0] md [2][]`, where pristine
        // wrote the call and Surelog writes no database) — ExprEval::size
        // reads `array_var->Variables()->at(0)` unguarded, and the law's own
        // guard looked only at the operand's actual, not at the element
        // array_var of a fixed-then-dynamic shape.  As the adjuster's run
        // does (§ unsizedInnerSizeDeclines223 with § sizeDeclineTsInvalid223v),
        // every array_var without an element holds, for these ExprEval runs
        // only, a placeholder chandle_var typed by a chandle_typespec, which
        // ExprEval::size does not size (invalidValue): the call stays, the
        // base's bytes.  The placeholders live outside the serializer and are
        // removed right after.  Switch R11V228_PVSIZEDYN_OFF.
        static UHDM::chandle_var ph228v;
        static UHDM::ref_typespec phRt228v;
        static UHDM::chandle_typespec phTs228v;
        static std::vector<UHDM::variables*> phVec228v{&ph228v};
        std::vector<UHDM::array_var*> noElem228v;
        if (slang_uhdm::fixOn(228, "R11V228_PVSIZEDYN_OFF")) {
            phRt228v.Actual_typespec(&phTs228v);
            ph228v.Typespec(&phRt228v);
            for (auto& kv : serializer.AllObjects())
                if (kv.first && kv.first->UhdmType() == UHDM::uhdmarray_var) {
                    auto* av = (UHDM::array_var*)kv.first;
                    if (!av->Variables()) {
                        noElem228v.push_back(av);
                        av->Variables(&phVec228v);
                    }
                }
        }
        // § pvSizeFwdPkgDimDeclines233v (r11u233, the second adversarial
        // verification of pass 228: case tools/probe/r11u233verify/cases/X
        // x03) — a package holding a reference `Q::n` to a package Q
        // declared LATER in the same file (the forward shape of
        // § fwdPkgRefClassScopeSpan227) leaves that reference unresolved in
        // golden, and every value computed from it with it: an operand
        // whose dimension reads such a package's parameter (`bit [3:0]
        // [p1::S.x:0] c` with `S = '{x: p2::E1}`) cannot be sized by
        // golden's ExprEval, which keeps `$size(c, 2)`; ours binds the
        // reference and sized it (11 records away: the call, its argument,
        // the net).  Such an operand keeps the call, the base's bytes.
        // Switch R11V233_PVSIZEFWD_OFF.
        std::set<std::string> fwdTainted233;
        const bool fwd233 = slang_uhdm::fixOn(233, "R11V233_PVSIZEFWD_OFF");
        bool fwdDone233 = false;
        auto fwdCompute233 = [&]() {
            if (fwdDone233)
                return;
            fwdDone233 = true;
            struct P233 { std::string file; int line = 0, col = 0; };
            std::map<std::string, P233> pk233;
            std::vector<const UHDM::ref_obj*> rf233;
            for (auto& kv : serializer.AllObjects()) {
                auto* o = (const UHDM::BaseClass*)kv.first;
                if (!o)
                    continue;
                if (o->UhdmType() == UHDM::uhdmpackage)
                    pk233.emplace(std::string(o->VpiName()),
                                  P233{std::string(o->VpiFile()), (int)o->VpiLineNo(),
                                       (int)o->VpiColumnNo()});
                else if (o->UhdmType() == UHDM::uhdmref_obj)
                    rf233.push_back((const UHDM::ref_obj*)o);
            }
            for (auto* r : rf233) {
                const std::string n(r->VpiName());
                const size_t k = n.find("::");
                if (k == std::string::npos || k == 0)
                    continue;
                const UHDM::BaseClass* p = r->VpiParent();
                for (int d = 0; p && d < 256 && p->UhdmType() != UHDM::uhdmpackage &&
                                p->UhdmType() != UHDM::uhdmdesign;
                     d++)
                    p = p->VpiParent();
                if (!p || p->UhdmType() != UHDM::uhdmpackage)
                    continue;
                auto qi = pk233.find(n.substr(0, k));
                auto pi = pk233.find(std::string(p->VpiName()));
                if (qi == pk233.end() || pi == pk233.end() || qi == pi ||
                    qi->second.file.empty() || qi->second.file != pi->second.file)
                    continue;
                if (std::make_pair(qi->second.line, qi->second.col) >
                    std::make_pair(pi->second.line, pi->second.col))
                    fwdTainted233.insert(std::string(p->VpiName()));
            }
        };
        // the package prefixes an operand's dimensions read
        std::function<bool(const UHDM::any*, int)> exprFwd233 =
            [&](const UHDM::any* e, int d) -> bool {
            if (!e || d > 32)
                return false;
            switch (e->UhdmType()) {
            case UHDM::uhdmref_obj: {
                const std::string n(((const UHDM::ref_obj*)e)->VpiName());
                const size_t k = n.find("::");
                return k != std::string::npos && fwdTainted233.count(n.substr(0, k));
            }
            case UHDM::uhdmhier_path:
                if (auto* pe = ((const UHDM::hier_path*)e)->Path_elems())
                    for (auto* x : *pe)
                        if (exprFwd233(x, d + 1))
                            return true;
                return false;
            case UHDM::uhdmoperation:
                if (auto* ops = ((const UHDM::operation*)e)->Operands())
                    for (auto* x : *ops)
                        if (exprFwd233(x, d + 1))
                            return true;
                return false;
            case UHDM::uhdmsys_func_call:
            case UHDM::uhdmfunc_call:
                if (auto* as = ((const UHDM::tf_call*)e)->Tf_call_args())
                    for (auto* x : *as)
                        if (exprFwd233(x, d + 1))
                            return true;
                return false;
            case UHDM::uhdmbit_select:
                return exprFwd233(((const UHDM::bit_select*)e)->VpiIndex(), d + 1);
            default:
                return false;
            }
        };
        std::function<bool(const UHDM::any*, int)> tsFwd233 =
            [&](const UHDM::any* ts, int d) -> bool {
            if (!ts || d > 16)
                return false;
            if (ts->UhdmType() == UHDM::uhdmref_typespec)
                ts = ((const UHDM::ref_typespec*)ts)->Actual_typespec();
            if (!ts)
                return false;
            const UHDM::VectorOfrange* rs = nullptr;
            const UHDM::ref_typespec* el = nullptr;
            switch (ts->UhdmType()) {
            case UHDM::uhdmlogic_typespec:
                rs = ((const UHDM::logic_typespec*)ts)->Ranges();
                el = ((const UHDM::logic_typespec*)ts)->Elem_typespec();
                break;
            case UHDM::uhdmbit_typespec:
                rs = ((const UHDM::bit_typespec*)ts)->Ranges();
                break;
            case UHDM::uhdmint_typespec:
                rs = ((const UHDM::int_typespec*)ts)->Ranges();
                break;
            case UHDM::uhdmpacked_array_typespec:
                rs = ((const UHDM::packed_array_typespec*)ts)->Ranges();
                el = ((const UHDM::packed_array_typespec*)ts)->Elem_typespec();
                break;
            case UHDM::uhdmarray_typespec:
                rs = ((const UHDM::array_typespec*)ts)->Ranges();
                el = ((const UHDM::array_typespec*)ts)->Elem_typespec();
                break;
            default:
                break;
            }
            if (rs)
                for (auto* r : *rs)
                    if (r && (exprFwd233(r->Left_expr(), 0) || exprFwd233(r->Right_expr(), 0)))
                        return true;
            return el && tsFwd233(el, d + 1);
        };
        auto operandFwd233 = [&](const UHDM::any* act) -> bool {
            if (!fwd233 || !act)
                return false;
            fwdCompute233();
            if (fwdTainted233.empty())
                return false;
            const UHDM::VectorOfrange* rs = nullptr;
            const UHDM::any* ets = nullptr;
            if (act->UhdmType() == UHDM::uhdmarray_var) {
                auto* av = (const UHDM::array_var*)act;
                rs = av->Ranges();
                if (av->Variables() && !av->Variables()->empty() && (*av->Variables())[0])
                    ets = (*av->Variables())[0]->Typespec();
            }
            else if (act->UhdmType() == UHDM::uhdmarray_net) {
                auto* an = (const UHDM::array_net*)act;
                rs = an->Ranges();
                if (an->Nets() && !an->Nets()->empty() && (*an->Nets())[0])
                    ets = (*an->Nets())[0]->Typespec();
            }
            else if (auto* v = dynamic_cast<const UHDM::variables*>(act))
                ets = v->Typespec();
            else if (auto* n = dynamic_cast<const UHDM::net*>(act))
                ets = n->Typespec();
            if (rs)
                for (auto* r : *rs)
                    if (r && (exprFwd233(r->Left_expr(), 0) || exprFwd233(r->Right_expr(), 0)))
                        return true;
            return tsFwd233(ets, 0);
        };
        auto isDefModule228 = [&](const UHDM::any* o) {
            if (auto* am = design->AllModules())
                for (auto* m228 : *am)
                    if (m228 == o)
                        return true;
            return false;
        };
        for (auto* ca : cas228) {
            if (!ca->VpiNetDeclAssign() || !ca->Rhs() || !ca->Lhs() ||
                defCas228.count(ca) ||
                ca->Rhs()->UhdmType() != UHDM::uhdmsys_func_call ||
                ((const UHDM::sys_func_call*)ca->Rhs())->VpiName() != "$size")
                continue;
            auto* call = (const UHDM::sys_func_call*)ca->Rhs();
            // The enclosing instance or generate scope, and the listing it
            // sits in: the top of its instance chain must be no definition.
            const UHDM::any* inst = ca->VpiParent();
            if (!inst ||
                (inst->UhdmType() != UHDM::uhdmmodule_inst &&
                 inst->UhdmType() != UHDM::uhdminterface_inst &&
                 inst->UhdmType() != UHDM::uhdmgen_scope))
                continue;
            const UHDM::any* topI = inst;
            for (const UHDM::any* q = inst; q && q->UhdmType() != UHDM::uhdmdesign;
                 q = q->VpiParent())
                topI = q;
            if (isDefModule228(topI) || isDefModule228(inst))
                continue;
            auto* args = call->Tf_call_args();
            if (!args || args->empty() || args->size() > 2 || !(*args)[0] ||
                (*args)[0]->UhdmType() != UHDM::uhdmref_obj)
                continue;
            const UHDM::any* act = ((const UHDM::ref_obj*)(*args)[0])->Actual_group();
            if (!act)
                continue;
            switch (act->UhdmType()) {
            case UHDM::uhdmparameter:
            case UHDM::uhdmparam_assign:
            case UHDM::uhdmtype_parameter:
                continue;
            case UHDM::uhdmarray_var:
                if (!((const UHDM::array_var*)act)->Variables() ||
                    ((const UHDM::array_var*)act)->Variables()->empty())
                    continue;
                break;
            default:
                break;
            }
            if (!(dynamic_cast<const UHDM::net*>(act) || dynamic_cast<const UHDM::variables*>(act) ||
                  act->UhdmType() == UHDM::uhdmarray_net))
                continue;
            if (operandFwd233(act)) {
                slang_uhdm::lawTrace(233, "pvSizeFwdPkgDimDeclines233v",
                                  std::string(ca->Lhs()->VpiName()));
                continue;
            }
            const UHDM::any* lhs = ca->Lhs();
            const UHDM::ref_typespec* lrt = nullptr;
            if (lhs->UhdmType() == UHDM::uhdmlogic_net)
                lrt = ((const UHDM::logic_net*)lhs)->Typespec();
            const UHDM::logic_typespec* lts =
                lrt ? lrt->Actual_typespec<UHDM::logic_typespec>() : nullptr;
            if (!lts)
                continue;
            int64_t w = 1;
            bool ok = true;
            if (auto* rs = lts->Ranges())
                for (auto* r : *rs) {
                    auto* l = r ? r->Left_expr<UHDM::constant>() : nullptr;
                    auto* rr = r ? r->Right_expr<UHDM::constant>() : nullptr;
                    if (!l || !rr) {
                        ok = false;
                        break;
                    }
                    UHDM::ExprEval ev;
                    bool inv = false;
                    int64_t lv = ev.get_value(inv, l), rv = ev.get_value(inv, rr);
                    if (inv) {
                        ok = false;
                        break;
                    }
                    w *= (lv > rv ? lv - rv : rv - lv) + 1;
                }
            if (!ok || w <= 0)
                continue;
            bool inv = false;
            UHDM::ExprEval eval(true);
            eval.reduceExceptions({vpiAssignmentPatternOp, vpiMultiAssignmentPatternOp,
                                   vpiConcatOp, vpiMultiConcatOp, vpiBitNegOp});
            if (!noElem228v.empty())
                slang_uhdm::trv228("pvSizeNoElemDeclines228v",
                                   std::string(ca->Lhs()->VpiName()) + " placeholders=" +
                                       std::to_string(noElem228v.size()));
            UHDM::expr* tmp = eval.reduceExpr(call, inv, inst, ca, true);
            if (inv || !tmp || tmp == call || tmp->UhdmType() != UHDM::uhdmconstant)
                continue;
            auto* k = (UHDM::constant*)tmp;
            std::string_view v = k->VpiValue();
            if (v.rfind("UINT:", 0) != 0)
                continue;
            uint64_t uv = strtoull(std::string(v.substr(5)).c_str(), nullptr, 10);
            if (w < 64)
                uv &= (((uint64_t)1 << w) - 1);
            k->VpiValue("UINT:" + std::to_string(uv));
            k->VpiDecompile(std::to_string(uv));
            k->VpiSize((int32_t)w);
            k->VpiConstType(vpiUIntConst);
            k->VpiFile("");
            k->VpiLineNo(0);
            k->VpiColumnNo(0);
            k->VpiEndLineNo(0);
            k->VpiEndColumnNo(0);
            k->VpiParent(ca);
            ca->Rhs(k);
            slang_uhdm::lawTrace(228, "parseViewSizeExprEval228",
                              std::string(ca->Lhs()->VpiName()) + " " +
                                  std::to_string(uv));
        }
        for (auto* av : noElem228v)
            av->Variables(nullptr);
    }

    // § lintEnumParamTs508 — without -synth the lint runs here, after every
    // post-export pass that models Surelog's writer (law at runLint508).
    if (!synthSubset)
        runLint508();

    // § fpLineFiller120 — the post-pass (decode at the event walk above).
    if (fpLines120 && !fpEvents120.empty()) {
        auto& sm120 = driver.sourceManager;
        // Per file: event lines, in offset order.
        std::map<std::string, std::vector<std::pair<uint32_t, bool>>> lines120;
        for (auto id : sm120.getAllBuffers()) {
            auto t = sm120.getSourceText(id);
            if (t.empty())
                continue;
            auto pth = sm120.getFullPath(id).string();
            auto it = fpEvents120.find(pth);
            if (it == fpEvents120.end() || lines120.count(pth))
                continue;
            auto& out = lines120[pth];
            for (auto& e : it->second)
                out.push_back({(uint32_t)sm120.getLineNumber(SourceLocation(id, e.off)),
                               e.resync});
        }
        auto shift120 = [&](const std::vector<std::pair<uint32_t, bool>>& evs,
                            int64_t q) -> int64_t {
            int64_t d = 0;
            for (auto& [ln, rs] : evs) {
                if ((int64_t)ln < q)
                    d = rs ? 0 : d + 1;
                else if ((int64_t)ln == q && rs)
                    d = 0;
                else if ((int64_t)ln > q)
                    break;
            }
            return d;
        };
        auto fileOf120 = [](const UHDM::BaseClass* o) -> std::string {
            for (int g = 0; o && g < 64; o = o->VpiParent(), g++)
                if (!o->VpiFile().empty())
                    return std::string(o->VpiFile());
            return {};
        };
        for (auto& [co, id] : serializer.AllObjects()) {
            (void)id;
            auto* o = const_cast<UHDM::BaseClass*>(co);
            if (!o)
                continue;
            if (o->VpiLineNo() > 0 || o->VpiEndLineNo() > 0) {
                auto it = lines120.find(fileOf120(o));
                if (it != lines120.end()) {
                    if (o->VpiLineNo() > 0)
                        o->VpiLineNo((uint32_t)(o->VpiLineNo() +
                                                shift120(it->second, o->VpiLineNo())));
                    if (o->VpiEndLineNo() > 0)
                        o->VpiEndLineNo((uint32_t)(o->VpiEndLineNo() +
                                                   shift120(it->second, o->VpiEndLineNo())));
                }
            }
            if (auto* in = dynamic_cast<UHDM::instance*>(o))
                if (in->VpiDefLineNo() > 0)
                    if (auto it = lines120.find(std::string(in->VpiDefFile()));
                        it != lines120.end())
                        in->VpiDefLineNo((int32_t)(in->VpiDefLineNo() +
                                                   shift120(it->second, in->VpiDefLineNo())));
            if (auto* tm = dynamic_cast<UHDM::typespec_member*>(o))
                if (auto it = lines120.find(std::string(tm->VpiRefFile()));
                    it != lines120.end()) {
                    if (tm->VpiRefLineNo() > 0)
                        tm->VpiRefLineNo((int32_t)(tm->VpiRefLineNo() +
                                                   shift120(it->second, tm->VpiRefLineNo())));
                    if (tm->VpiRefEndLineNo() > 0)
                        tm->VpiRefEndLineNo((int32_t)(
                            tm->VpiRefEndLineNo() + shift120(it->second, tm->VpiRefEndLineNo())));
                }
        }
    }

    // § modTdElemRefParentName525 (src/TypeEmit.cpp): a module typedef's Elem
    // ref is named `work@<mod>.<td>` when the typedef's typespec is parented.
    for (auto& [er525, ts525, full525] : slang_uhdm::tdElemRefNames525())
        if (ts525->VpiParent()) {
            er525->VpiFullName(full525);
            slang_uhdm::lawTrace(525, "§ modTdElemRefParentName525", full525);
        }

    // § genVecTypedefListed700 (src/ModuleEmit.cpp): a gen-block vector
    // typedef's listing object stays parented at its gen_scope.
    if (slang_uhdm::lawOn(700, "R11U700_GENVECTD_OFF"))
        for (auto& [ts700, gs700] : slang_uhdm::genVecTdOwner700())
            ts700->VpiParent(gs700);

    // § tpRelayDefaultCopyPerInst691 (src/ParamEmit.cpp): each relaying
    // instance's own copy stays at its type_parameter.
    slang_uhdm::relayCopyParent691();
    // § evalStampFollowsLocalTs691 (src/TaskFuncEmit.cpp): a literal the
    // replay stamped follows its local's final typespec.
    slang_uhdm::stampFollow691();
    // § foldBindsLocalTdClone718 (src/TaskFuncEmit.cpp): a parameter fold
    // stored under a local of its package's typedef binds a clone of the
    // local's copy.
    slang_uhdm::foldLocalTdClone718(serializer);
    // § tpRelayCopyRefChainName577 (src/ParamEmit.cpp): the bound references
    // of a relayed type parameter's copy read through the copy's parent.
    // A reference several instances share is renamed only when every one of
    // them settles on the same name.
    {
        std::map<UHDM::ref_obj*, std::pair<std::string, bool>> want577;
        for (auto& r577 : slang_uhdm::tpRelayRefs577()) {
            const std::string& n577 = r577.caUnparents ? r577.unparented : r577.parented;
            auto [it577, fresh577] = want577.try_emplace(r577.ref, n577, true);
            if (!fresh577 && it577->second.first != n577)
                it577->second.second = false;
        }
        for (auto& [ref577, w577] : want577) {
            if (!w577.second) {
                slang_uhdm::lawTrace(577, "§ tpRelayCopyRefChainName577 disagree",
                                     std::string(ref577->VpiName()));
                continue;
            }
            ref577->VpiFullName(w577.first);
            slang_uhdm::lawTrace(577, "§ tpRelayCopyRefChainName577", w577.first);
        }
    }

    // UHDM's Serializer::Save opens the output without truncation: an older,
    // larger database at the same path would keep its tail after the new one.
    // Remove it first, so the file is exactly this run's database.
    // § connIpsBoundParamValue622 (src/ExprEmit.cpp): the replaced bound
    // references nothing reaches leave the file, last before the save.
    slang_uhdm::connIpsReplacedSweep622(serializer, design);
    // § genPselUnreachedCopyDrop632v (src/ModuleEmit.cpp): the kept bound
    // references cloned into port copies nothing reaches leave the file.
    slang_uhdm::genPselKeptSweep632v(serializer, design);
    // § tpAggCloneDeepCopy637 (src/ParamEmit.cpp): the constants the
    // elaborator left at the copied references, unreached, leave the file.
    slang_uhdm::aggCopyOrphans637(serializer, design);
    // § elabHpMidOpIdxSel647 (src/ExprEmit.cpp): the folded-away operator
    // indexes of the law's selects, unreached, leave the file.
    slang_uhdm::hpOpIdxOrphans647(serializer, design);
    // § impLeftoverGc649v (src/ParamEmit.cpp): what the import-copy laws of
    // pass 649 wrote that nothing reaches leaves the file.
    slang_uhdm::impLeftoverGc649v(serializer, design);
    // § lawLeftoverDrop648v (src/ModuleEmit.cpp): what the pass-648 laws
    // leave unreached leaves the file.
    slang_uhdm::lawLeftoverSweep648v(serializer, design);
    // § arrayElemWrittenConnWhole662 (src/ModuleEmit.cpp): what the law
    // wrote at an array element's written actual that nothing reaches
    // leaves the file.
    slang_uhdm::arrConnWholeSweep662(serializer, design);
    // § paramTsCloneTakesStretchedEnd650 (src/UhdmExporter.cpp): a parameter's
    // typespec copy of a stretched module typedef takes the stretched end.
    slang_uhdm::paramTsStretchDrain650(serializer);
    // § tfSigningUnreachedCopyRefErased664v (src/TaskFuncEmit.cpp): the
    // references § tfSigningOnlyFormalTyped664 wrote on io_decl copies that
    // nothing reaches leave the file.
    slang_uhdm::tfSigningLeftoverSweep664v(serializer, design);
    // § pkgAliasBitsAdjLeftoverGc657v (src/TypeEmit.cpp): what the elaborator
    // and the adjuster left of the bounds § pkgAliasBitsKeeps657 kept, that
    // nothing reaches and nothing kept refers to, leaves the file.
    slang_uhdm::aliasBitsLeftoverGc657v(serializer, design);
    // § genCaUnsizedCloneOwnRefsUnbound722 (src/ModuleEmit.cpp): the
    // recorded references of an unsized-clone cell lose the binding to their
    // scope's own variable that the elaborator wrote.
    slang_uhdm::unsizedRefUnbind722();
    // § genPatCastNoParent727v (src/ExprEmit.cpp): the folded cast
    // constants of § genPatSizeCastFolds727 lose the parent UHDM's
    // elaborator gave them.
    slang_uhdm::genPatCastUnparent727v(design);
    // § moduleCopyKeepsArmSpan743 (src/ParamEmit.cpp): a module parameter's
    // struct copy whose member shares a body arm the elaborator re-spanned
    // takes a copy with the span the arm was stamped with.
    slang_uhdm::moduleCopyArmSpan743(serializer, design);
    // § phantomFoldReadTs750v (src/ParamEmit.cpp): a self-read phantom that
    // no fold retyped takes the package typespec back, after every pass.
    slang_uhdm::phantomFoldTs750v();
    // § oobClsTdArrPropLoopVarShares753 (src/StmtEmit.cpp): a foreach loop
    // variable sharing its class property's array_typespec takes the object
    // that property's variable binds after elaboration.
    slang_uhdm::oobPropLoopVarBind753(serializer);
    // § phantomHdrListImportTs782 (src/ParamEmit.cpp): every instance's
    // phantom value reads the definition's one import-copy typespec.
    slang_uhdm::phantomHdrTs782();

    const std::string outPath = outputFile.value_or("slang.uhdm");
    {
        std::error_code ec;
        std::filesystem::remove(outPath, ec);
    }
    serializer.Save(outPath);

    if (!exporter.unsupported().empty()) {
        fprintf(stderr, "slang-uhdm: unsupported constructs encountered:\n");
        for (auto& u : exporter.unsupported())
            fprintf(stderr, "  %s\n", u.c_str());
        return 4;
    }
    return 0;
}

// § uncaughtExitsReject160 (r11u160, pass-154 sister face S7) — an exception
// that escapes the export (slang's Compilation::parseName throws
// std::runtime_error when Scope::lookupName is handed an escaped identifier
// holding a `#`, `\W#1 `, from ModuleEmit.cpp mintUnitEnumNets) used to abort
// the process (rc 134, SIGABRT, a core and a torn stderr).  Caught here it
// reads as every other rejection: a message and exit 3, no database written
// (the serializer saves last, so nothing partial exists), which the harness
// records as a clean SLANG_REJECT.  Surelog also fails that source (no golden).
// Case tools/probe/r11u160repro/cases/S7.  Switch R11U160_CATCH_OFF (and
// R11U160_OFF): the exception propagates as before.
int main(int argc, char** argv) {
    if (!slang_uhdm::lawOn(160, "R11U160_CATCH_OFF"))
        return realMain(argc, argv);
    try {
        return realMain(argc, argv);
    }
    catch (const std::exception& e) {
        // § toolFailureExit848 (r11u848, R11U848_TOOLFAIL_OFF) — an exception
        // of the export after slang compiled the design without an error is a
        // failure of this tool, not a rejection of the source by slang: it
        // exits 5 (no database is written) with `slang-uhdm: exception: `
        // and the message, and the harnesses read the row SLANG_CRASH
        // (detail `exception: <message>`), a regression like a signal.  An
        // exception before that point, or while slang reported errors (the
        // unresolved bind-port paths realMain lets go on), still exits 3.
        if (slang_uhdm::cleanCompile848() && slang_uhdm::lawOn(848, "R11U848_TOOLFAIL_OFF")) {
            fprintf(stderr, "slang-uhdm: exception: %s\n", e.what());
            return 5;
        }
        // § slangExceptionCrash853 (r11u853, R11U853_SLANGEXC_OFF) — an
        // exception thrown before slang's compilation finished (slang v12.3's
        // own TaggedPattern::evalImpl reads a PACKED tagged union's constant,
        // an SVInt, as an unpacked union's: `localparam int Q = P matches
        // tagged a ? 1 : 2;`, std::get thrown inside getAllDiagnostics) is
        // neither a diagnostic of slang nor a rejection: slang reported
        // nothing.  It is a crash of the tool like § toolFailureExit848's
        // (exit 5, `slang-uhdm: exception: <message> (in slang's
        // compilation, before the export)`), and every harness reads it
        // SLANG_CRASH.  Its cause is in pinned slang: the cell is listed in
        // results/known_deaths.txt.  An exception after slang reported
        // errors (the bind-port leniency realMain lets go on) still exits 3.
        // Case tools/probe/v11u511repro/slfail/CQ/cq04_param.
        if (!slang_uhdm::slangVerdict853() && slang_uhdm::lawOn(853, "R11U853_SLANGEXC_OFF")) {
            fprintf(stderr, "slang-uhdm: exception: %s (in slang's compilation, before the export)\n",
                    e.what());
            return 5;
        }
        fprintf(stderr, "slang-uhdm: error: %s\n", e.what());
        return 3;
    }
}
