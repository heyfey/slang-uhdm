//------------------------------------------------------------------------------
//! @file LawState.h
//! @brief The per-pass state the landed laws keep between emitter calls
//
// One section per pass that needs state (a registry, a memo, a record
// type), in pass order; the law names and their cases are in
// tests/LAWS.md and each pass's tools/probe/r11uNNNrepro/README.md.
// New passes add their state here (or keep it static in the owning
// .cpp); there are no per-pass headers.
//
// SPDX-License-Identifier: MIT
//------------------------------------------------------------------------------
#pragma once
#include <algorithm>
#include <array>
#include <cctype>
#include <cstdio>
#include <cstdlib>
#include <map>
#include <optional>
#include <set>
#include <slang/ast/Compilation.h>
#include <slang/numeric/SVInt.h>
#include <string>
#include <string_view>
#include <tuple>
#include <uhdm/BaseClass.h>
#include <uhdm/Serializer.h>
#include <uhdm/uhdm.h>
#include <uhdm/uhdm_forward_decl.h>
#include <uhdm/uhdm_types.h>
#include <unistd.h>
#include <unordered_map>
#include <unordered_set>
#include <tuple>
#include <utility>
#include <vector>
#include "slang/parsing/LexerFacts.h"
#include "slang/text/SourceLocation.h"
#include "LawSwitch.h"

namespace UHDM {
class ref_typespec;
class ref_obj;
class variables;
class foreach_stmt;
class ref_var;
class typespec;
class BaseClass;
}

namespace slang_uhdm {

// ---- pass 223 (tests/LAWS.md; tools/probe/r11u223repro) ----
// v11u223 (the adversarial verification of r11u223,
// tools/probe/v11u223repro/README.md): every refinement reads its own
// R11V223_<NAME>_OFF switch; R11V223_OFF drops all of them, R11U223_OFF drops
// them with the laws they refine.
// § tfArgScalarTdWriter223 — every subroutine formal whose data type is
// written as a bare type identifier, with that identifier's source range, in
// emission order (TaskFuncEmit records, the design-final pass in
// UhdmExporter::exportDesign reads; a vector, so the copies it mints follow
// emission order, never an address order).  The storage is reserved once (one
// mapping, never reallocated): a vector grown by push_back during emission
// frees and re-allocates heap blocks, which moved the heap addresses of later
// UHDM objects, and § refFullNameThroughNamedExpr175 (ExprEmit, the sister's
// ground) iterates Serializer::AllObjects() in ADDRESS order while registering
// fresh full-name strings, so the symbol table's tail order became a coin
// (BuildUVMPkg default: 4 of 16 concurrent draws on the unreserved draft, 0 of
// 16 reserved; 0 of 16 on the base binary; README section 9).
inline std::vector<std::pair<UHDM::ref_typespec*, slang::SourceRange>>& formalTdTokHeap223() {
    static std::vector<std::pair<UHDM::ref_typespec*, slang::SourceRange>> v = [] {
        std::vector<std::pair<UHDM::ref_typespec*, slang::SourceRange>> r;
        r.reserve(1u << 16);
        return r;
    }();
    return v;
}
// § formalRegNoHeap223v (v11u223, the adversarial verification of r11u223) —
// the reserved heap vector above did not keep MiniAmiq deterministic: its one
// 1.5 MB reservation, made at the first recorded formal DURING emission, still
// changed the heap state ahead of § refFullNameThroughNamedExpr175's
// address-order walk (ParamEmit drainPaNameCopySrc38, which runs before the
// design-final pass that reads this registry), and MiniAmiq default drew two
// hashes 8 : 8 in 16 concurrent draws on the law binary (identical uhdm-dump,
// 100 symbol-table tail strings of that family reordered) where the base
// binary and the law binary under R11U223_OFF drew one hash in 32 of 32 and 16
// of 16 (tools/probe/v11u223repro/README.md).  The registry now lives in
// static storage (no allocation at all during emission; entries beyond its
// capacity spill to the heap vector in the same order), so emission's heap
// traffic is the base's.  Switch R11V223_DETREG_OFF (the reserved heap
// vector of r11u223, R11V223_OFF with every v11u223 refinement).
struct FormalTdReg223 {
    using E = std::pair<UHDM::ref_typespec*, slang::SourceRange>;
    static constexpr size_t kCap = 1u << 16;
    E fixed[kCap];
    size_t n = 0;
    int heapMode = -1;
    void push_back(const E& e) {
        if (heapMode < 0)
            heapMode = lawFixOn(223, "R11V223_DETREG_OFF") ? 0 : 1;
        if (heapMode == 1 || n >= kCap)
            formalTdTokHeap223().push_back(e);
        else
            fixed[n++] = e;
    }
    // Emission order: the static entries, then the spilled (or heap-mode) ones.
    template <typename F>
    void forEach(F&& f) {
        for (size_t i = 0; i < n; i++)
            f(fixed[i]);
        for (auto& e : formalTdTokHeap223())
            f(e);
    }
};
inline FormalTdReg223& formalTdTok223() {
    static FormalTdReg223 reg;
    return reg;
}

// ---- pass 225 (tests/LAWS.md; tools/probe/r11u225repro) ----
} // namespace slang_uhdm
#include <utility>
#include <vector>
namespace slang_uhdm {
// § initHierFillKept225 — the declared signals whose packed range carries a
// substituted struct-member path (§ initHierAtRefToken225's site records them,
// ModuleEmit's unbased-fill fold reads them): (declaring scope, name).  Empty
// (no heap block) until the substitution fires, so a design it never reaches
// allocates nothing here (§ formalRegNoHeap223v's lesson: an allocation during
// emission moves later objects' addresses, and § refFullNameThroughNamedExpr175
// registers names in address order).
inline std::vector<std::pair<const void*, std::string>>& initHierOwners225() {
    static std::vector<std::pair<const void*, std::string>> v;
    return v;
}
inline bool initHierOwner225(const void* sc, std::string_view n) {
    for (auto& e : initHierOwners225())
        if (e.first == sc && e.second == n)
            return true;
    return false;
}
} // namespace slang_uhdm
namespace slang_uhdm {
// § fillSymbolicRootOnly225v (v11u225, the adversarial verification of r11u225):
// the refinements' switches.  R11V225_OFF drops every one of them.

// ---- pass 228 (tests/LAWS.md; tools/probe/r11u228repro) ----
} // namespace slang_uhdm

// v11u228 (the adversarial verification of r11u228,
// tools/probe/v11u228repro/README.md): the refinements read their own
// R11V228_<LAW>_OFF switches; R11V228_OFF drops them all (r11u228's bytes).
// Their firings trace to the same R11U228_TRACE file, law names ending `228v`.
namespace slang_uhdm {
inline void trv228(const char* law, const std::string& detail = std::string()) {
    lawTrace(228, law, detail);
}

// ---- pass 231 (tests/LAWS.md; tools/probe/r11u231repro) ----
} // namespace slang_uhdm

// § cloneAliasTargetOwnCopy231's record: the typedef-alias refs
// § cloneAliasFormalOwnChain214 (TaskFuncEmit) gives an import clone's formal
// copy, filled at emission and read design-final (UhdmExporter).
#include <vector>
namespace slang_uhdm {
inline std::vector<void*>& r231CloneAliasRefs() {
    static std::vector<void*> v;
    return v;
}
} // namespace slang_uhdm

// § oobClassTdFirstClassKey231's record: (the out-of-body definition's formal
// ref_typespec, the bare type name written there),
// filled at emission (TaskFuncEmit), read design-final (UhdmExporter).
#include <string>
#include <utility>
namespace slang_uhdm {
inline std::vector<std::pair<void*, std::string>>& r231OobClassTdRefs() {
    static std::vector<std::pair<void*, std::string>> v;
    return v;
}

// ---- pass 236 (tests/LAWS.md; tools/probe/r11u236repro) ----
// v11u236 (the adversarial verification, tools/probe/v11u236repro/README.md):
// each refinement reads its own R11V236_<X>_OFF; R11V236_OFF (or R11U236_OFF)
// drops all of them.
// § pkgDefPatSubstShared236 (ExprEmit pkgPatSubstValue arm, ParamEmit
// emitParameters): set while the declaring package's definition listing
// (AllPackages, not topView, not an import) emits a parameter's initializer;
// the map holds the one copy per substituted source object.
inline bool& pkgDefPatShare236() {
    static bool on = false;
    return on;
}
// § pkgDefPatHomeOnly236v (v11u236): the declaring package's scope (slang
// Scope*) while pkgDefPatShare236() is set; a read shares only when every
// parameter it names is declared in this scope.
inline const void*& pkgDefPatShareScope236() {
    static const void* sc = nullptr;
    return sc;
}
inline std::map<const void*, void*>& pkgDefPatShareMemo236() {
    static std::map<const void*, void*> m;
    return m;
}

// ---- pass 238 (tests/LAWS.md; tools/probe/r11u238repro) ----
// v11u238 (the adversarial verification, tools/probe/v11u238repro/README.md):
// each refinement reads its own R11V238_<NAME>_OFF; R11V238_OFF drops all of
// them, and R11U238_OFF drops them with the laws they refine.
// § cloneForIncBindsHomeVar238 (StmtEmit ForLoop arm, drained in ParamEmit
// drainPaNameCopySrc38): a for-header loop variable -> the HOME listing's
// emitted object (the last and the first emission outside any import clone),
// and the import clones' loop-variable references waiting for it.
inline std::map<const slang::ast::Symbol*, UHDM::variables*>& homeForVar238() {
    static std::map<const slang::ast::Symbol*, UHDM::variables*> m;
    return m;
}
inline std::map<const slang::ast::Symbol*, UHDM::variables*>&
homeForVarFirst238() {
    static std::map<const slang::ast::Symbol*, UHDM::variables*> m;
    return m;
}
struct CloneForIncRef238 {
    UHDM::ref_obj* ref;
    const slang::ast::Symbol* sym;
    bool classClone;  // an out-of-body class method's clone: the FIRST home
                      // emission (the class listing), else the LAST
};
inline std::vector<CloneForIncRef238>& cloneForIncRefs238() {
    static std::vector<CloneForIncRef238> v;
    return v;
}
// § foreachClassPropStringTsShared238: loop-variable ref_typespecs left to
// pendingLoopVarTs9's mirror; ParamEmit drainShareDefParamTs gives any the
// mirror missed the old fresh string_typespec.
inline std::vector<UHDM::ref_typespec*>& deferredStrTs238() {
    static std::vector<UHDM::ref_typespec*> v;
    return v;
}

// ---- pass 248 (tests/LAWS.md; tools/probe/r11u248repro) ----
// v11u248 (adversarial verification of r11u248): every fix reads its own
// R11V248_<FIX>_OFF switch; R11V248_OFF drops all of them (R11U248_OFF still
// restores the base's bytes: each fix lives inside a law's branch).
// § callArgCopyElabNearestOp248v: true while the exporter writes the
// --elabuhdm view (set by ParamEmit before drainCallArgCopyTs246).
inline bool& callArgCopyElabView248v() {
    static bool b = false;
    return b;
}
// § cloneLoopVarClassPropStringTs248: a shared clone loop variable whose
// property typespec is bound only by the class listing's drain (mirrored by
// pendingLoopVarTs9); ParamEmit drainShareDefParamTs gives any the mirror
// missed the base's unsupported placeholder, named and located as the
// shared object.
inline std::vector<std::pair<UHDM::ref_typespec*, UHDM::ref_var*>>& deferredCloneStrTs248() {
    static std::vector<std::pair<UHDM::ref_typespec*, UHDM::ref_var*>> v;
    return v;
}

// ---- pass 249 (tests/LAWS.md; tools/probe/r11u249repro) ----
// § unitDynArrTd249 / § modDynArrTd249 — set by a typedef writer around its
// buildUnpackedArrayTypedefTs call to ask the builder's dynamic-container
// branch for the kind-marker range (defined in TypeEmit.cpp).
extern bool g249DynRangeReq;
// ---------------------------------------------------------------- pass 635
// § pkgScopedVecMemberElemShares635 — the element refs of a package-scoped
// vector member (`pkg::t [d]`) and the alias they name; rebound to the
// package's ELABORATED typedef once every package listing is out (the def
// listing of a later package is built before an earlier one's top listing).
inline std::vector<std::pair<void*, const void*>>& pkgScopedElem635() {
    static std::vector<std::pair<void*, const void*>> v;
    return v;
}

}  // namespace slang_uhdm
namespace slang::ast {
class TypeAliasType;
}
namespace slang_uhdm {
// The one-dimension dynamic / queue / associative typedef shapes the two
// writers list (TypeEmit.cpp).
bool unitDynTdShape249(const slang::ast::TypeAliasType& ta);

// ---- pass 251 (tests/LAWS.md; tools/probe/r11u251repro) ----
// § regTdArrElabIsNet251 — the elaborated array_vars ModuleEmit placed among
// the nets (the design-final $unit typedef pass leaves their typespec
// unfolded: the net branch reads the typedef's own typespec).
extern std::unordered_set<const void*> g251RegNetVars;

// ---- pass 255 (tests/LAWS.md; tools/probe/r11u255repro) ----
// § fwWinnerListedObject255's record: every object § bareTdNameFirstWriterWins98
// handed out (fwWinnerTs98) with the winning TypeAliasType symbol, in emission
// order; drained design-final in UhdmExporter.
inline std::vector<std::pair<void*, const void*>>& r255Fw98() {
    static std::vector<std::pair<void*, const void*>> v;
    return v;
}

// ---- pass 258 (tests/LAWS.md; tools/probe/r11u258repro) ----
// § cloneLoopVarAssocIdxTs258: the clone's shared loop-variable object of a
// foreach over an associative array whose index is not a class, string or int
// gets the index typespec only after UhdmExporter's clone-body member binder
// (§ pkgCloneMember10) has run, at the head of ParamEmit
// drainUnsizedBasedRhs106, and is parented there at its home foreach_stmt:
// golden's DeepClone resolved the body's `range.min` while the shared object
// was still unresolved, so the member reference stays unbound.
struct AssocIdx258 {
    UHDM::ref_typespec* rt = nullptr;
    UHDM::typespec* ts = nullptr;
    UHDM::ref_var* sh = nullptr;
    std::string key;
};
inline std::vector<AssocIdx258>& deferredAssocIdxTs258() {
    static std::vector<AssocIdx258> v;
    return v;
}
// The HOME foreach_stmt of every non-copy foreach, by the foreach keyword's
// location: [0] the definition-view listing's, [1] the elaborated body's.
inline std::map<std::string, std::pair<UHDM::foreach_stmt*, UHDM::foreach_stmt*>>& homeForeach258() {
    static std::map<std::string, std::pair<UHDM::foreach_stmt*, UHDM::foreach_stmt*>> m;
    return m;
}

// ---- pass 263 (tests/LAWS.md; tools/probe/r11u263repro) ----
}  // namespace slang_uhdm

// v11u263 (adversarial verification of r11u263,
// tools/probe/v11u263repro/README.md): every refinement reads its own
// R11V263_<FIX>_OFF switch; R11V263_OFF drops all of them (the law's bytes);
// R11U263_OFF still restores the base's bytes.
namespace slang_uhdm {

// ---- pass 266 (tests/LAWS.md; tools/probe/r11u266repro) ----
// § sgnLitElabFreshIntTs266: the parameters the law marked (ParamEmit), read
// back at the generate-scope fold sites (ExprEmit).
inline std::set<const void*>& sgnLit266() {
    static std::set<const void*> s;
    return s;
}

// ---- pass 269 (tests/LAWS.md; tools/probe/r11u269repro) ----
// § retTopRangeOwnPkg269: the elaborated package object whose subroutine's
// per-reference return-name local ModuleEmit drainFuncRet is compiling (null
// everywhere else); TypeEmit's package-parameter range binding reads it.
inline const void* retTopPkg269 = nullptr;
// v11u269 (the adversarial verification of r11u269,
// tools/probe/v11u269repro/README.md): every refinement reads its own
// R11V269_<FIX>_OFF switch; R11V269_OFF drops all of them (the law's bytes),
// R11U269_OFF still drops the laws and the refinements together (pristine).

// ---- pass 270 (tests/LAWS.md; tools/probe/r11u270repro) ----
// (r11u272: the r11v270On helper pre-written here for a verifier that wrote
// no fix was never called; removed, v11u270repro README's finding.)
// the trace is on: callers build their detail strings only then (no heap
// traffic while the design is emitted when it is off)
}  // namespace slang_uhdm

namespace slang_uhdm {
// § insideSetParamFoldKeepsPa270 — the design-final half (defined in
// ExprEmit.cpp, called from ParamEmit's drainPaNameCopySrc38).
void insideSetParamPaDrain270();
// § insideSetParamFoldKeepsPa270 — the case-inside item record (StmtEmit).
void insidePaRecordCase270(const slang::ast::Expression& member, UHDM::BaseClass* e,
                           const UHDM::BaseClass* op);
// § enumAliasCastBindsImportCopy270 — the casts ExprEmit recorded (read by
// ParamEmit's drainPaNameCopySrc38).
size_t enumAliasCastN270();
void enumAliasCastRec270(size_t i, UHDM::ref_typespec*& rt,
                         const slang::ast::Symbol*& sym);

// ---- pass 272 (tests/LAWS.md; tools/probe/r11u272repro) ----
// the trace is on: callers build their detail strings only then (no heap
// traffic while the design is emitted when it is off)
}  // namespace slang_uhdm

namespace slang_uhdm {
// § leftoverTsCopyPerElabUse272 — the record: the elaborated param_assigns
// whose value is the parameter's default written as a bare or
// package-qualified parameter name (ParamEmit emitParameters).
void lotsValueCopyRec272(const UHDM::BaseClass* pa);
bool lotsValueCopy272(const UHDM::BaseClass* pa);

// ---- pass 275 (tests/LAWS.md; tools/probe/r11u275repro) ----
// v11u275 (the adversarial verification of r11u275,
// tools/probe/v11u275repro/README.md): each refinement reads its own
// R11V275_<FIX>_OFF switch; R11V275_OFF drops all of them, giving the
// law's bytes (R11U275_OFF still gives the base's).
// § defNetTpPatKeepsActual275v (UhdmExporter.cpp): after the ElaboratorListener.
void defNetTpPatKeepActual275v();

// ---- pass 278 (tests/LAWS.md; tools/probe/r11u278repro) ----
}  // namespace slang_uhdm

// v11u278 (adversarial verification of r11u278): the verifier's refinements
// read their own R11V278_<FIX>_OFF switch; R11V278_OFF drops all of them
// (giving the r11u278 law's bytes) and R11U278_OFF still drops everything.
namespace slang_uhdm {

// ---- pass 280 (tests/LAWS.md; tools/probe/r11u280repro) ----
}  // namespace slang_uhdm

// § hpMemVarSelNamesFinal280: ExprEmit's design-final drain, called at the
// end of ParamEmit's drainShareDefParamTs.
namespace slang_uhdm {
void hpMemVarSelNamesDrain280();

// ---- pass 282 (tests/LAWS.md; tools/probe/r11u282repro) ----
// v11u282 (the adversarial verification of r11u282,
// tools/probe/v11u282repro/README.md): a refinement reads its own
// R11V282_<X>_OFF switch; R11V282_OFF drops every refinement (the law's
// bytes), R11U282_OFF still drops the law with it (pristine's bytes).
}  // namespace slang_uhdm

// ExprEmit's design-final drain of the generate-scope fold names, called at
// the end of ParamEmit's drainShareDefParamTs (after pass 280's).
namespace UHDM { class Serializer; }
namespace slang_uhdm {
void foldTsNameFinalDrain282(UHDM::Serializer& s);

// ---- pass 284 (tests/LAWS.md; tools/probe/r11u284repro) ----
// The verifier's refinements (v11u284, tools/probe/v11u284repro/README.md):
// R11V284_<X>_OFF each, R11V284_OFF all; R11U284_OFF still drops everything.
}  // namespace slang_uhdm

// ExprEmit's design-final drain of the generate-scope fold names, called at
// the end of ParamEmit's drainShareDefParamTs (after pass 280's).
namespace UHDM { class Serializer; }
namespace slang_uhdm {
void foldTsNameFinalDrain282(UHDM::Serializer& s);
}  // namespace slang_uhdm

namespace slang_uhdm {
// § pkgAliasTdRefNameByParent284: the package alias-of-typedef listing
// objects' Typedef_alias references (ParamEmit emitPackage), with the alias
// symbol and the package name, named design-final in drainShareDefParamTs.
struct PkgAliasRec284 {
    UHDM::ref_typespec* ref = nullptr;
    const void* alias = nullptr; // const slang::ast::TypeAliasType*
    std::string pkg;
};
inline std::vector<PkgAliasRec284>& pkgAliasRecs284() {
    static std::vector<PkgAliasRec284> v;
    return v;
}
// § pkgTdNamedDimsElemByChain284: FACE 3's listing objects (L, built by
// buildTdOfNamedDims111), whose Elem reference is named by its final chain.
inline std::vector<UHDM::logic_typespec*>& namedDimsListings284() {
    static std::vector<UHDM::logic_typespec*> v;
    return v;
}
// § f3ParamCopyDeep284: every FACE 3 listing object L built (a set, read by
// makeParamTs's elaborated-parameter copy).
inline std::set<const UHDM::typespec*>& namedDimsSet284() {
    static std::set<const UHDM::typespec*> v;
    return v;
}
// § hpSelPortConnFoldChain284: the references of package-parameter folds
// named after a hier_path select (ExprEmit), named design-final when their
// chain runs through a port.
inline std::vector<const UHDM::ref_typespec*>& hpSelFoldRefs284() {
    static std::vector<const UHDM::ref_typespec*> v;
    return v;
}
// UHDM's BaseClass::ComputeFullName (protected there): the name the
// VpiFullName getter gives an object that stores none, from its parent chain.
inline std::string chainFullName284(const UHDM::BaseClass* self) {
    std::vector<std::string_view> names;
    const UHDM::BaseClass* parent = self;
    const UHDM::BaseClass* child = nullptr;
    bool column = false;
    while (parent) {
        const UHDM::BaseClass* ap = parent->VpiParent();
        auto pt = parent->UhdmType();
        auto apt = ap ? ap->UhdmType() : UHDM::uhdmunsupported_stmt;
        if (pt == UHDM::uhdmdesign)
            break;
        if (pt == UHDM::uhdmpackage || pt == UHDM::uhdmclass_defn)
            column = true;
        std::string_view name = parent->VpiName().empty() ? parent->VpiDefName() : parent->VpiName();
        bool skip = apt == UHDM::uhdmref_obj || pt == UHDM::uhdmmethod_func_call ||
                    pt == UHDM::uhdmmethod_task_call || pt == UHDM::uhdmfunc_call ||
                    pt == UHDM::uhdmtask_call || pt == UHDM::uhdmsys_func_call ||
                    pt == UHDM::uhdmsys_task_call;
        if (child) {
            auto ct = child->UhdmType();
            if ((ct == UHDM::uhdmbit_select && pt == UHDM::uhdmport) ||
                (ct == UHDM::uhdmref_obj &&
                 (pt == UHDM::uhdmbit_select || pt == UHDM::uhdmindexed_part_select ||
                  pt == UHDM::uhdmhier_path)))
                skip = true;
        }
        if (!name.empty() && !skip)
            names.push_back(name);
        child = parent;
        parent = parent->VpiParent();
    }
    std::string f;
    for (int i = (int)names.size() - 1; i >= 0; --i) {
        f += names[i];
        if (i)
            f += column ? "::" : ".";
    }
    return f;
}

// ---- pass 286 (tests/LAWS.md; tools/probe/r11u286repro) ----
// The verifier's refinements (v11u286): R11V286_<X>_OFF each; R11U286_OFF
// drops them with the laws.
// § elabCastKeyBindsDefNet286: the definition listing's minted cast-pattern
// key wires, by (definition name, key name).
inline std::map<std::pair<std::string, std::string>, UHDM::logic_net*>& castKeyDefNets286() {
    static std::map<std::pair<std::string, std::string>, UHDM::logic_net*> m;
    return m;
}
// The wires an elaborated instance minted under the definition's name, not
// yet adopted by the definition listing.
inline std::set<UHDM::logic_net*>& castKeyAdopt286() {
    static std::set<UHDM::logic_net*> v;
    return v;
}

// ---- pass 287 (tests/LAWS.md; tools/probe/r11u287repro) ----
// § pvRecvBodyParamTs287: (the constant's ref_typespec, the receiver's
// ParameterSymbol), bound design-final to that parameter's elaborated typespec.
inline std::vector<std::pair<void*, const void*>>& pvRecvTs287() {
    static std::vector<std::pair<void*, const void*>> v;
    return v;
}
// § pvPatFlattenTsUnparented287: the port-view pattern operations'
// ref_typespecs, unparented and unnamed design-final.
inline std::vector<const void*>& pvFlatTs287() {
    static std::vector<const void*> v;
    return v;
}

// ---- pass 288 (tests/LAWS.md; tools/probe/r11u288repro) ----
}  // namespace slang_uhdm
// § randWithCallParentByConsumer288: every with-form scope randomize
// method_func_call § scopeRandomizeIsBareCall116 mints, with its constraint
// and the parent its emitExpr call was handed.
#include <vector>
#include <uhdm/uhdm.h>
namespace slang_uhdm {
struct RzRec288 {
    UHDM::method_func_call* mfc;
    UHDM::constraint* cons;
    UHDM::any* parent0;
};
inline std::vector<RzRec288>& rzWith288() {
    static std::vector<RzRec288> v;
    return v;
}
// The call's identifier-list arguments as Surelog's compileTfCallArguments
// leaves them under a parented call: no stored full name, so the name is the
// parent chain's (bareArgName116 stored the bare name on the parentless call).
inline void rzScopeArgs288(UHDM::method_func_call* m) {
    if (auto* args = m->Tf_call_args())
        for (auto* a : *args)
            if (a && a->UhdmType() == UHDM::uhdmref_obj) {
                auto* r = (UHDM::ref_obj*)a;
                if (r->VpiFullName() == r->VpiName())
                    r->VpiFullName("");
            }
}
inline bool rzIsRec288(const UHDM::any* o) {
    if (!o || o->UhdmType() != UHDM::uhdmmethod_func_call)
        return false;
    for (auto& r : rzWith288())
        if (r.mfc == o)
            return true;
    return false;
}
// design-final, from ParamEmit's drain list (ExprEmit holds the law).
void rzWithParentDrain288();
// v11u288 (the adversarial verification of r11u288): the verifier's
// refinements read R11V288_<X>_OFF, R11V288_OFF drops them all (giving the
// law's bytes) and R11U288_OFF still drops the whole pass.
// § rzMemberNoReparentDefView288v: whether this run writes the elaborated
// view (--elabuhdm), set by ParamEmit before rzWithParentDrain288 runs.
inline bool& rzElabView288v() {
    static bool v = false;
    return v;
}

// ---- pass 290 (tests/LAWS.md; tools/probe/r11u290repro) ----
// v11u290 (adversarial verification of r11u290): the verifier's
// refinements read r11v290On; R11V290_OFF drops them all (the law's bytes),
// R11U290_OFF still drops every law and refinement (pristine's bytes).
//   R11V290_SHAREOPND_OFF  § misevalShareOperandOnly290v (ExprEmit.cpp, § elabMisevalCompositeShares290)
//   R11V290_OVSIBOP_OFF    § ovCloneChainSiblingOperand290v (ParamEmit.cpp + ExprEmit.cpp + TypeEmit.cpp drain)
//   R11V290_WRITERKIND_OFF § pkgTdPackedWriterKindOrder290v (ModuleEmit.cpp, materializeDefNetTs)
//   R11V290_SPLICEOPND_OFF § ovSpliceTopOperandStaysHome290v (TypeEmit.cpp, § elabOvSpliceTopCopy290's branch)
//   R11V290_SPLICESW_OFF   § spliceChainSwitchOwnOnly290v (TypeEmit.cpp, drainMisevalSpliceChain290; switch semantics only)
// § ovCloneChainSiblingOperand290v — set beside misevalOvRhs290(): true when
// another parameter of the overridden parameter's own body reads it as an
// operand of an operator (through operators only).
inline bool& misevalOvSibOp290v() {
    static bool v = false;
    return v;
}
// § elabOvMisevalCloneChain290 — set while an ELABORATED parameter's Rhs
// is emitted on the § elabOvMisevalNoFold road (the override actual's
// tree, siblings substituted from the PARENT scope), read by
// § elabMisevalRefSubst.
inline bool& misevalOvRhs290() {
    static bool v = false;
    return v;
}
// § elabOvSpliceTopCopy290 — how deep the § elabVarRangeMisevalSubst
// splice is (0: the bound names the parameter itself).
inline int& misevalSpliceDepth290() {
    static int d = 0;
    return d;
}
// Defined in TypeEmit.cpp: register a spliced / cloned tree whose
// references are named design-final from their parent chain (force 0: an
// empty or bare stored name; 1: any stored name, and the ref_typespecs, for
// a clone that copied names; 2: any stored name, references only).
void noteMisevalSplice290(UHDM::any* e, int force = 0);
void noteMisevalCopyNames290(UHDM::any* c, const UHDM::any* src);

// ---- pass 300 (tests/LAWS.md; tools/probe/r11u300repro) ----
// v11u300 (adversarial verification of r11u300): the verifier's refinement
//   § retShareActualFoldAbstain300v R11V300_ACTFOLD_OFF (ExprEmit, inside the
//                                      law's site); R11V300_OFF drops it and
//                                      gives the law's bytes, R11U300_OFF still
//                                      gives pristine's.  Its firing traces as
//                                      `ACTFOLD300V <caller>-><callee> <why>`.
// § pkgRetCallFoldSharesCalleeRet300's registry: the expression object a
// direct `return` of a package function was emitted with in an ELABORATED
// (TopPackages) listing, keyed by (the listing's package object, the
// subroutine's home symbol); and, for the home package's own listing, by the
// symbol alone (a package-qualified call into another package reads that one).
inline std::map<std::pair<const void*, const void*>, UHDM::any*>& retCondReg300() {
    static std::map<std::pair<const void*, const void*>, UHDM::any*> m;
    return m;
}
inline std::map<const void*, UHDM::any*>& retCondHome300() {
    static std::map<const void*, UHDM::any*> m;
    return m;
}

// ---- pass 302 (tests/LAWS.md; tools/probe/r11u302repro) ----
// § pkgPatLeftoverSrcPkgListing302's record: a package parameter's elaborated
// Rhs object in the package's OWN (TopPackages) listing, keyed by its symbol.
inline std::map<const void*, UHDM::any*>& pkgOwnElabRhs302() {
    static std::map<const void*, UHDM::any*> m;
    return m;
}
// § elabImpSelFlatKeepsParent302's record: `pkg::NAME` of every package
// pattern parameter § modDefImportPkgSelFlat60 flattened in a DEF import copy.
inline std::set<std::string>& impSelFlat302() {
    static std::set<std::string> m;
    return m;
}
// § modFnLitLeftoverAtLiteral302's record: every emitted copy (emission
// order) of a literal assignment right side in a non-package subroutine,
// keyed by the slang right-side expression.
inline std::map<const void*, std::vector<UHDM::any*>>& modFnBodyLit302() {
    static std::map<const void*, std::vector<UHDM::any*>> m;
    return m;
}
// § modFnLitLeftoverValueGate302v's record: the folded member bits each
// minted leftover constant was cut from (makeMemLeftConst's slice), keyed by
// the minted constant.
inline std::map<const void*, slang::SVInt>& mintSlice302v() {
    static std::map<const void*, slang::SVInt> m;
    return m;
}


// ---- pass 492 (tests/LAWS.md; tools/probe/r11u492repro) ----
// § tfArgQualVecTdShared492's registry: every subroutine formal whose data
// type is written package-qualified (`p::t`) and names a package typedef of a
// scalar or vector kind, in emission order: the formal's ref_typespec, the
// written NamedType syntax, the typedef (a slang TypeAlias), and whether the
// formal is an ANSI port (a writer of the typedef's object) or a body
// declaration (`input p::t a;`, bound only).  Static storage, no allocation
// during emission (§ formalRegNoHeap223v's lesson); entries beyond the
// capacity spill to the heap vector in the same order.
struct QualVecTdFormal492 {
    UHDM::ref_typespec* rt = nullptr;
    const void* tsyn = nullptr;
    const void* td = nullptr;
    bool ansi = false;
};
inline std::vector<QualVecTdFormal492>& qualVecTdHeap492() {
    static std::vector<QualVecTdFormal492> v;
    return v;
}
struct QualVecTdReg492 {
    static constexpr size_t kCap = 1u << 12;
    QualVecTdFormal492 fixed[kCap];
    size_t n = 0;
    void push_back(const QualVecTdFormal492& e) {
        if (n >= kCap)
            qualVecTdHeap492().push_back(e);
        else
            fixed[n++] = e;
    }
    bool empty() const { return n == 0; }
    template <typename F>
    void forEach(F&& f) {
        for (size_t i = 0; i < n; i++)
            f(fixed[i]);
        for (auto& e : qualVecTdHeap492())
            f(e);
    }
};
inline QualVecTdReg492& qualVecTd492() {
    static QualVecTdReg492 reg;
    return reg;
}

// § pkgRetTopArgTsImportClone492's record: a bare call in an elaborated
// package listing of a function an import clone stands for, the clone, the
// home function's elaborated twin the actuals were stamped from, and the
// objects stamped (empty, no heap block, until the law fires).
struct QualRetClone492 {
    UHDM::tf_call* call = nullptr;
    UHDM::task_func* clone = nullptr;
    UHDM::task_func* home = nullptr;
    std::vector<UHDM::typespec*> stamped;
};
inline std::vector<QualRetClone492>& retArgClone492() {
    static std::vector<QualRetClone492> v;
    return v;
}

// § untypedOvLitSize499's record: the elaborated param_assign rows of an
// untyped parameter (ParamEmit emitParameters), drained last.
inline std::vector<UHDM::param_assign*>& untypedOvRows499() {
    static std::vector<UHDM::param_assign*> v;
    return v;
}

// § bitsKeptArgBindsNet500's record: the bare `ref_obj` argument of a
// definition-view parameter's kept `$bits(<signal>)`, the signal and its
// instance body; bound to the definition's net in the tail drain.
struct BitsKeptArg500 {
    UHDM::ref_obj* ref = nullptr;
    const slang::ast::Symbol* sym = nullptr;
    const slang::ast::InstanceBodySymbol* body = nullptr;
};
inline std::vector<BitsKeptArg500>& bitsKeptArgs500() {
    static std::vector<BitsKeptArg500> v;
    return v;
}

// § classStaticCallBinds501's record: the func_calls the v1.88 class_scope arm
// minted, so a module port's call HighConn does not list their CLASS function
// on the enclosing module (golden SC sc36: no vpiTaskFunc there).
inline std::set<const UHDM::any*>& clsCalls501() {
    static std::set<const UHDM::any*> v;
    return v;
}

// § classStaticCallBinds501, verifier fix (v11u501, R11V501_NAMEBIND_OFF):
// bindPendingClassMethodCalls finds the method BY NAME
// (CompileDesign.cpp:298-305, `t->VpiName() == p.methodName`), so a class
// method Surelog wrote NAMELESS (`static function automatic int fact`, golden
// v11u501 VA va28: `function: (work@U)` with no vpiName) is never linked.
// True when the v1.88 call `call` may take `tf` as its callee.
inline bool clsBindName501(const UHDM::any* call, const UHDM::any* tf,
                           bool fixEnabled) {
    if (!call || !tf || !fixEnabled || !clsCalls501().count(call))
        return true;
    std::string_view n = call->VpiName();
    size_t k = n.rfind("::");
    std::string_view m = k == std::string_view::npos ? n : n.substr(k + 2);
    return tf->VpiName() == m;
}

// ---- pass 503 (r11u503) ----
// § xzLitWidens503's record: the elaborated parameter constants the v1.88
// x/z widening rewrote, whose width the § elabUnszXzTypedAdjust427 drain
// re-applies even under a whole-Rhs reader (the reader's adjustSize finds
// the constant already at its width and leaves it).
inline std::set<const UHDM::any*>& xzWidened503() {
    static std::set<const UHDM::any*> v;
    return v;
}

// ---- pass 505 (r11u505) ----
// § timeLitModuleUnit505's index: one record per design-element extent of
// every syntax tree (a file buffer and its offset range), the nesting depth,
// and the time unit and precision (femtoseconds) a time literal inside it is
// scaled to.  `scaled` is false for every extent whose Surelog component has
// no DesignElement (a package, program, class, nested module, generate
// construct): a literal there takes the 1ns/1ns default.  Built once on the
// first time literal; the memo maps a literal's location to its pair.
struct TimeScope505 {
    uint32_t buf = 0;
    size_t lo = 0, hi = 0;
    int depth = 0;
    bool scaled = false;
    double unitFs = 1e6, precFs = 1e6;
};
inline std::vector<TimeScope505>& timeScopes505() {
    static std::vector<TimeScope505> v;
    return v;
}
inline bool& timeScopesBuilt505() {
    static bool b = false;
    return b;
}
inline std::map<std::pair<uint32_t, size_t>, std::pair<double, double>>&
timeScopeMemo505() {
    static std::map<std::pair<uint32_t, size_t>, std::pair<double, double>> m;
    return m;
}

// ---- pass 506 (r11u506) ----
// § paramSizeCastLogicTs506 / § dottedSizeCastLogicTs506 (ExprEmit.cpp, at
// sizeCastBareParam506), and their def-view generate twin in TypeEmit.cpp:
// the `[W - 1 : 0]` logic_typespec the laws mint around `widthRef`.
inline UHDM::logic_typespec* sizeCastRangeTs506(UHDM::Serializer& s,
                                                UHDM::any* widthRef) {
    auto* one = s.MakeConstant();
    one->VpiValue("UINT:1");
    one->VpiConstType(vpiUIntConst);
    one->VpiSize(64);
    auto* sub = s.MakeOperation();
    sub->VpiOpType(vpiSubOp);
    auto* ops = s.MakeAnyVec();
    ops->push_back(widthRef);
    ops->push_back(one);
    sub->Operands(ops);
    widthRef->VpiParent(sub);
    one->VpiParent(sub);
    auto* zero = s.MakeConstant();
    zero->VpiValue("UINT:0");
    zero->VpiConstType(vpiUIntConst);
    zero->VpiSize(64);
    auto* rng = s.MakeRange();
    rng->Left_expr(sub);
    rng->Right_expr(zero);
    sub->VpiParent(rng);
    zero->VpiParent(rng);
    auto* rv = s.MakeRangeVec();
    rv->push_back(rng);
    auto* lts = s.MakeLogic_typespec();
    lts->Ranges(rv);
    rng->VpiParent(lts);
    return lts;
}

// § pkgSizeCastRefBindsRhs506's record: the width refs minted inside a
// package, bound at design end to the Rhs of the package's param_assign of
// that name.
// The package listing whose parameters ParamEmit's emitParameters is writing
// (null outside a package).
inline UHDM::instance*& pkgParamListing506() {
    static UHDM::instance* v = nullptr;
    return v;
}
inline std::vector<std::pair<UHDM::ref_obj*, UHDM::instance*>>& pkgSizeCastRefs506() {
    static std::vector<std::pair<UHDM::ref_obj*, UHDM::instance*>> v;
    return v;
}

// § genCaseCallNameSpan509's verifier fix (v11u509, R11V509_NESTEDCALL_OFF):
// set while a case-generate's condition or item expression is emitted, so
// the call emitter can tell the OUTER call (located at its callee name)
// from a call nested in its arguments (golden keeps the whole-call span:
// `g(n_p)` 5:11-5:17 in `case (f(g(n_p)))`, attack case A/a19).
inline bool& caseCallOuter509v() {
    static bool v = false;
    return v;
}

// Pass 513 (r11u513) — § classCallParamClone513's record: every v1.88
// class-scope func_call whose unit class takes Surelog's clone road
// (bindPendingClassMethodCalls, CompileDesign.cpp:314-337), with the
// written parameter overrides, cloned and linked design-final.
struct ClsCallClone513 {
    UHDM::func_call* call = nullptr;
    const void* cls = nullptr;  // the unit class symbol (ClassType or GenericClassDef)
    std::string method;         // the final written identifier
    bool link = true;           // false: compiled after the bind ran (no clone, no link)
    std::vector<UHDM::any*> positional;      // ordered overrides, written order
    std::map<std::string, UHDM::any*> named; // named overrides
    bool unknownOv = false;  // an override this law does not model: no copy is made
    bool via501 = false;     // § classStaticCallBinds501 already linked the call
};
inline std::vector<ClsCallClone513>& clsCallClones513() {
    static std::vector<ClsCallClone513> v;
    return v;
}

// ---- pass 514 (r11u514) ----
// § ifaceClassTypeParamLeaks514: the definition-view type_parameter minted
// for an interface class's type parameter, keyed "<defName>\n<name>"; the
// LAST object registered for a name is shared into the elaborated listings
// (v11u514: Surelog writeElabParameters, UhdmWriter.cpp:471-499, erases the
// earlier same-named entry before pushing each definition type_parameter;
// § instTypeParamSharesDef120's post-pass leaves a listed definition object
// alone; grid v11u514repro VQ q09, q10).  Switch R11V514_TPLAST_OFF keeps
// the implementer's first-registered object.
inline std::map<std::string, UHDM::any*>& ifaceClsTp514() {
    static std::map<std::string, UHDM::any*> v;
    return v;
}

// Pass 516 (r11u516) — § evalFuncRetFillReached516's record: every module
// function's unbased-unsized `return` literal § retUnbasedSizing would fill,
// with the filled digits; § evalFuncLocalLitTs497's replay fills the ones its
// run reaches (TaskFuncEmit.cpp) and leaves the rest raw.
inline std::map<UHDM::constant*, std::string>& retFillDefer516() {
    static std::map<UHDM::constant*, std::string> m;
    return m;
}
}  // namespace slang_uhdm
namespace slang::ast {
class Expression;
}
namespace slang_uhdm {
// verifier fix R11V516_FOLD514_OFF (v11u516): every constant
// § constFuncFoldReturnTs514 (ParamEmit.cpp) typed with its function's return
// typespec, with that typespec; § paramFoldRetTs515's post-pass
// (TaskFuncEmit.cpp) re-types the ones its replay folded.
inline std::map<UHDM::constant*, const UHDM::typespec*>& funcFold514() {
    static std::map<UHDM::constant*, const UHDM::typespec*> m;
    return m;
}
// § caOpConstArgBare516's context: the right side of the continuous
// assignment being emitted (null outside one), set with contAssignView.
inline const slang::ast::Expression*& caRhs516() {
    static const slang::ast::Expression* e = nullptr;
    return e;
}

// Pass 517 (r11u517, verified and extended by v11u517) — § modTdElemElabCopy517's
// record: the ELABORATED element typespecs of an unpacked array declared over
// a module vector typedef.  Golden leaves them unparented (an elabTypespec
// clone, CompileType.cpp:2395), so the element-var builder must not parent
// them (emitArrayVar's `elemTs->VpiParent(reg)`).
inline std::set<const UHDM::typespec*>& tdElemElabCopies517() {
    static std::set<const UHDM::typespec*> v;
    return v;
}

// Pass 525 (r11u525) — § modTdElemRefParentName525's record: each module
// typedef Elem ref with the module-prefixed name it takes when its typedef
// logic_typespec ends up parented (resolved just before the database is saved,
// uhdm_main.cpp, because the parent is settled only after emission).
inline std::vector<std::tuple<UHDM::ref_typespec*, const UHDM::typespec*, std::string>>&
tdElemRefNames525() {
    static std::vector<std::tuple<UHDM::ref_typespec*, const UHDM::typespec*, std::string>> v;
    return v;
}

// Pass 525 verifier (v11u525, R11V525_GENINSTBIND_OFF) — the generate-block
// struct_nets that § genStructNetOwnRefUnbound525 keeps out of netMap; a
// gen-scope child instance's connections still see them (UhdmExporter
// emitGenScopes, genInstBind525v).
inline std::vector<std::pair<const slang::ast::Symbol*, UHDM::any*>>& genStructUnbound525v() {
    static std::vector<std::pair<const slang::ast::Symbol*, UHDM::any*>> v;
    return v;
}

// Pass 527 (r11u527) — § unrefIfacePortedDefListed527's record: the
// definition names of the unreferenced interface-ported modules whose def
// view the law listed (their port low_conns rebind to the def's own net).
inline std::set<std::string>& unrefIfaceDefs527() {
    static std::set<std::string> v;
    return v;
}

// § unitParamBoundElab527 (v11u527): the elaborated packed-bound constants
// whose syntax is a bare name resolving to a `$unit` parameter, and that
// parameter (recorded by makeTypespec, read by the post-pass).  Keyed by the
// constant's span: a later law may rebuild the range on a macro line, and the
// post-pass then reads another object at the same span.
inline std::string unitBoundKey527(const UHDM::any* c) {
    return std::string(c->VpiFile()) + ":" + std::to_string(c->VpiLineNo()) + ":" +
           std::to_string(c->VpiColumnNo()) + ":" + std::to_string(c->VpiEndLineNo()) + ":" +
           std::to_string(c->VpiEndColumnNo());
}
inline std::map<std::string, const slang::ast::Symbol*>& unitBoundElabSyn527() {
    static std::map<std::string, const slang::ast::Symbol*> v;
    return v;
}

// Pass 529 (r11u529) — § tdArrLocalBareVar529's record: the BARE array_var
// of a subroutine or block local typed by an unpacked-array typedef (no
// declarator dimension).  It is Surelog's compileVariable result itself, so
// the lifetime flag lands on it, not on an element (it has none).
inline std::set<const UHDM::any*>& tdArrBareLocals529() {
    static std::set<const UHDM::any*> v;
    return v;
}

// Pass 534 (r11u534) — § mdimRefConcatKeepsRef534's record: the elaborated
// param_assigns of a multi-dimensional packed parameter defaulted to the bare
// name of a multi-dimensional concatenation-valued parameter, and that
// reference (name, full name, span).  The design-final drain makes the Rhs the
// reference's `ref_obj`.
struct MdimRefKeep534 {
    UHDM::param_assign* pa;
    std::string name;
    std::string full;
    slang::SourceRange range;
};
inline std::vector<MdimRefKeep534>& mdimRefKeep534() {
    static std::vector<MdimRefKeep534> v;
    return v;
}

// Pass 533 (r11u533) — § caUnsizedParamReuseResize533's record: the
// parameter value constants an elaborated cont_assign reuse resized to its
// Lhs width.  The post-pass that restores the size -1 of an unsized based
// literal (§ unsizedBasedParamRhsSize106, ParamEmit) leaves them alone.
inline std::set<const UHDM::constant*>& unszParamReuse533() {
    static std::set<const UHDM::constant*> v;
    return v;
}

// Pass 536 (r11u536) — § connClog2ArgParamClone536's record: the cloned
// `$clog2` argument constants of elaborated port actuals and the param_assign
// Rhs each was cloned from.  The Rhs's typespec actual is attached after the
// listing is written (the deferred typespec patches), so the design-final
// drain clones that actual onto the copy's ref_typespec.
struct Clog2ArgClone536 {
    UHDM::constant* copy;
    const UHDM::constant* src;
};
inline std::vector<Clog2ArgClone536>& clog2ArgClone536() {
    static std::vector<Clog2ArgClone536> v;
    return v;
}

// Pass 538 (r11u538) — § pkgArrParamRefValue538's records: the param_assigns
// of an unpacked-array module parameter whose value is a package
// parameter's assignment pattern read through `p::NAME` (kind 0 definition
// default, 1 elaborated default, 3 elaborated override actual `p::NAME`), or
// the parent instance's parameter named by a bare override actual (kind 2,
// § unpArrOvParentClone538).  The design-final drain replaces each Rhs with
// a clone of the source tree.  `elabUarPa538()` maps an elaborated
// parameter's full name to its param_assign (kind 2's source).
struct UarPkgRef538 {
    UHDM::param_assign* pa;
    const slang::ast::Symbol* src;  // the package parameter (kinds 0, 1, 3)
    int kind;
    std::string name;               // the clone's ref_typespec name
    slang::SourceRange range;       // the top operation's span (kinds 0-2)
    std::vector<std::string> keys;  // kind 2: candidate parent full names
    uint32_t elemWidth;             // kind 1: the element's bit width
};
inline std::vector<UarPkgRef538>& uarPkgRef538() {
    static std::vector<UarPkgRef538> v;
    return v;
}
inline std::map<std::string, UHDM::param_assign*>& elabUarPa538() {
    static std::map<std::string, UHDM::param_assign*> v;
    return v;
}

// Pass 543 (r11u543) — § genBlkHoistNoTrig543's record: a generate block
// hoisted out of an unnamed parent whose own name did NOT trigger the splice
// keeps that parent as its instance parent in Surelog, so its
// gen_scope_array full name and its primitives' names run through the
// parent's path.  Maps the hoisted block to `<parent full>.<its name>`.
inline std::map<const void*, std::string>& genBlkNoTrig543() {
    static std::map<const void*, std::string> v;
    return v;
}
// § genBlkHoistTermPath543: every block the splice hoisted, mapped to its
// definition path `<parent full>.<spliced>.<its name>`, and the one whose
// gates are being listed (the body and that path) while emitGates runs.
inline std::map<const void*, std::string>& genBlkHoistDef543() {
    static std::map<const void*, std::string> v;
    return v;
}
inline std::pair<const void*, std::string>& genBlkHoistTermBody543() {
    static std::pair<const void*, std::string> v;
    return v;
}
// v11u543 fix DESCPATH: a descendant of a block whose instance path runs
// through a spliced block, mapped to its parent's instance path (the
// descendant's own is `<that>.<its name>`); and, while emitGates lists such
// a block, {instance path, gen_scope path}: a SELECTED gate terminal names
// through the gen_scope chain (ComputeFullName over vpiParent), not the
// gate's stored instance path (v11u543 A/a02 `work@dut.genblk2.g2.o`).
inline std::map<const void*, std::string>& genBlkInstPath543() {
    static std::map<const void*, std::string> v;
    return v;
}
inline std::pair<std::string, std::string>& genBlkSelTermPfx543() {
    static std::pair<std::string, std::string> v;
    return v;
}

// r11u547 — § ownParamPhantomElabPa547: the phantom param_assigns whose
// value takes the own parameter's typespec, {phantom Rhs, own Rhs}, fixed
// design-final (the Rhs typespecs are bound by deferred patches).
inline std::vector<std::pair<UHDM::any*, const UHDM::any*>>& phantomRhsTs547() {
    static std::vector<std::pair<UHDM::any*, const UHDM::any*>> v;
    return v;
}
// ...and the leading scalar phantoms' {phantom Rhs, own Rhs}: an elaborated
// continuous assignment's folded read of the name sits at the phantom's span.
inline std::vector<std::pair<UHDM::any*, const UHDM::any*>>& phantomLead547() {
    static std::vector<std::pair<UHDM::any*, const UHDM::any*>> v;
    return v;
}

// v11u548 fix ELABVIEW: true while srlgBitsFoldArg answers for the
// ELABORATED listing (its elabView argument).  § dimDottedBaseResolves548
// and § dimTypeNameFullySpec548 describe the DEFINITION compile only; the
// elaborated listing folds those `$bits` (golden v11u548 DB/d11, d14, BF
// f02, f04, f07: no sys_func_call under uhdmtopModules), so there the two
// laws keep the answer they replaced.
inline bool& bitsFoldElab548() {
    static bool v = false;
    return v;
}

// --- pass 549 (r11u549) ---
// § fillCondArmUnreached549: how many `if` / `case` arms enclose the
// statement being emitted (ExprEmit's function-body fill reads it).
inline int& condArmDepth549() {
    static int v = 0;
    return v;
}
struct CondArm549 {
    CondArm549() { ++condArmDepth549(); }
    ~CondArm549() { --condArmDepth549(); }
};

// r11u550 — § initCallFoldRetTs550: a folded user-call initializer constant
// (a port's vpiHighConn, a variable's vpiExpr) waiting for its function's
// return typespec: {constant, function name, owner object, ref_typespec
// full name ("" for none)}; stamped after emission.
struct InitCallFold550 {
    UHDM::constant* c;
    std::string func;
    const UHDM::any* owner;
    std::string rtName;
};
inline std::vector<InitCallFold550>& initCallFolds550() {
    static std::vector<InitCallFold550> v;
    return v;
}

// --- pass 552 (r11u552) ---
// § unitParamRefRhsTs552: an elaborated param_assign whose parameter's
// initializer is a bare `$unit` parameter name: {param_assign, the `$unit`
// symbol, the ref_typespec full name}; its final Rhs constant takes the `$unit`
// parameter's typespec after the `$unit` typespec drain (exportDesign).
struct UnitRefPa552 {
    UHDM::param_assign* pa;
    const slang::ast::Symbol* unitSym;
    std::string rtName;
};
inline std::vector<UnitRefPa552>& unitRefPas552() {
    static std::vector<UnitRefPa552> v;
    return v;
}

// --- pass 557 (r11u557) ---
// § repStructPatRebuild557: a struct-typed SimpleAssignmentPattern slang v12.2
// expanded from a replicated pattern `'{N{...}}`, keyed to the
// ReplicatedAssignmentPatternExpression rebuilt from it (itself when the law
// abstains); both slang::ast::Expression, held as void pointers here.
inline std::map<const void*, const void*>& repPatRebuild557() {
    static std::map<const void*, const void*> v;
    return v;
}
// § requireConstantEval557, verifier fix (v11u557): per subroutine, whether a
// static uninitialised local may be read before its first assignment
// (1 in progress, 2 yes, 3 no); keyed by the slang::ast::SubroutineSymbol.
inline std::map<const void*, int>& uninitStaticRead557Memo() {
    static std::map<const void*, int> v;
    return v;
}

// --- pass 556 (r11u556) ---
// § unitVarImportedSignal556: the `$unit` signals each module or interface
// definition imports (keyed by the definition's syntax), computed once.
inline std::map<const void*, std::vector<const slang::ast::Symbol*>>& unitVarImportCache556() {
    static std::map<const void*, std::vector<const slang::ast::Symbol*>> v;
    return v;
}

// --- pass 559 (r11u559) ---
// § varSelWriteClobbers559: per continuous assignment call (a
// slang::ast::CallExpression), the value the Surelog store-rule model gave
// (empty when it abstained).
inline std::map<const void*, std::optional<slang::SVInt>>& varSelClobberMemo559() {
    static std::map<const void*, std::optional<slang::SVInt>> v;
    return v;
}

// --- pass 560 (r11u560) ---
// § unitImpPkgVarTsNoInst560: true while emitPackageVar writes an elaborated
// package variable whose typespec Surelog compiles in the FileContent's scope
// (no vpiInstance stamp on its fresh typespecs).
inline bool& pkgVarNoInst560() {
    static bool v = false;
    return v;
}

// --- pass 563 (r11u563) ---
// § pkgLetCallClones563: the design's package lets (keyed by the body's
// syntax, a slang::syntax::ExpressionSyntax, to the slang::ast::LetDeclSymbol)
// and every invocation syntax naming one of them (by the let's name).
struct PkgLetIndex563 {
    bool built = false;
    std::map<const void*, const void*> lets;
    std::multimap<std::string, const void*> calls;
};
inline PkgLetIndex563& pkgLetIndex563() {
    static PkgLetIndex563 v;
    return v;
}
// One substitution in progress: the let (slang::ast::LetDeclSymbol) and its
// body syntax, the call's parent, prefix and net map (UhdmExporter::NetMap),
// per formal (slang::ast::AssertionPortSymbol) the written argument's
// expression syntax and the actual object emitted for it (one object per
// formal, shared by every use, as Surelog's rewrite shares it).
struct LetFrame563 {
    const void* ld = nullptr;
    const void* body = nullptr;
    UHDM::BaseClass* parent = nullptr;
    const std::string* prefix = nullptr;
    void* netMap = nullptr;
    std::map<const void*, const void*> argSyntax;
    std::map<const void*, UHDM::any*> objs;
};
inline std::vector<LetFrame563>& letFrames563() {
    static std::vector<LetFrame563> v;
    return v;
}
// Expansions (slang::ast::Expression) emitted under a frame, and actuals
// being emitted at their frame's parent: the re-entered emitExpr skips them.
inline std::set<const void*>& letExpInFlight563() {
    static std::set<const void*> v;
    return v;
}
inline std::set<const void*>& letActInFlight563() {
    static std::set<const void*> v;
    return v;
}

// ---------------------------------------------------------------- pass 565
// § unitScopedCallReparents565: every call written `$unit::f(...)` that the
// emitter wrote, with the compilation-unit subroutine it names
// (slang::ast::SubroutineSymbol), in emission order.  The design-final pass
// reparents each subroutine's design listing to the call Surelog compiled
// last.
struct UnitScopedCall565 {
    UHDM::tf_call* call = nullptr;
    const void* sub = nullptr;
};
inline std::vector<UnitScopedCall565>& unitScopedCalls565() {
    static std::vector<UnitScopedCall565> v;
    return v;
}
// § unitScopedTypeVarAliasCopy565: the variables (UHDM::logic_var) makeVar
// wrote for a declaration typed `$unit::T`.
inline std::set<const UHDM::any*>& unitScopedVars565() {
    static std::set<const UHDM::any*> v;
    return v;
}

// ---------------------------------------------------------------- pass 568
// § pkgPatParamRefCloneRhs568: the clones the package pattern-value fold wrote
// of a same-package parameter's definition-listing Rhs constant, with the
// ref_typespec the clone carries and the source constant.  The design-final
// drain re-reads the source's typespec, which later passes may still settle.
struct PatRefClone568 {
    UHDM::constant* c = nullptr;
    UHDM::ref_typespec* rt = nullptr;
    const UHDM::constant* src = nullptr;
};
inline std::vector<PatRefClone568>& patRefClones568() {
    static std::vector<PatRefClone568> v;
    return v;
}

// ---------------------------------------------------------------- pass 573
// § pkgStructCallRefFolds573: the constants the law wrote (UHDM::constant) for
// a module parameter that reads a package struct parameter folded from a
// pattern-returning call; an override actual reading one inherits its BIN.
inline std::set<const UHDM::any*>& structCallRefConsts573() {
    static std::set<const UHDM::any*> v;
    return v;
}

// ---------------------------------------------------------------- pass 569
// § modTdMemberCloneUnreduced569: the member clones the law left unreduced.
// § anonChainCloneRefs569v (R11V569_ANONCHAIN_OFF) prefixes their alias ref
// and bound references when § anonMemberRefChainName134 prefixes the member
// that holds them.
inline std::set<const UHDM::any*>& modTdMemberClones569() {
    static std::set<const UHDM::any*> v;
    return v;
}

// ---------------------------------------------------------------- pass 574
// § letElabCloneActualParent574: the actual objects § letCallClonesBody514
// substituted for a let formal (each emitted once per call, shared by every
// use of the formal in the cloned body).
inline std::set<const UHDM::any*>& letActuals574() {
    static std::set<const UHDM::any*> v;
    return v;
}
// r11v574 (§ ifacePortViewSuKeyword574, R11V574_PORTSUKWGEN_OFF): set while
// the port view of a GENERIC interface port connected without a modport is
// emitted (its io_decl's fresh struct_net is an object golden does not hold).
inline bool& genericPortNoMp574() {
    static bool v = false;
    return v;
}

// ---------------------------------------------------------------- pass 577
// § tpRelayCopyRefChainName577: the bound references of the copy an
// elaborated type parameter takes when its override names another type
// parameter, with the name the reader computes through the copy when the copy
// stays parented at the type parameter (`<type parameter full name>.<tail>`)
// and when a continuous assignment of the instance's definition unparents it
// (`<tail>`, caUnparents).  Applied just before the database is written
// (uhdm_main.cpp).
struct TpRelayRef577 {
    UHDM::ref_obj* ref = nullptr;
    const UHDM::typespec* root = nullptr;
    std::string parented;
    std::string unparented;
    bool caUnparents = false;
};
inline std::vector<TpRelayRef577>& tpRelayRefs577() {
    static std::vector<TpRelayRef577> v;
    return v;
}

// ---------------------------------------------------------------- pass 581
// § unitTdPkgBoundKept581: set while emitVectorTypedefArrayVar builds the
// per-variable plain copy of a vector typedef (golden folds its bound).
inline bool& unitTdVarPlainClone581() {
    static bool v = false;
    return v;
}
// Verifier fix R11V581_UNITTWIN_OFF: the bounds the law kept (read by
// pkgVectorFoldTwin, which mints no folded twin for them).
inline std::unordered_set<const void*>& unitTdKeptBound581() {
    static std::unordered_set<const void*> v;
    return v;
}

// ---------------------------------------------------------------- pass 582
// § caWholeRealParamCopy582: the typespec references of the copies a
// continuous assignment takes of a real-typed parameter's integer constant,
// each with the constant it copies, bound once the parameters' typespecs exist
// (the drain before the pendingParamCloneTs loop of ModuleEmit).
struct WholeRealCopyTs582 {
    UHDM::ref_typespec* rt = nullptr;
    const UHDM::constant* src = nullptr;
    const slang::ast::ParameterSymbol* ps = nullptr;
};
inline std::vector<WholeRealCopyTs582>& wholeRealCopyTs582() {
    static std::vector<WholeRealCopyTs582> v;
    return v;
}

// § patMemberCastEvalTable586, verifier fix (v11u586, R11V586_ENUMALIAS_OFF):
// set while the DECLARING package's definition listing (uhdmallPackages) of a
// parameter is emitted, the one listing where golden keeps a cast to a
// typedef of an enum typedef as an operation.
inline bool& pkgDefListing586() {
    static bool v = false;
    return v;
}

// ---------------------------------------------------------------- pass 587
// § foreachElabDeclTs587: the iterated references of foreach statements in a
// module's processes over a member of that module, bound in the
// pendingForeachArrayTs drain (UhdmExporter) to the typespec of the
// elaborated instance's declaration of the name; each with the declaration
// reference § foreachPackedRefDeclTs443 would have read (null when none), the
// binding kept when the elaborated instance declares nothing of the name.
inline std::unordered_map<const void*, UHDM::ref_typespec*>& foreachElabDeclRefs587() {
    static std::unordered_map<const void*, UHDM::ref_typespec*> v;
    return v;
}
// The bound references with the elaborated declaration's reference they
// read, re-read at the end of the export (the declaration's actual can be
// rebound after the drain).
inline std::vector<std::pair<UHDM::ref_typespec*, const UHDM::ref_typespec*>>&
foreachElabDeclSync587() {
    static std::vector<std::pair<UHDM::ref_typespec*, const UHDM::ref_typespec*>> v;
    return v;
}

// ---------------------------------------------------------------- pass 589
// § progDefPortTyped589: the deferred (pendingNetTs) port typespec references
// of program definition ports, whose bounds materializeDefNetTs keeps
// symbolic as for a non-top module definition.
inline std::unordered_set<const void*>& progPendingPortTs589() {
    static std::unordered_set<const void*> v;
    return v;
}

// ---------------------------------------------------------------- pass 590
// § defGenBareNamedTypeStmt590: the definition-view copy of a typedef
// declared in a generate block, minted once per typedef for the block's
// declaration statements that name it (golden: one object per typedef).
inline std::unordered_map<const void*, UHDM::typespec*>& defGenBlockTdTs590() {
    static std::unordered_map<const void*, UHDM::typespec*> v;
    return v;
}

// ---------------------------------------------------------------- pass 588
// § foreachLoopVarReadBindsListed588: the object each open foreach lists in
// its vpiLoopVars for a named loop variable (the iterator symbol), whatever
// arm wrote it (a resolved variable, the ref_var placeholder, a re-listed
// enclosing object); registered while the foreach body is emitted, restored
// when it closes.
inline std::map<const void*, UHDM::any*>& foreachListedLoopVar588() {
    static std::map<const void*, UHDM::any*> v;
    return v;
}

// ---------------------------------------------------------------- pass 591
// § elemBits64RealTime591, verifier fix (v11u591, R11V591_MODTIMEARR_OFF): set
// while emitArrayVar sizes the pattern or concatenation operands of a FIXED
// unpacked array whose element is written with the `time` keyword (module,
// interface, program): golden writes that declaration as an array_net whose
// literals keep their own size (or drops the initializer), so the time arm of
// the law abstains there.
inline bool& modTimeKwFixedArr591v() {
    static bool v = false;
    return v;
}

// ---------------------------------------------------------------- pass 593
// § progKeepsContAssigns593: per program definition (keyed by its
// DefinitionSymbol), the ONE vector of written continuous assignments its
// definition and every elaborated instance list: compiled at the instance
// FIRST in source order (`idx` the source-order index of the instance that
// names and parents it now, `prefix` its path), and the instances emitted
// before the first one, waiting for the vector (`pending`).
struct ProgCa593 {
    UHDM::VectorOfcont_assign* vec = nullptr;
    bool done = false;
    int idx = -1;
    std::string prefix;
    struct Waiting {
        UHDM::instance* m;
        std::string prefix;
        int idx;
    };
    std::vector<Waiting> pending;
};
inline std::unordered_map<const void*, ProgCa593>& progCa593() {
    static std::unordered_map<const void*, ProgCa593> v;
    return v;
}
// Set while a program's continuous assignments are built: nothing reduces
// them (writeCont_assign runs on a netlist's assignments only), so no call in
// them is evaluated and no formal's typespec is stamped on an actual.
inline bool& progCaNoReduce593() {
    static bool v = false;
    return v;
}

// § progTopDeclOrder593 (v11u593): the source-order index of every program
// and interface instance with the tops in their definitions' declaration
// order (keyed by the InstanceSymbol).
inline std::map<const void*, int>& progSrcIdx593() {
    static std::map<const void*, int> v;
    return v;
}

// ---------------------------------------------------------------- pass 594 (verifier)
// § ipsBoundOperandBare594v: the depth of an indexed part-select's base and
// width emission (`v[b +: w]`); a reference under it binds in no eager-only
// window, like a cast operand (castOperandDepth161v).
inline int& ipsBoundDepth594v() {
    static int v = 0;
    return v;
}

// ---------------------------------------------------------------- pass 595
// § classImplementsList595 / § ifaceClassExtendsBase595: every class_defn
// emitted for a class whose header writes an `implements` list (or an
// interface class whose header writes an `extends` list), with its slang
// class, in emission order; drained after every class_defn exists
// (UhdmExporter::drainPendingExtends).
struct PendingImpl595 {
    UHDM::class_defn* cd;
    const void* cls;  // const slang::ast::ClassType*
};
inline std::vector<PendingImpl595>& pendingImpl595() {
    static std::vector<PendingImpl595> v;
    return v;
}

// ---------------------------------------------------------------- pass 592
// § realTsBits64_592 (r11u592, R11U592_REAL64_OFF; grid and evidence
// tools/probe/r11u592repro) — UHDM ExprEval::size of a real_typespec, the
// Bits() adjustSize and the pattern / $bits folds read: 64 since UHDM v1.94
// (templates/ExprEval.cpp:1490-1494, commit "ExprEval::size: real and time
// are 64 bits"), 32 before.  Every site of ours that modeled that answer as
// 32 for a `real` reads it here; a `shortreal` stays 32 (its
// short_real_typespec arm did not move).  `where` names the site in the trace.
inline int32_t realTsBits592(const char* where) {
    if (!lawOn(592, "R11U592_REAL64_OFF"))
        return 32;
    lawTrace(592, "§ realTsBits64_592", where);
    return 64;
}
// § realtimeTsBits64_592 (r11u592, R11U592_TIME64_OFF) — the same UHDM commit
// gave ExprEval::size a time_typespec arm (64; before: no arm, the size
// invalid), and Surelog types a `realtime` with a time_typespec: where adjustSize
// or the pattern walk read Bits of a `realtime` (or a `time`) and got nothing on v1.92 (the
// constant kept its own size), it gets 64 now.  True when a site is to size a
// `realtime` at 64.
inline bool realtimeTs64_592(const char* where) {
    if (!lawOn(592, "R11U592_TIME64_OFF"))
        return false;
    lawTrace(592, "§ realtimeTsBits64_592", where);
    return true;
}

// ---------------------------------------------------------------- pass 598
// § methRecvIdxBare598: the depth of the emission of an index of a built-in
// method call's receiver step (`q[j].size()`, `m[a][b].exists(k)`); a
// reference under it binds in no eager-only window, like a cast operand or an
// indexed part-select's base (ipsBoundDepth594v).
inline int& methRecvIdxDepth598() {
    static int v = 0;
    return v;
}

// ---------------------------------------------------------------- pass 603
// § spliceConnPath603 (r11u603, R11U603_SPLICECONN_OFF; grid and evidence
// tools/probe/r11u603repro) — every generate block the splice of an unnamed
// block hoists (or that sits below one), mapped to its PRE-SPLICE path: the
// path NetlistElaboration read off getFullPathName while the spliced block
// was still in the instance tree.  `spliceConnActive603` holds the
// {emitted path, pre-splice path} pairs of the blocks being emitted, so a
// nested splice composes its path through them.
inline std::map<const void*, std::string>& spliceConnPre603() {
    static std::map<const void*, std::string> v;
    return v;
}
// The primitives whose terminals an older law named by the elaboration path.
inline std::set<const void*>& spliceConnDone603() {
    static std::set<const void*> v;
    return v;
}
inline std::vector<std::pair<std::string, std::string>>& spliceConnActive603() {
    static std::vector<std::pair<std::string, std::string>> v;
    return v;
}

// ---------------------------------------------------------------- pass 602
// § procLocalUnpackedBoundKept602 (r11u602, R11U602_PROCDIMBOUND_OFF; grid
// tools/probe/r11u602repro/cases/PD) — raised around buildUnpackedRanges for
// the array_typespec of a fixed-size array declared in a subroutine or a
// statement block: its non-literal range bounds are the written expression
// (TypeEmit.cpp mkBound reads it like tfContext).
inline bool& procLocalUnpackedDim602() {
    static bool v = false;
    return v;
}

// ---------------------------------------------------------------- pass 604
// § ifacePortReadMovesParamValue604 (r11u604, R11U604_IFPORTREAD_OFF; law at
// UhdmExporter::ifacePortReadMovesParamValue604, evidence
// tools/probe/r11u604repro) — every HOME interface_inst emitted (not a port
// view), with its slang InstanceSymbol, for the design-final walk.
inline std::map<const UHDM::interface_inst*, const void*>& ifaceHomeInst604() {
    static std::map<const UHDM::interface_inst*, const void*> m;
    return m;
}

// § escIdNewlineEndSameLine604 (r11u604, R11U604_ESCNL_OFF; law at
// UhdmExporter::nameSpan, grid tests/probe/r11u604repro/cases/E) — the end
// location nameSpan gives a NEWLINE-terminated escaped identifier (the
// newline's buffer position), keyed (buffer id, offset), with the column
// width golden adds on the START line (the name's length + 6); setLoc and
// locKey497 read it.
inline std::map<std::pair<uint32_t, size_t>, uint32_t>& escNlEnd604() {
    static std::map<std::pair<uint32_t, size_t>, uint32_t> m;
    return m;
}

// ---------------------------------------------------------------- pass 607
// § omittedDefaultTs607: the formals (FormalArgumentSymbol*) whose default
// value a call Surelog's ExprEval evaluates leaves to that default (a
// positional call that stops before the formal); built once, lazily.
inline std::optional<std::set<const void*>>& omittedDefault607() {
    static std::optional<std::set<const void*>> v;
    return v;
}

// ---------------------------------------------------------------- pass 609
// § lateBinderOnlyRepointsUnbound609 (r11u609, R11U609_EARLYBOUND_OFF; grid
// tools/probe/r11u609repro) — the whole references of the select-tracked body
// that Surelog binds at compile time (a subroutine's formal or local read in a
// binding window): UhdmWriter::lateBinding never visits them, so endSelTrack
// leaves them on their declaration.  Cleared with the other select registries.
inline std::set<const void*>& earlyBoundRefs609() {
    static std::set<const void*> v;
    return v;
}
// § lateBinderOnlyRepointsUnbound609, verifier fix (v11u609, R11V609_LATEPARENT_OFF;
// grid tools/probe/v11u609repro) — the depth of the expressions Surelog
// parents only AFTER it compiled their operands: a plain concatenation and a
// typed assignment pattern (compiled as a cast).  Below one the parent chain
// of a reference is cut while bindVariable runs, so no window binds it.  The
// replication's own braces (`{2{e}}`, parented first) do not count: the
// replication names its inner concatenation here before emitting it.
inline int& lateParentDepth609v() {
    static int v = 0;
    return v;
}
inline const void*& replConcat609v() {
    static const void* v = nullptr;
    return v;
}

// ---------------------------------------------------------------- pass 610
// § ifaceArrPortPassElemView610 (r11u610, R11U610_IFARRPASS_OFF; law at the
// whole interface-array HighConn of emitInstance, grid
// tools/probe/r11u610repro/cases/C) — the FIRST element view an instance
// emitted for its modport-qualified interface-ARRAY port, keyed by the
// port's InterfacePortSymbol.
inline std::map<const void*, UHDM::interface_inst*>& ifaceArrPortElemView610() {
    static std::map<const void*, UHDM::interface_inst*> m;
    return m;
}

// ---------------------------------------------------------------- pass 608
// The objects of the design in CREATION order (UhdmId, the serializer's own
// counter).  Serializer::AllObjects() is ordered by object ADDRESS, which is
// heap placement: the length of the `-o` path, the threads of slang's parse
// and the load move it, so a loop over it that mints objects or registers
// strings writes a database whose bytes (the objects' ids, the symbol
// table's order) follow the heap (tools/probe/r11u608repro/README.md).  A
// loop whose decisions are per object takes this list instead; with `sw`
// set (or R11U608_OFF) it is the address order of before.
inline std::vector<UHDM::any*> objsByCreation608(const UHDM::Serializer& s,
                                                 const char* sw) {
    std::vector<UHDM::any*> v;
    for (auto& kv : s.AllObjects())
        if (kv.first)
            v.push_back((UHDM::any*)kv.first);
    if (lawOn(608, sw))
        std::stable_sort(v.begin(), v.end(),
                         [](const UHDM::any* a, const UHDM::any* b) {
                             return a->UhdmId() < b->UhdmId();
                         });
    return v;
}

// § rootBufferRankOrder608 (v11u608) — the rank of each source buffer in
// the order of the compilation's syntax trees, which § includeExpandedKey
// puts in place of a ROOT buffer's BufferID.  slang's SourceLoader reads the
// root files inside its parallel load (`loadAndParse` per file on the thread
// pool), so a root file's BufferID is the order the threads REACHED
// `readSource`, which flips with the load and timing of the machine; the
// syntax trees come back in slang's file-entry order (the `fileSortKey` it
// gives `readSource`), which does not.  (Measured on the row below: the
// trees, and so the ranks, run in the REVERSE of the command line, hdl_top.sv
// first and uvm_pkg.sv last; the rank keeps slang's order, it does not
// impose another.)  Measured: sv-tests
// uvm-examples/uvm_id_register, uvm_pkg.sv read as buffer 1 or 5 and
// hvl_top.sv as 2 or 6 in two runs, and the place § thisNetFlatStreamPlace452
// gave `work@hvl_top.this` among the forwarded nets followed whichever root
// compared lower.  Filled once per export from the compilation's syntax
// trees (UhdmExporter::exportDesign); empty (the BufferID of before) with
// R11U608_ROOTRANK_OFF or R11U608_OFF.
inline std::map<uint32_t, uint32_t>& rootRank608() {
    static std::map<uint32_t, uint32_t> m;
    return m;
}

// (v11u608) Creation order of two UHDM objects, for a std::stable_sort of a
// vector that a walk filled in address order.  A null object sorts first.
inline bool idLess608(const UHDM::BaseClass* a, const UHDM::BaseClass* b) {
    return (a ? a->UhdmId() : 0) < (b ? b->UhdmId() : 0);
}

// (v11u608) The entries of a container ordered by ADDRESS (a std::map or
// std::set keyed by a pointer: a slang Symbol* lives in slang's bump
// allocator, whose 4 kB segments come from the same heap, so its order is
// heap placement too) in the creation order of the UHDM object `id(entry)`
// names (its UhdmId; ties keep the container's order).  A walk that decides
// "first wins" (or "last wins") among several entries, mints objects or
// registers names iterates this instead; with `sw` set (or R11U608_OFF) it
// is the container's own order of before.  The entries are pointers into the
// container: the walk must not erase from it.
template <class C, class F>
inline std::vector<const typename C::value_type*> byId608(const C& c, F id,
                                                          const char* sw) {
    std::vector<const typename C::value_type*> v;
    v.reserve(c.size());
    for (auto& e : c)
        v.push_back(&e);
    if (lawOn(608, sw))
        std::stable_sort(v.begin(), v.end(),
                         [&](const typename C::value_type* a,
                             const typename C::value_type* b) {
                             return idLess608(id(*a), id(*b));
                         });
    return v;
}

// ---------------------------------------------------------------- pass 617
// § foreachLoopVarDeclVecTs617 (r11u617, R11U617_FEDECLTS_OFF; grid
// tools/probe/r11u617repro/cases/FE) — every loop variable over a module's
// or interface's packed vector, whose declaration's typespec is bound after
// the statement: (the loop variable's ref_typespec, the declaration's name,
// the instance object being emitted, the variable's or net's own
// ref_typespec or null for a port, the typespec class minted).  Drained
// before pendingLoopVarTs9 (src/UhdmExporter.cpp).
struct ForeachPortLv617 {
    UHDM::ref_typespec* rt;
    std::string name;
    const UHDM::any* inst;
    const UHDM::ref_typespec* decl;  // the variable's or net's own (null: a port)
    int kind;                        // the typespec class the loop var was minted for
};
inline std::vector<ForeachPortLv617>& foreachPortLv617() {
    static std::vector<ForeachPortLv617> v;
    return v;
}

// § tpOvrTdCloneKeepsDefRange617 (r11u617, R11U617_TPTDRANGE_OFF; grid
// tools/probe/r11u617repro/cases/TP) — every type parameter clone the law
// wrote: clone -> (the module-local TypeAliasType, its typedef's type
// syntax), so a relay (`cache #(.tag_t(tag_t))` inside an overridden
// `relay`) builds its own clone the same way (case t29).
inline std::map<const void*, std::pair<const void*, const void*>>& tpTdClone617() {
    static std::map<const void*, std::pair<const void*, const void*>> v;
    return v;
}

// § adjusterMintsOfCopyCollected617v (v11u617, R11V617_ADJGC_OFF) — every
// range the two 617 copies wrote (both laws), by span, so the objects UhdmAdjuster
// mints for an operation in one of them and attaches nowhere leave the
// serializer as Surelog's garbage collection takes them (uhdm_main.cpp).
struct CopyRangeSpan617 {
    const UHDM::range* r;  // the copy's range (no law erases one)
    std::string file;
    uint32_t line, col, endLine, endCol;
};
inline std::vector<CopyRangeSpan617>& copyRange617() {
    static std::vector<CopyRangeSpan617> v;
    return v;
}

// ---------------------------------------------------------------- pass 614
// § evalBodyUnboundLocalArgTs614 (r11u614, R11U614_EVALLOCALARG_OFF; grid
// tools/probe/r11u614repro/cases/L) — per subroutine (SubroutineSymbol*):
// whether its evaluation run (module and package callers) was walked, and per
// call expression the run met in an assignment statement, the locals
// (Symbol*) assigned before it.
inline std::map<const void*, std::pair<bool, int>>& evalRun614() {
    static std::map<const void*, std::pair<bool, int>> v;
    return v;
}
inline std::map<const void*, std::map<const void*, std::set<const void*>>>&
evalAssignedAt614() {
    static std::map<const void*, std::map<const void*, std::set<const void*>>> v;
    return v;
}

// ---------------------------------------------------------------- pass 613
// § declIfaceArrayElab613 (r11u613, R11U613_DECLIFACEARR_OFF; grid
// tools/probe/r11u613repro) — set by the caller around the emission of one
// element of a DECLARED interface instance array: the element's col-0
// duplicate (elab_interface_'s netlist interface_inst) is minted even when no
// port binds it, because Surelog v1.95 lists it in the array's Instances().
inline bool& ifaceArrElemDup613() {
    static bool v = false;
    return v;
}
// The duplicates minted only for the array (not registered as the binding
// target ifaceTailDup, whose consumers stay as they were): element -> dup.
inline std::map<const void*, UHDM::interface_inst*>& ifaceArrDup613() {
    static std::map<const void*, UHDM::interface_inst*> v;
    return v;
}
// The generate block whose interface array is being built: its genvar is a
// leaf of the reduced size expression (case P/p14).
inline const void*& declArrGenBlk613() {
    static const void* v = nullptr;
    return v;
}

// ---------------------------------------------------------------- pass 615
// § untypedOvValueSize615's record (r11u615, R11U615_UNTYPEDOVSZ_OFF; law in
// ParamEmit drainUnsizedBasedRhs106): the elaborated param_assign row of an
// UNTYPED parameter an instantiation or a defparam overrides, its parameter
// symbol (slang ParameterSymbol) and its instance body, drained last.
struct UntypedOvRow615 {
    UHDM::param_assign* pa = nullptr;
    const void* ps = nullptr;
    const void* body = nullptr;
};
inline std::vector<UntypedOvRow615>& untypedOvRows615() {
    static std::vector<UntypedOvRow615> v;
    return v;
}

// ---------------------------------------------------------------- pass 619
// § modTdBoundPkgParamSubst619 (r11u619, R11U619_MODTDSUBST_OFF; grid
// tools/probe/r11u619repro): the instance body (slang InstanceBodySymbol, as a
// Scope) whose DEFINITION-listing vector typedef is being built, set by
// emitTypedefs around that one makeTypespec; null everywhere else.
inline const void*& modTdBody619() {
    static const void* v = nullptr;
    return v;
}
// The full name golden gives the substituted constant's ref_typespec there:
// `<definition prefix>.<typedef name>` (golden e01, e24 work@child.t_t).
inline std::string& modTdRefName619() {
    static std::string v;
    return v;
}
// § modTdSubstOrphanErased619v (v11u619, R11V619_ORPHAN_OFF): every
// constant § modTdBoundPkgParamSubst619 wrote, in creation order; read once
// after the --elabuhdm elaborator and adjuster (uhdm_main.cpp).
inline std::vector<UHDM::any*>& modTdMade619() {
    static std::vector<UHDM::any*> v;
    return v;
}

// ---------------------------------------------------------------- pass 611
// § tpMemberReparentsDefault611, verifier fix (v11u611, R11V611_TPFIRSTCOPY_OFF)
// — the (default object, struct / union member declarator) pairs already
// re-parented: a second build of the SAME member of the definition (an override
// that relays the struct default, another copy, another instance of the
// declaring module) leaves the default where the first build put it.
inline std::set<std::pair<const void*, const void*>>& tpReparented611v() {
    static std::set<std::pair<const void*, const void*>> v;
    return v;
}

// ---------------------------------------------------------------- pass 618
// § elabParamOpTsAnyType618, verifier fix (v11u618, R11V618_AGGOPSHARE_OFF)
// — the ref_typespec the law hangs on a packed struct / union parameter's
// kept operation: it binds the parameter's own elaborated typespec (golden
// shares that object), never the per-operation clone mintParamOpClones and
// the drain build for an assignment pattern.
inline std::set<const void*>& elabOpTsAgg618v() {
    static std::set<const void*> v;
    return v;
}
// ...and (R11V618_OPPRTSHARE_OFF) every ref_typespec § elabParamOpTsAnyType618
// and § noSubstOpTsAnyOp618 hang on a kept operation: after the drain it binds
// the object the parameter's own elaborated ref binds (Surelog stamps
// `p->getTypespec()`, the parameter's typespec itself).
inline std::set<const void*>& elabOpTsPrt618v() {
    static std::set<const void*> v;
    return v;
}
// ...the (operation ref, parameter ref) pairs the drain met, re-bound after the
// definition-share drain (pendingShareDefParamTs), which would otherwise hand
// the operation the definition's alias copy.
inline std::vector<std::pair<void*, void*>>& elabOpTsPrtPairs618v() {
    static std::vector<std::pair<void*, void*>> v;
    return v;
}

// ---------------------------------------------------------------- pass 623
// § patCaGenIpsBaseReduce623 (r11u623) — the indexed part-select bases the law
// wrote as Surelog's reduced constant: they stay parentless, so the struct
// pattern flatten (flattenPatternCaRhs, which parents every select constant of
// the deep-cloned cont_assign) leaves them as golden does (cases/B b32).
// Membership only, never iterated.
inline std::unordered_set<const void*>& patIpsBase623() {
    static std::unordered_set<const void*> v;
    return v;
}

// ---------------------------------------------------------------- pass 620
// § tpPortBindsPkgOvr620 (r11u620; UhdmExporter::tpPkgBoundTs620) — the copy
// of each listing typespec a type parameter's named package override binds:
// listing object -> its bare copy (or the listing object itself, for a struct
// / union / enum written with its body). One copy per listing object.
inline std::map<const UHDM::typespec*, UHDM::typespec*>& tpBoundCopy620() {
    static std::map<const UHDM::typespec*, UHDM::typespec*> v;
    return v;
}

// ---------------------------------------------------------------- pass 647
// § tpPkgAggCopyBare647 (r11u647; ModuleEmit.cpp pkgAggSiteCopy647) — the
// nets bound to a package struct / union listing that the law copies, by
// full name: true when no continuous assignment writes the net whole (the
// net parents its copy).  The copy is minted once the module's nets are
// listed, so a net that is not listed mints none.
inline std::map<std::string, bool>& pkgAggNets647() {
    static std::map<std::string, bool> v;
    return v;
}
// § elabHpMidOpIdxSel647 (r11u647; ExprEmit.cpp) — each bit_select the law
// minted with its operator index: the --elabuhdm elaborator replaces the
// index by its folded value and the old operation, unreached, leaves the
// file before the save (hpOpIdxOrphans647, uhdm_main.cpp).
inline std::vector<std::pair<const UHDM::any*, const UHDM::any*>>& hpOpIdx647() {
    static std::vector<std::pair<const UHDM::any*, const UHDM::any*>> v;
    return v;
}
// ... and the constants that stood before the elaborator ran (uhdm_main.cpp):
// a constant the elaborator's evaluation of such an index minted is not one.
inline std::set<const void*>& hpOpIdxPre647() {
    static std::set<const void*> v;
    return v;
}

// ---------------------------------------------------------------- pass 622
// § connIpsBoundParamValue622 (r11u622, R11U622_CONNIPSBOUND_OFF), and the
// left-side reach of § childLoopCaLhsWindow622 / § loopCaLhsSelIdxFold622:
// every ref_obj these laws replaced by a constant; the ones nothing reaches
// leave the serializer before the save (connIpsReplacedSweep622, ExprEmit.cpp).
inline std::vector<UHDM::any*>& connIpsReplaced622() {
    static std::vector<UHDM::any*> v;
    return v;
}
// the left-side constants § childLoopCaLhsWindow622 / § loopCaLhsSelIdxFold622
// minted; an unreached one drops its own typespec in the same sweep
inline std::vector<UHDM::any*>& connIpsMinted622() {
    static std::vector<UHDM::any*> v;
    return v;
}

// ---------------------------------------------------------------- pass 624
// § ifaceBoundLeafTs624 — the ref_typespecs hung on an interface array's
// folded struct-parameter-field bound, waiting for the member's typespec:
// (ref, file, line, column of the member's name).  Drained after emission
// (drainIfaceBoundLeafTs624, src/ModuleEmit.cpp).
struct IfaceBoundLeafTs624 {
    void* ref;
    void* holder;
    std::string file;
    uint32_t line;
    uint32_t col;
};
// § localEnumMemberClone624: the enum copies a struct param clone's members
// own; each takes its struct copy's instance at the end (drainLocalEnumClone624).
inline std::vector<void*>& localEnumClone624() {
    static std::vector<void*> v;
    return v;
}
inline std::vector<IfaceBoundLeafTs624>& ifaceBoundLeafTs624() {
    static std::vector<IfaceBoundLeafTs624> v;
    return v;
}

// ---------------------------------------------------------------- pass 629
// § caCastLeafFold629 (r11u629, R11U629_CASTLEAF_OFF) — raised only while the
// module-scope continuous-assignment install (ModuleEmit.cpp, the
// caNonTernFoldEnc27 site) asks caFoldEnc27 / genTernInt64Eval22 about its
// right side: a size cast is a leaf of the fold there and nowhere else.
inline bool& caCastLeaf629() {
    static bool v = false;
    return v;
}
// § boundLeafGenScope629v (v11u629, R11V629_BOUNDLEAFGEN_OFF) — raised only
// while the connection-select bound fold (ModuleEmit.cpp, the part-select
// HighConn site) folds the bound of an instance that stands in a generate
// scope of its enclosing body: § boundLeafValueKind629 abstains there.
inline bool& boundLeafGen629v() {
    static bool v = false;
    return v;
}

// ---------------------------------------------------------------- pass 616
// § clsScopedTdPropResolved616 (r11u616, law at UhdmExporter.cpp's class
// property arm) — the class properties whose typespec the write phase mints
// as golden v1.95's FRESH copy of the owner typedef's written type: the
// property's (or array element's) variable -> {the form (2 keyword target,
// 3 enum with a base), the declaring class property symbol}.
inline std::map<const void*, std::pair<int, const void*>>& clsTdFresh616() {
    static std::map<const void*, std::pair<int, const void*>> m;
    return m;
}
// The array elements of that map, in creation order (the drain's walk order).
inline std::vector<const void*>& clsTdFreshOrder616() {
    static std::vector<const void*> v;
    return v;
}

// § genPselUnreachedCopyDrop632v (v11u632, R11V632_UNREACHREF_OFF) — the
// bound references § genConnPselBoundKeepsRef632 kept (ModuleEmit.cpp, the
// part-select HighConn site), swept before the save (genPselKeptSweep632v).
inline std::vector<UHDM::any*>& genPselKept632v() {
    static std::vector<UHDM::any*> v;
    return v;
}

// ---------------------------------------------------------------- pass 633
// § ifacePortTdSharesIfaceTs633 (r11u633, R11U633_IFPORTTD_OFF): the
// name-sorted definition map of exportDesign (name -> representative
// InstanceSymbol), so a module typedef taken through an interface port can
// have the interface's definition emitted first; and the interface
// definitions emitted that way (the definition loop skips them).
inline const void*& defsMap633() {
    static const void* p = nullptr;
    return p;
}
inline std::set<const void*>& ifaceDefEarly633() {
    static std::set<const void*> v;
    return v;
}
// the interface typespecs § ifacePortTdSharesIfaceTs633 handed to a typedef
// taken through an interface port: a cast to such a typedef binds the object
// itself, never a cast clone (Surelog's interface branch returns before the
// SimpleType clone of compileDatastructureTypespec)
inline std::set<const void*>& ifacePortShared633() {
    static std::set<const void*> v;
    return v;
}

// ---------------------------------------------------------------- pass 639
// § castPatternUnderCastOp639 (r11u639, R11U639_CASTPAT_OFF) — set while the
// pattern under a cast is emitted, read and cleared by the pattern it names
// (ExprEmit.cpp): a re-emitted (elaborated) pattern keeps its tags there.
inline bool& castPatKeepTags639() {
    static bool v = false;
    return v;
}

// ---- pass 637 (tests/LAWS.md; tools/probe/r11u637repro) ----
// § tpAggCloneDeepCopy637 (r11u637, R11U637_TPAGGCOPY_OFF) — the references
// of the copies the law minted (ParamEmit.cpp aggCopy637): the elaborated
// listing's evaluation leaves one unparented constant per bound reference,
// swept before the save (aggCopyOrphans637).
inline std::vector<const UHDM::any*>& aggCopyRefs637() {
    static std::vector<const UHDM::any*> v;
    return v;
}

// ---------------------------------------------------------------- pass 641
// § pvTpListGc641v (v11u641, R11V641_TPLISTGC_OFF) — the definition
// type_parameter objects § ifcPortViewTypeParamList641 listed under a port
// view; the --elabuhdm run collects the references the elaborator's clone
// left unreached below them (uhdm_main.cpp).
inline std::set<const void*>& pvTpListed641v() {
    static std::set<const void*> v;
    return v;
}

// ---------------------------------------------------------------- pass 643
// § phantomKeepsImportUnderNamedParent643 (r11u643, R11U643_PHKEEPIMP_OFF) —
// the leading phantom constants that kept the import's value: the
// design-final drain of § ownParamPhantomElabPa547 gives their folded reads
// that value and typespec (ParamEmit.cpp).
inline std::set<const UHDM::any*>& phantomKeptLead643() {
    static std::set<const UHDM::any*> v;
    return v;
}

// § bitsStructTpDefaultsDef643 (r11u643, R11U643_BITSTPDEF_OFF) — set while
// emitParameters writes a module's DEFINITION listing (ParamEmit.cpp); the
// `$bits` fold reads it (ExprEmit.cpp).
inline bool& bitsDefView643() {
    static bool v = false;
    return v;
}

// ---------------------------------------------------------------- pass 649
// § queryArgImpElabValue649 (r11u649, R11U649_QUERYARGELAB_OFF) — set by
// crossPkgBoundFoldConst9 when the substituted constant was cloned from the
// elaborated package's fold; the query-call site erases the typespec
// reference a QUALIFIED spelling drops (TypeEmit.cpp), so no unreached
// reference is left in the file.
inline bool& queryArgElabUsed649() {
    static bool v = false;
    return v;
}
// § impLeftoverGc649v (v11u649, R11V649_LEFTOVERGC_OFF) — per parameter
// § noPortListImpCopyElab649 or § impFoldLocatedTyped649 wrote, the open
// interval of object ids created meanwhile (ParamEmit.cpp); the sweep before
// the save drops what of it nothing reaches (impLeftoverGc649v).
inline std::vector<std::pair<uint32_t, uint32_t>>& gcWin649v() {
    static std::vector<std::pair<uint32_t, uint32_t>> v;
    return v;
}
// ---------------------------------------------------------------- pass 659
// § wildCastTsImpliedRange659 (r11u659, R11U659_WILDCASTRANGE_OFF) — the
// package whose own elaborated listing emitParameters is writing
// (ParamEmit.cpp), null elsewhere: the implied range's bounds of that
// package's OWN parameters stay unparented there.
inline const void*& pkgTopListing659() {
    static const void* v = nullptr;
    return v;
}
// § wildRangeUnreachedDrop659v (v11u659, R11V659_WILDRANGEGC_OFF) — the
// implied ranges § wildCastTsImpliedRange659 wrote (ParamEmit.cpp
// makeParamTs): the typespec, the range and its two bounds, read at the save
// by wildRangeGc659v (ParamEmit.cpp).
struct WildRange659v {
    void* ts;
    void* r;
    void* l;
    void* rr;
};
inline std::vector<WildRange659v>& wildRange659v() {
    static std::vector<WildRange659v> v;
    return v;
}
}  // namespace slang_uhdm
namespace slang::ast {
class Scope;
}
namespace slang_uhdm {
// § bitsStructTpDefaultsDef643v (v11u643, R11V643_BITSHOME_OFF) — the scope
// whose definition listing bitsDefView643 marks (ParamEmit.cpp).
inline const slang::ast::Scope*& bitsDefHome643v() {
    static const slang::ast::Scope* v = nullptr;
    return v;
}

// ---------------------------------------------------------------- pass 645
// § bareLetLeftoverGc645v (v11u645, R11V645_LETGC_OFF) — the references
// § bareLetReadIsName645 writes and the cells whose right side it clones;
// the --elabuhdm run drops those the elaborator's clone left unreached
// (uhdm_main.cpp).
inline std::vector<UHDM::any*>& bareLetGc645v() {
    static std::vector<UHDM::any*> v;
    return v;
}

// ---- pass 646 (tests/LAWS.md; tools/probe/r11u646repro) ----
// § callIntParamRead646 (r11u646, R11U646_CALLINTREAD_OFF) — the module
// parameters whose value is a user call folded to an INT constant
// (ParamEmit analyzeParamEnc records, ExprEmit isIntEncoded's `+` reads).
inline std::set<const void*>& callIntParams646() {
    static std::set<const void*> v;
    return v;
}
// § pkgEnumArrayTdAgg646 (r11u646, R11U646_PKGENUMARR_OFF) — the
// packed_array_typespec listings the law wrote for an enum-array package
// typedef (ParamEmit emitPackage records, makeParamTs reads)
inline std::set<const void*>& enumArrOuter646() {
    static std::set<const void*> v;
    return v;
}
// § pkgAggArrMemberListing646 (r11u646, R11U646_AGGMEMBER_OFF) — the TOP
// listing of every package typedef of a packed array of a named aggregate,
// by its TypeAlias (ParamEmit emitPackage records and reads)
inline std::map<const void*, UHDM::typespec*>& aggArrOuter646() {
    static std::map<const void*, UHDM::typespec*> v;
    return v;
}

// ---------------------------------------------------------------- pass 648
// § lawLeftoverDrop648v (v11u648, R11V648_GC_OFF) — what the pre-save sweep
// of pass 648 may drop when the walk does not reach it (ModuleEmit.cpp
// lawLeftoverSweep648v): the signal typespecs § scopedEnumPortPaVar648's
// variable route leaves bound by nothing, and the (line, column) of every
// packed-dimension bound the pass-648 laws wrote as an expression (a
// scoped named type's bound read by § scopedNamedDimBounds648, the
// operations of § patBinBoundViews648 and § tdElemMemberBoundViews648).
inline std::vector<UHDM::any*>& portTsLeft648v() {
    static std::vector<UHDM::any*> v;
    return v;
}
inline std::set<std::pair<uint32_t, uint32_t>>& boundPos648v() {
    static std::set<std::pair<uint32_t, uint32_t>> v;
    return v;
}

// ---- pass 654 (tests/LAWS.md; tools/probe/r11u654repro) ----
// § varInitPatEnumFold654 (r11u654, R11U654_VARINITPATENUM_OFF) — keyed by
// the constant the element fold substituted for an enum constant: that
// constant's own size (ExprEmit records, ModuleEmit's struct-variable size
// adjust reads it back after the first-operand stamp); keyed by the enum
// member's declaration syntax: the size of its emitted enum_const, read when
// a later instance's enumConstMap does not hold the enum_const (ExprEmit)
inline std::map<const void*, int>& enumFoldSize654() {
    static std::map<const void*, int> v;
    return v;
}

// ---- pass 653 (tests/LAWS.md; tools/probe/r11u653repro) ----
// § anonEnumPackedDimTs653 (r11u653, R11U653_ANONENUMDIM_OFF) — the
// packed_array_typespec objects the law wrapped round an anonymous enum
// with packed dimensions (TypeEmit makeTypespec records;
// § anonEnumPackedDimVar653's makeEnumArrayVar guard reads)
inline std::set<const void*>& anonEnumPats653() {
    static std::set<const void*> v;
    return v;
}
// ...and the slang EnumType of each (§ anonEnumDimRefCopy653 reads, ExprEmit)
inline std::set<const void*>& anonEnumTypes653() {
    static std::set<const void*> v;
    return v;
}
// ...the enum_consts § anonEnumBasedLitValue653 valued (an elaborated
// fold of one decompiles the Value's digits, ModuleEmit)
inline std::set<const void*>& anonEnumLits653() {
    static std::set<const void*> v;
    return v;
}
// ...and the fresh enum_const minted for each reference SITE (file, line,
// column, name): the elaborated clone of a reference shares the
// definition's (§ anonEnumDimRefCopy653)
inline std::map<std::string, void*>& anonEnumCopies653() {
    static std::map<std::string, void*> v;
    return v;
}

// ---------------------------------------------------------------- pass 650
// § paramTsCloneTakesStretchedEnd650 (r11u650, R11U650_PARAMTSSTRETCH_OFF) —
// every MODULE / interface struct or union typedef listing, with the span it
// was declared at (TypeEmit.cpp records it; the design-final drain in
// UhdmExporter.cpp gives a parameter's typespec copy the listing's stretched
// end).
struct ModTdDecl650 {
    UHDM::typespec* listing;
    std::string file;
    uint32_t l0, c0, l1, c1;
};
inline std::vector<ModTdDecl650>& modTdDecls650() {
    static std::vector<ModTdDecl650> v;
    return v;
}
// § memberEnumCloneLastImporter650v (v11u650, R11V650_MEMBERENUMLASTIMPORT_OFF)
// — set while the struct copy of a parameter SUBSTITUTED into an override's
// concatenation (.P({PX})) is built: that copy keeps the enum's home package
// (golden HJ/j13, ibex_top_tracing), as the pattern operation's copy does.
inline bool& concatSubstClone650v() {
    static bool v = false;
    return v;
}
// § dimFoldAdjusterLeftoverErased650v (v11u650, R11V650_DIMFOLDGC_OFF) —
// every constant § dimSizeEnumConstFoldIsEnumValue650 wrote (all value
// forms); after the adjuster, those the design walk no longer reaches leave
// the serializer (TypeEmit.cpp dimFoldLeftovers650v).
inline std::vector<UHDM::constant*>& dimFoldMade650v() {
    static std::vector<UHDM::constant*> v;
    return v;
}

// ---------------------------------------------------------------- pass 655
// § patMemberBoundCopy655 (r11u655, R11U655_PATMEMBOUND_OFF) — the member
// constant copy a packed range bound took, per (declaring scope, bound
// syntax, declared name's text): the elaborated port and the net of one
// declaration share it (TypeEmit makeTypespec writes and reads).
inline std::map<std::tuple<const void*, const void*, const void*>, UHDM::constant*>&
memberBoundCopy655() {
    static std::map<std::tuple<const void*, const void*, const void*>, UHDM::constant*> v;
    return v;
}

// ---- pass 657 (tests/LAWS.md; tools/probe/v11u657repro) ----
// § pkgAliasBitsAdjLeftoverGc657v (v11u657, R11V657_ADJGC_OFF) — the
// objects of the bounds § pkgAliasBitsKeeps657 writes unfolded, and their
// values; the --elabuhdm run drops what of them the elaborator and the
// adjuster left unreached, with the constants they minted for them and
// attached nowhere (uhdm_main.cpp).
inline std::vector<UHDM::any*>& aliasBitsCalls657v() {
    static std::vector<UHDM::any*> v;
    return v;
}
inline std::set<int64_t>& aliasBitsValues657v() {
    static std::set<int64_t> v;
    return v;
}
// the objects before the elaborator, taken when the collection is armed
// (--elabuhdm, the law kept a bound, the fix on)
inline std::unordered_set<const UHDM::any*>& aliasBitsPre657v() {
    static std::unordered_set<const UHDM::any*> v;
    return v;
}
inline bool& aliasBitsGcArmed657v() {
    static bool v = false;
    return v;
}

// ---------------------------------------------------------------- pass 661
// § genScopeAnonEnumLeftoverErased661v (v11u661, R11V661_ENUMGC_OFF) — the
// enum_typespecs § genScopeAnonEnumVar661 wrote in the elaborated gen_scopes;
// after the adjuster, the variables bound to them that the design walk no
// longer reaches leave the serializer (ModuleEmit.cpp anonEnumLeftovers661v).
inline std::set<const void*>& anonEnumTs661v() {
    static std::set<const void*> v;
    return v;
}

// ---------------------------------------------------------------- pass 660
// § intFoldSharesRetTs660 (r11u660, R11U660_INTFOLDTS_OFF) — the folded call
// constants § callFoldFlowKind660 answered INT for (ModuleEmit.cpp, the
// module-scope and generate-scope sites); the typing of
// § evalFuncFoldRetTs497 (TaskFuncEmit.cpp) binds their declared typespec
// without a clone.
inline std::set<const UHDM::constant*>& intFoldKnown660() {
    static std::set<const UHDM::constant*> v;
    return v;
}

// ---------------------------------------------------------------- pass 651
// § caCopyCallValueTs651 (r11u651, R11U651_CACALLTS_OFF) — the reference of
// an elaborated continuous assignment's copy of a call-valued typed
// parameter, with the typespec the drain gave it (ModuleEmit.cpp); after the
// evaluation replay the reference is re-pointed at a clone of the typespec
// the parameter's param_assign Rhs carries (UhdmExporter.cpp).
struct CaCallTs651 {
    UHDM::ref_typespec* rt = nullptr;
    UHDM::typespec* made = nullptr;
    std::string name;
};
inline std::vector<CaCallTs651>& caCallTs651() {
    static std::vector<CaCallTs651> v;
    return v;
}

// ---------------------------------------------------------------- pass 662
// § arrayElemWrittenConnWhole662 (r11u662, R11U662_ARRCONNWHOLE_OFF) — the
// file and span (line, column, end line, end column) of every written actual
// the law emitted; after the --elabuhdm elaborator, what lies in such a span
// and nothing reaches leaves the file (ModuleEmit.cpp arrConnWholeSweep662).
inline std::set<std::tuple<std::string, uint32_t, uint32_t, uint32_t, uint32_t>>&
arrConnWholeSpans662() {
    static std::set<std::tuple<std::string, uint32_t, uint32_t, uint32_t, uint32_t>> v;
    return v;
}
// § ifaceElemRefLeftoverErase662v (v11u662, R11V662_IFELEMREF_OFF) — the
// replaced ref_objs of interface-array element actuals in a ref_module the
// pass-662 law lists; ModuleEmit.cpp arrConnWholeSweep662 erases them before
// the save under § arrConnWholeSweepRefProof662v.
inline std::set<const UHDM::any*>& ifElemRefLeftover662v() {
    static std::set<const UHDM::any*> v;
    return v;
}

// ===== r11u664 =====
// § tfSigningOnlyFormalTyped664 (TaskFuncEmit.cpp): the logic_typespec minted
// for a signing-only formal declaration, keyed by its type syntax and the
// io_decl list being written (one per emitted subroutine), so every
// declarator of one declaration (`input signed b, c;`) shares it.
inline std::map<std::pair<const void*, const void*>, UHDM::logic_typespec*>&
tfSigningTs664() {
    static std::map<std::pair<const void*, const void*>, UHDM::logic_typespec*> v;
    return v;
}

// ---------------------------------------------------------------- pass 663
// § bitRangeOvPatChain663v (v11u663, R11V663_CHAIN_OFF) — the instance
// parameters (packed `bit` formals) whose elaborated param_assign Rhs
// § bitRangeOvPatReorder663 kept as the pattern operation (ParamEmit.cpp);
// the unreduced-override road (ovUnreduced9) abstains for an actual that
// reads one, so an inner instance the chain rule does not take keeps the
// base's fold.
inline std::set<const slang::ast::ParameterSymbol*>& bitRangeOp663() {
    static std::set<const slang::ast::ParameterSymbol*> v;
    return v;
}

// ---------------------------------------------------------------- pass 665
// § enumConstModParamRef665 (r11u665, R11U665_ENUMMODPARAM_OFF) — the
// enum_consts the law valued from a module parameter's default: the
// elaborated continuous-assignment fold of one decompiles the Value's digits
// (ModuleEmit.cpp, the enum right-side fold).
inline std::set<const void*>& enumModParam665() {
    static std::set<const void*> v;
    return v;
}
// § boundCallReadsRange665 (r11u665, R11U665_BOUNDCALLRANGE_OFF) — the
// elaborated array_var ranges of each array, by its instance object and
// name (TypeEmit's array_var
// maker writes, buildUnpackedRanges' bound calls read).
inline std::map<std::pair<const void*, std::string>, void*>& arrVarRanges665() {
    static std::map<std::pair<const void*, std::string>, void*> v;
    return v;
}
// § streamSliceRefGc665v (v11u665, R11V665_STREAMGC_OFF) — the slice
// references § streamSliceValueRef665 wrote (ExprEmit.cpp); the --elabuhdm
// run drops those the elaborator's clone left unreached (uhdm_main.cpp).
inline std::vector<UHDM::any*>& streamSliceRefs665v() {
    static std::vector<UHDM::any*> v;
    return v;
}

// ---------------------------------------------------------------- pass 666
// § labelNamesAtomicStmt666 (r11u666, R11U666_LABELSTMT_OFF) — the labelled
// `if` / `case` statement whose CONDITION is written under the enclosing
// scope's prefix (the condition is parented at the enclosing scope, outside
// the label), and that prefix; read and cleared by the Conditional and Case
// arms of StmtEmit.cpp for that statement only.
inline const void*& lblCondStmt666() {
    static const void* v = nullptr;
    return v;
}
inline std::string& lblCondPfx666() {
    static std::string v;
    return v;
}
// § memberLeakFormalIsActual666 (r11u666, R11U666_LEAKACTUAL_OFF) — a leaked
// struct-member write whose right side is a bare formal of the subroutine
// (StmtEmit/ExprEmit's leak site records it), and the actual objects the
// definition-view continuous assignments pass to that subroutine (keyed by
// subroutine and formal; the last one written wins).  The post pass in
// UhdmExporter.cpp points each recorded member at its actual.
struct MemberLeak666 {
    UHDM::typespec_member* m = nullptr;
    const void* sub = nullptr;
    const void* formal = nullptr;
};
inline std::vector<MemberLeak666>& memberLeak666() {
    static std::vector<MemberLeak666> v;
    return v;
}
inline std::map<std::pair<const void*, const void*>, UHDM::expr*>& leakActual666() {
    static std::map<std::pair<const void*, const void*>, UHDM::expr*> v;
    return v;
}
// the same for the ELABORATED generate-scope continuous assignments, which
// the evaluator reduces after every definition-view one (these win)
inline std::map<std::pair<const void*, const void*>, UHDM::expr*>& leakActualGen666() {
    static std::map<std::pair<const void*, const void*>, UHDM::expr*> v;
    return v;
}
// § leakOneDefinition666v (v11u666, R11V666_LEAKONEDEF_OFF) — per entry of the
// two maps above, the module definition (VpiDefName) its calls stand in; "\x01"
// once calls from two definitions (or an unknown one) wrote it: the post pass
// leaves such a member at the base's object.
inline std::map<std::pair<const void*, const void*>, std::string>& leakDef666v() {
    static std::map<std::pair<const void*, const void*>, std::string> v;
    return v;
}

// ---------------------------------------------------------------- pass 668
// § connSelConstParentAbstains668v (v11u668, R11V668_CONNSELPARENT_OFF) —
// the whole actual of the ELABORATED child port connection being emitted
// (ModuleEmit.cpp, set with § elabConnEmit21; null outside one).
// § connParamSelFoldBin668 finds the select's parent expression in it.
inline const slang::ast::Expression*& connRoot668v() {
    static const slang::ast::Expression* e = nullptr;
    return e;
}

// ===== r11u670 =====
// § unitOobBodyBindsAsUnitSub670 (TaskFuncEmit.cpp, ExprEmit.cpp): true while
// the body of a `$unit` class's out-of-body function listed on the design is
// emitted; the references the eager bindVariable walk of a `$unit`
// subroutine binds there (a statement condition, an increment/decrement
// operand) are recorded so § unitOobBodyArgRefUnbound432's walk spares them.
inline bool& unitOobBody670() {
    static bool v = false;
    return v;
}
inline std::unordered_set<const UHDM::any*>& unitOobEagerRefs670() {
    static std::unordered_set<const UHDM::any*> v;
    return v;
}

// ---- pass 672 ----
// § pkgTdMultiDimWrapped672 (r11u672, R11U672_MULTIDIMWRAP_OFF) — the
// declaration whose multi-dim wrapper the definition net binds (set around
// its makeTypespec call in ModuleEmit.cpp): the 576v package-net abstention
// in makeTypespec stands down for it.
inline const void*& multiDimWrapSym672() {
    static const void* v = nullptr;
    return v;
}

// ===== r11u676 =====
// § genProcNetRefTakesBlockSel676 (ExprEmit.cpp, StmtEmit.cpp endSelTrack):
// the whole references of an elaborated generate-scope process to a name the
// scope does not declare (a module net, a port) that the base leaves unbound:
// the reference, its symbol (as an opaque key) and its enclosing block chain,
// innermost first.  endSelTrack binds each to the first direct select lvalue
// of that name in its chain and clears the list.
struct GenProcNetRef676 {
    UHDM::ref_obj* ref;
    const void* sym;
    std::vector<int> chain;
};
inline std::vector<GenProcNetRef676>& genProcNetRefs676() {
    static std::vector<GenProcNetRef676> v;
    return v;
}

// ---- pass 678 ----
// § pvIfacePortNestedView678 (r11u678, R11U678_PVIFACEPORT_OFF) — the sink
// the module port loop (ModuleEmit.cpp) hands emitInterfaceInstance while it
// builds a PORT VIEW: the nested views of the interface's own interface-typed
// ports are collected here, in Surelog's listing order, and the module lists
// them right after the port view.  Null outside such a call.
inline std::vector<UHDM::interface_inst*>*& pvNestedSink678() {
    static std::vector<UHDM::interface_inst*>* v = nullptr;
    return v;
}

// ===== v11u682 =====
// § bitsLitUnsizedCloneTsCopy682v (ModuleEmit.cpp, the stamp of an
// elaborated cell's kept `$bits` call; UhdmExporter.cpp, the drain of the
// pending system-call typespecs): the stamped result references of the cells
// writeCont_assign clones for an unsized constant.  The drain binds each to
// a copy of the left side's typespec parented at the reference.
inline std::set<const void*>& unszTsCopy682v() {
    static std::set<const void*> v;
    return v;
}

// ===== r11u684 =====
// § pkgPatMemberParamClone684 / § pkgPatFlatMemberParamTs684 (ExprEmit.cpp,
// ParamEmit.cpp): an element of a package struct pattern that reads a
// package parameter, and the parameter's Rhs constant it copies.  The
// design-final drain (UhdmExporter.cpp finish241, after law 568's) binds the
// element's typespec reference to the Rhs's actual as the design ends; `rt`
// null means the reference is made there (none was written), named `full`.
struct PatMemberParamTs684 {
    UHDM::constant* c;
    UHDM::ref_typespec* rt;
    const UHDM::constant* src;
    std::string full;
};
inline std::vector<PatMemberParamTs684>& patMemberParamTs684() {
    static std::vector<PatMemberParamTs684> v;
    return v;
}

// ---- pass 685 ----
// § ifaceHdrSameNameGenBindsView685 (r11u685, R11U685_HDRSAMENAME_OFF) — the
// FIRST nested view of an interface-typed header port minted in a generate
// scope, by "<generate scope path>.<port name>": every later interface
// instance of that scope whose actual is written with the port's name binds
// it (golden tests/probe/r11u685repro/cases/N n16: y's HighConn reads
// work@dut.g[0].x.t).
inline std::map<std::string, UHDM::interface_inst*>& hdrSameNameView685() {
    static std::map<std::string, UHDM::interface_inst*> m;
    return m;
}
// § castSiteCopyKeepsRef685v (v11u685, R11V685_CASTSITECOPY_OFF) — the
// per-cast copies § modTdCastSiteTs685 binds, parented at the cast's
// ref_typespec: § contAssignLhsTsUnparented134's key-wide unparenting
// leaves them where they are.
inline std::set<const UHDM::BaseClass*>& castSiteCopy685v() {
    static std::set<const UHDM::BaseClass*> s;
    return s;
}

// ---- pass 688 ----
// § pkgParamArgRebindTop688 (ExprEmit.cpp records, UhdmExporter.cpp
// exportDesign applies): a bare package-parameter actual of a call that is a
// continuous assignment's whole right side, with the formal typespec its
// stamp binds: the parameter symbol (an opaque key into pkgParamObjTop) and
// the formal's typespec.
struct PkgParamArgRebind688 {
    const void* sym;
    UHDM::typespec* ts;
};
inline std::vector<PkgParamArgRebind688>& pkgParamArgRebind688() {
    static std::vector<PkgParamArgRebind688> v;
    return v;
}

// § ovGenLpCmpBinCopy690 (r11u690, R11U690_OVGENLPBIN_OFF) -- set while
// emitParameters builds a reference-style port view, whose param_assigns
// read the interface's default (golden iface_actual_child_port_name_outer_
// genscope `u_connector.receiver_if` LOCAL: UINT:1), so the copy of an
// overriding generate parameter's BIN form stays out of it.
inline bool& portViewParams690() {
    static bool b = false;
    return b;
}

// § aliasCloneMemberFinalLoc690v (v11u690, R11V690_ALIASCLONELOC_OFF) and
// § aliasClonePkgMemberAbstain690v (R11V690_ALIASPKGMEMBER_OFF) -- each copy
// § aliasCloneMemberTdClone690 makes, with the member reference that holds
// it and the typespec it copies; at design end the copy takes the span of
// the typespec of its name and kind its owner lists, and the copy of a
// package's typespec whose span moved is given up.
inline std::vector<std::tuple<UHDM::typespec*, const UHDM::ref_typespec*, const UHDM::typespec*>>&
aliasCloneLoc690v() {
    static std::vector<std::tuple<UHDM::typespec*, const UHDM::ref_typespec*, const UHDM::typespec*>> v;
    return v;
}

// § defGenLpConstCallTernary690v (v11u690, R11V690_DEFCALLTERNARY_OFF) --
// set while § defGenLpConstCall690 emits a generate parameter's initializer
// in the definition listing, so a conditional operator's branches can drop
// the callee-name span.
inline bool& defGenLpCall690v() {
    static bool b = false;
    return b;
}

// ===== r11u692 =====
// § clsScopedAliasRenamesTarget692 (UhdmExporter.cpp, buildClassTypedefTs,
// emitClassTypedefs, drainClassNestedTdGroups54; ModuleEmit.cpp,
// buildClassRep25): the class typespecs the law owns (the target's object
// it renamed, and the clones of it a later alias of the same target gets).
// They leave § classNestedClassTdGroupNoAnchor54's groups and never
// represent their class (§ classRepresentativeIsFirstBoundTypedef25).
inline std::set<const UHDM::BaseClass*>& clsAliasOut692() {
    static std::set<const UHDM::BaseClass*> s;
    return s;
}
// ...and the aliases (TypeAliasType) whose class lists the renamed object
// without becoming its parent (the target's class stays the parent).
inline std::set<const void*>& clsAliasNoReparent692() {
    static std::set<const void*> s;
    return s;
}
// § elabConnHpPsBoundParamOperand692 (ExprEmit.cpp, the hier_path simple
// part-select arm; ModuleEmit.cpp, after § connPathRootTs53 at the
// elaborated port connection): the typespec references of the folded
// parameter operands, named once the connection's path is known
// (`<instance>.<port>.<path>.<member>`).
struct HpPsParamRef692 {
    UHDM::ref_typespec* rt;
    UHDM::hier_path* hp;
    std::string member;
};
inline std::vector<HpPsParamRef692>& hpPsParamRefs692() {
    static std::vector<HpPsParamRef692> v;
    return v;
}
// ...and the scope holding the instantiation whose ELABORATED connection
// actual is being emitted (ModuleEmit.cpp, beside § connRoot668v; null
// outside one).
// ...and the typespec each folded operand's reference is bound to: a copy
// of the parameter's Rhs typespec (or its declared one), made after every
// module's parameter typespecs drained.
struct HpPsParamBind692 {
    UHDM::ref_typespec* rt;
    const UHDM::ref_typespec* src;
    const UHDM::ref_typespec* alt;
};
inline std::vector<HpPsParamBind692>& hpPsParamBinds692() {
    static std::vector<HpPsParamBind692> v;
    return v;
}
inline const void*& connHome692() {
    static const void* v = nullptr;
    return v;
}

// § hpReadElemRangeVarSel752 (r11u752) — the full name of the PORT whose
// elaborated high connection is being written (`work@top.k.i`), empty
// outside that window: golden names the var_select of a dotted read written
// as the actual through the port (H h14), where the expression writer's
// prefix is the instantiating scope.
inline std::string& hpConnPortFull752() {
    static std::string v;
    return v;
}

// § genCaPkgParamReadFolds752 (r11u752) — true while the RIGHT side of a
// definition-view generate continuous assignment is written from syntax
// (ModuleEmit's emitDefGenStmts), the window where a `pkg::P` read is
// handed to the expression writer's module-side package-parameter fold.
inline bool& defGenCaRhs752() {
    static bool v = false;
    return v;
}

// § impBareReadNoInstFolds757 (r11u757) — true while the right side of a
// continuous assignment of the DEFINITION listing of a module that has no
// instance is written (ModuleEmit's continuous-assignment loop): golden
// writes a bare read of an imported struct parameter there as the clone of
// the import copy's value, parented to the copy's param_assign.
inline bool& caDefNoInst757() {
    static bool v = false;
    return v;
}

// § structLitFoldNotConcat752v (v11u752) — true while the operands of a
// concatenation whose every operand is a parameter or a literal are
// written (ExprEmit's Concatenation case), read by the package struct fold.
inline bool& concatAllConst752v() {
    static bool v = false;
    return v;
}

// § castEnumCaCopy693 (r11u693, R11U693_CASTENUMCOPY_OFF) — each per-cast
// copy of a module's enum typedef with the listing object it copies: the
// listing's END (line, column, file) can still move after the copy is made
// (§ defNetTypedefEndWrite134, an unpacked variable of the type declared
// after the typedef), and golden's copy reads the moved end (it is made at
// writeCont_assign, after writeNets): design-final copies it over.
inline std::vector<std::pair<UHDM::typespec*, const UHDM::typespec*>>& castEnumCopy693() {
    static std::vector<std::pair<UHDM::typespec*, const UHDM::typespec*>> v;
    return v;
}


// ---- pass 701 ----
// § tdElemElabCopyOtherScope701 (ModuleEmit.cpp emitInterfaceInstance sets
// it around the element typespec of an interface array variable, in the
// home and the port views; TypeEmit.cpp makeTypespec reads it): the
// declaration is an interface variable of an ELABORATED view.
inline bool& ifaceElabElem701() {
    static bool b = false;
    return b;
}
// § pkgTdElemDefCloneOwnRange701 (ModuleEmit.cpp materializeDefNetTs writes
// it; TypeEmit.cpp LAW S's net half reads it): the definition-net clones that
// law gave their own range.
inline std::set<const void*>& defRangeTs701() {
    static std::set<const void*> s;
    return s;
}
// § tdElemElabCopyOtherScope701 (TypeEmit.cpp makeTypespec writes it;
// ModuleEmit.cpp § pkgTdElemDefCloneOwnRange701 reads it): the declarations
// whose elaborated element took the law's clone, so the declaration's own
// clone is the definition side's alone.
inline std::set<const void*>& elabDetached701() {
    static std::set<const void*> s;
    return s;
}
// § pvPlainChainAbstain701v (v11u701; ModuleEmit.cpp writes it where a
// module's interface port view is built, ParamEmit.cpp
// § pvImpPatCopyRefNamed701 reads it): the port views whose port, or an
// interface port of an enclosing module it is connected through, is declared
// without a modport.
inline std::set<const void*>& pvPlainChain701v() {
    static std::set<const void*> s;
    return s;
}

// ---- pass 695 ----
// § pkgNamedDimsTdNoLawSCopy695 (ParamEmit.cpp fills, TypeEmit.cpp
// bareScalarTypedefVarTs and ModuleEmit.cpp materializeDefNetTs read): the
// FACE 3 listing objects L of law pkgTdOfNamedDimsListing111 (a package
// `typedef ele_t [d] T`).  No per-use copy is made of them: golden binds L
// itself at every use.
inline std::set<const UHDM::typespec*>& namedDimsL695() {
    static std::set<const UHDM::typespec*> s;
    return s;
}
// § patParamAggCopyClone695 (ExprEmit.cpp ownPatParamSubst545 fills,
// UhdmExporter.cpp's left-side unparenting reads): the aggregate clones a
// tagged pattern's parameter copy binds; golden keeps them at the copy's
// ref_typespec.
inline std::set<const UHDM::BaseClass*>& patAggClone695() {
    static std::set<const UHDM::BaseClass*> s;
    return s;
}

// ---- pass 694 ----
// § ovDefaultTreeAbstain694v (v11u694, R11V694_OVDEFAULT_OFF) — the generic
// tail of emitParameters is emitting the DECLARATION default of a parameter
// the instantiation overrides (a tree golden does not write in that copy:
// golden writes the actual's).  § topPatValueParent694 abstains inside it.
inline bool& ovDefaultTree694v() {
    static bool b = false;
    return b;
}

// § tpRelayOvrSrcCopy698 (ParamEmit.cpp, emitParameters): the elab-view
// type_parameter that holds each overridden type parameter's typespec, so a
// relay that copies the source's object can put the source's own back at
// its parameter.
inline std::map<const void*, UHDM::any*>& tpHolder698() {
    static std::map<const void*, UHDM::any*> m;
    return m;
}

// ---- pass 699 ----
// § anonMemberArrayListingShape699 (TypeEmit.cpp buildStructTs and
// buildUnionTs push and pop, their unpacked-array member arms read): the
// struct and union typespecs being built, outermost first, each with the
// alias name it is built under (empty for an anonymous struct or union)
// and whether a clone build was in progress.
struct AggBuild699 {
    UHDM::typespec* ts;
    std::string alias;
    bool clone;  // built inside a clone build (cast, parameter or op clone)
};
inline std::vector<AggBuild699>& aggBuild699() {
    static std::vector<AggBuild699> v;
    return v;
}
// § paramCopyCloneShape699v (ParamEmit.cpp patchParamTypespecs sets it for
// its whole run; TypeEmit.cpp anonMemberArrayListing699 reads it): an
// elaborated parameter's typespec copy is being built.
inline bool& paramPatchCtx699v() {
    static bool b = false;
    return b;
}
// § paramCopyCloneShape699v (ParamEmit.cpp makeParamTs sets it for its run):
// a parameter's typespec is being built.
inline bool& paramTsCtx699v() {
    static bool b = false;
    return b;
}
// § anonElemMemberRefChain699 (TypeEmit.cpp) and § pkgNestedElemInst699
// (ParamEmit.cpp): the element typespec of an unpacked-array member written
// in the listing shape (§ anonMemberArrayListingShape699, § anonStructElemMemberTs699):
// an unnamed, parent-free array_typespec whose Elem ref reaches an unnamed
// typespec parented at the member `m` itself.  Null for any other shape.
inline UHDM::typespec* listingArrayElem699(UHDM::typespec* a, const UHDM::BaseClass* m) {
    if (!a || !m || a->UhdmType() != UHDM::uhdmarray_typespec || !a->VpiName().empty() ||
        a->VpiParent())
        return nullptr;
    auto* er = ((UHDM::array_typespec*)a)->Elem_typespec();
    auto* el = er ? (UHDM::typespec*)er->Actual_typespec() : nullptr;
    if (!el || !el->VpiName().empty() || el->VpiParent() != m)
        return nullptr;
    return el;
}
// § ovBitsSelectMemberUnvalued704 (ParamEmit.cpp sets it; TypeEmit.cpp's
// elab miseval splice reads it): an overridden parameter whose actual is a
// `$bits(x[i].m)` Surelog cannot value -> the actual's syntax and the scope
// it resolves in (the instantiating parent's).
struct OvBitsAct704 {
    const slang::syntax::SyntaxNode* syn;
    const slang::ast::Scope* scope;
    UHDM::BaseClass* inst = nullptr;  // the overridden instance's object
};
inline std::map<const slang::ast::Symbol*, OvBitsAct704>& ovBitsAct704() {
    static std::map<const slang::ast::Symbol*, OvBitsAct704> m;
    return m;
}
// ...and the param_assign call of the instance emitted last, by parameter
// name: instances that share one elaborated body share the parameter symbol,
// and a reader takes the call of the instance being emitted.
inline std::map<std::string, UHDM::BaseClass*>& ovBitsLast704() {
    static std::map<std::string, UHDM::BaseClass*> m;
    return m;
}
// ...and every hier_path such a `$bits` argument became (the param_assign's
// and each reader's copy), with the instance it hangs under: the drain at the
// end of exportDesign binds its vpiExpr to the root signal's object.
inline std::vector<std::pair<UHDM::BaseClass*, UHDM::BaseClass*>>& ovBitsHier704() {
    static std::vector<std::pair<UHDM::BaseClass*, UHDM::BaseClass*>> v;
    return v;
}
// § ovBitsCallOfOwnInstance704v (v11u704): the param_assign call by
// (instance object, parameter name), and the instance whose law parameter was
// emitted last within the emitInstance being run (null on entry to each
// emitInstance, restored on its exit).
inline std::map<std::pair<UHDM::BaseClass*, std::string>, UHDM::BaseClass*>& ovBitsByInst704v() {
    static std::map<std::pair<UHDM::BaseClass*, std::string>, UHDM::BaseClass*> m;
    return m;
}
inline UHDM::BaseClass*& ovBitsCur704v() {
    static UHDM::BaseClass* c = nullptr;
    return c;
}
struct OvBitsCurGuard704v {
    UHDM::BaseClass* saved;
    OvBitsCurGuard704v() : saved(ovBitsCur704v()) { ovBitsCur704v() = nullptr; }
    ~OvBitsCurGuard704v() { ovBitsCur704v() = saved; }
};

// ---- pass 700 ----
// § genVecTypedefListed700 (ModuleEmit.cpp emitGenScopes fills and reads):
// the listing objects of gen-block vector typedefs, keyed by the slang
// TypeAliasType.  A gen-block variable typed by one binds the object itself,
// unstamped (golden GT cases).
inline std::map<const void*, UHDM::typespec*>& genVecTd700() {
    static std::map<const void*, UHDM::typespec*> m;
    return m;
}
// The listing objects with their gen_scope: other uses in the design (a net
// of the type, the definition view's declaration) re-parent the shared
// object; golden keeps it at the gen_scope (GT/gt08, gt07).  Restored just
// before the save (uhdm_main.cpp).
inline std::vector<std::pair<UHDM::typespec*, UHDM::BaseClass*>>& genVecTdOwner700() {
    static std::vector<std::pair<UHDM::typespec*, UHDM::BaseClass*>> v;
    return v;
}

// ---------------------------------------------------------------- pass 703 (verifier)
// § pkgAggCopyPerDecl703v (ModuleEmit.cpp) — the declaration (its type
// syntax) of each net pkgAggNets647 lists, by full name: the nets of one
// declaration share one copy.
inline std::map<std::string, const void*>& pkgAggNetDecl703v() {
    static std::map<std::string, const void*> m;
    return m;
}
// § pkgAggCopyKeepsParent703v (UhdmExporter.cpp typedefParentModel134) —
// the copies parented at a net or an interface signal: no other signal's
// continuous assignment reaches them.
inline std::set<const UHDM::BaseClass*>& pkgAggNetCopy703v() {
    static std::set<const UHDM::BaseClass*> s;
    return s;
}
// § pkgAggCopyPerDecl703v (ModuleEmit.cpp emitInterfaceInstance, the port
// site) — the copy of one declaration, by its holder (the interface
// instance object, or the instance symbol of a port) and its type syntax.
inline std::map<std::pair<const void*, const void*>, UHDM::typespec*>& declCopy703v() {
    static std::map<std::pair<const void*, const void*>, UHDM::typespec*> m;
    return m;
}

// ---- pass 705 ----
// § pkgSubOwnBoundRef705 (TypeEmit.cpp makeTypespec fills): the ranges of a
// package subroutine's packed_array_typespec whose bound names a package
// parameter; § pkgSubVarBoundCopy705 (TypeEmit.cpp makeEnumArrayVar,
// TaskFuncEmit.cpp at the § structElemLocalVar687 sites) reads them.
inline std::unordered_set<const UHDM::any*>& pkgSubBoundRng705() {
    static std::unordered_set<const UHDM::any*> v;
    return v;
}
inline bool pkgSubBoundTs705(const UHDM::typespec* ts) {
    if (!ts || ts->UhdmType() != UHDM::uhdmpacked_array_typespec)
        return false;
    if (auto* rs = ((const UHDM::packed_array_typespec*)ts)->Ranges())
        for (auto* r : *rs)
            if (pkgSubBoundRng705().count(r))
                return true;
    return false;
}

// ---- pass 706 ----
// § caConstStructMemberSlice706 (ModuleEmit.cpp records at the elaborated
// cont_assign, UhdmExporter.cpp drains after § caAsmMemberSliceFold): an
// elaborated continuous assignment whose whole right side is a member read
// (any depth) of a packed struct parameter whose elaborated value is a
// constant.  `base` is the instance body's ParameterSymbol (the key of
// elabParamPa); `path` the member names from the root struct down; `off` the
// MSB-first offset of the leaf in the root's `total` bits.
struct CaConstMember706 {
    UHDM::instance* m = nullptr;
    UHDM::cont_assign* ca = nullptr;
    bool shared = false;
    const void* base = nullptr;
    std::vector<std::string> path;
    int32_t off = 0, mw = 0, total = 0, lhsBits = 0;
    std::string prefix;
};
inline std::vector<CaConstMember706>& caConstMember706() {
    static std::vector<CaConstMember706> v;
    return v;
}

// ---- pass 715 ----
// § asmRefPkgHolderBits715v (ParamEmit.cpp: emitParameters fills, the
// asmRefPa drain reads): the PACKAGE holder's own elaborated param_assign of
// a package parameter (an import copy in a module never overwrites it).
inline std::unordered_map<const void*, UHDM::param_assign*>& pkgHolderPa715v() {
    static std::unordered_map<const void*, UHDM::param_assign*> m;
    return m;
}

// ---- pass 709 ----
// § callRetDecLitShareTs709v (ParamEmit.cpp emitParameters, the
// § callRetDecLitInt709 arm, fills; TaskFuncEmit.cpp, the typed-parameter
// fold typespec loop of pass 519, reads): the INT constants that law wrote
// for a parameter's fold.
inline std::unordered_set<const UHDM::any*>& retDecLitConst709v() {
    static std::unordered_set<const UHDM::any*> v;
    return v;
}

// ---- pass 708 ----
// § defGenLpPathSel708 (ModuleEmit.cpp sets it around the right side of a
// definition-view generate-block parameter; TypeEmit.cpp defGenRoute161
// reads it): that right side is written by the SEL path writer.
inline bool& defGenLpPath708() {
    static bool b = false;
    return b;
}
// § phantomKeepsAsmImportConstOnce708v (ParamEmit.cpp): the definitions (and
// parameter names) § phantomKeepsAsmImportConst708 already fired for; a later
// instance of the definition abstains (golden keeps one import copy).
inline std::set<std::string>& phOrphanDone708v() {
    static std::set<std::string> s;
    return s;
}

// ---- pass 711 ----
// § pvMemberReadPatTsNamed711 (ModuleEmit.cpp, the interface port-view site;
// stamped design-final in ParamEmit.cpp after ifPortViewPas419): a plain
// interface port view and, by parameter name, the member chains its
// interface's parameter initializers read.
struct PvMemberRead711 {
    UHDM::interface_inst* ii = nullptr;
    std::map<std::string, std::vector<std::vector<std::string>>> reads;
};
inline std::vector<PvMemberRead711>& pvMemberRead711() {
    static std::vector<PvMemberRead711> v;
    return v;
}

// ---- pass 714 ----
// § caseBReadSharesLeftover714 (ParamEmit.cpp, the leftover drain of
// § patLeftoverOrphanCopy151, fills; ModuleEmit.cpp, the case-B member read
// of § spVoidCastCaseB109's deferred rebuild, reads): the caller pattern
// element a stamp read, and the leftover copy the drain made of it.
inline std::map<const UHDM::any*, UHDM::expr*>& leftCopy714() {
    static std::map<const UHDM::any*, UHDM::expr*> v;
    return v;
}

// ---- pass 716 ----
// § enumArrParamClone716 (ParamEmit.cpp makeParamTs): the deep clones of an
// enum-array package typedef listing that type an elaborated parameter;
// § enumArrPatBin716 reads them at the parameter's drain (clone -> the
// listing it copies, which the folded value's reference binds).
inline std::map<const void*, UHDM::typespec*>& enumArrParamClone716() {
    static std::map<const void*, UHDM::typespec*> v;
    return v;
}

// ---- pass 718 ----
// § foldBindsLocalTdClone718 (TaskFuncEmit.cpp): a parameter fold's
// constant, the subroutine local its value was stored under, and the
// typespec the fold read off that local when it was bound.
struct FoldLocalTd718 {
    UHDM::constant* c = nullptr;
    const UHDM::variables* var = nullptr;
    const UHDM::typespec* was = nullptr;
};
inline std::vector<FoldLocalTd718>& foldLocalTd718() {
    static std::vector<FoldLocalTd718> v;
    return v;
}

// ---- pass 717 ----
// § unitExplicitImportTfListed717 (ModuleEmit.cpp, the generate-block site;
// listed design-final in UhdmExporter.cpp): every elaborated gen_scope with
// the compilation-unit explicitly imported subroutines that reach its
// module, in creation order.
inline std::vector<std::pair<UHDM::gen_scope*, std::vector<UHDM::task_func*>>>&
genScopeUnitTf717() {
    static std::vector<std::pair<UHDM::gen_scope*, std::vector<UHDM::task_func*>>> v;
    return v;
}

// ---- pass 720 ----
// § ifaceBoundLeafSharedLast720 (TypeEmit.cpp, the § ifaceBoundLeafTs624
// site; ModuleEmit.cpp, the port view and its modport members): the port
// view being written (0 none, 1 with a modport, 2 without); the one leaf
// constant of an interface instance body's struct-parameter-field bound per
// member path, with its reference.
inline int& pvModport720() {
    static int v = 0;
    return v;
}
inline std::map<std::pair<const void*, std::string>,
                std::pair<UHDM::constant*, UHDM::ref_typespec*>>&
boundLeaf720() {
    static std::map<std::pair<const void*, std::string>,
                    std::pair<UHDM::constant*, UHDM::ref_typespec*>>
        v;
    return v;
}
// § ifaceBoundLeafDeclLast720v (v11u720, R11V720_LEAFDECLLAST_OFF;
// TypeEmit.cpp records, ModuleEmit.cpp names): per boundLeaf720 key, the
// LAST declarator of the interface whose unpacked bound reads the path (its
// name) and whether its element type is a struct (a modport view names that
// one by its bare name).
inline std::map<std::pair<const void*, std::string>, std::pair<std::string, bool>>&
boundLeafLast720v() {
    static std::map<std::pair<const void*, std::string>, std::pair<std::string, bool>> v;
    return v;
}

// ---- pass 719 ----
// § unitAliasTdAtBaseClone719 (UhdmExporter.cpp: recorded at the $unit
// typedef and nettype listings, applied design-final in sync587): a $unit
// listing whose written type names a struct or union typedef, the syntax of
// the typedef at the end of the alias chain, and the listing's own name.
struct UnitAlias719 {
    UHDM::typespec* ts = nullptr;
    const void* baseSyn = nullptr;
    std::string name;
    // § unitNettypeOfNettype719v: the nettype a $unit nettype is declared
    // over (`nettype n1_t n2_t;`), empty otherwise.
    std::string baseNet;
};
inline std::vector<UnitAlias719>& unitAlias719() {
    static std::vector<UnitAlias719> v;
    return v;
}
// § scopedVecTdPortTsShared719: the port wrappers of a `pkg::T [d]` port
// (no location, element bound to the listing).
inline std::set<const void*>& scopedVecPortTs719() {
    static std::set<const void*> s;
    return s;
}
// § caElemMemberFoldsLeaf725: an elaborated module cont_assign `o = X[i].m`
// that shares the definition's cell, recorded for the design-final drain
// (after law pkgArrParamRefValue538's clones): the slot, the shared cell, the
// instance, the parameter's name, the element index, the member's name and
// field index, and the Lhs width.
struct CaElemMember725 {
    UHDM::VectorOfcont_assign* cas = nullptr;
    size_t idx = 0;
    UHDM::cont_assign* def = nullptr;
    UHDM::instance* m = nullptr;
    std::string name;
    uint64_t elem = 0;
    std::string member;
    uint32_t field = 0;
    uint32_t nfields = 0;
    int32_t lhsWidth = 0;
    std::string tpName;  // the element is typed by this type parameter
};
inline std::vector<CaElemMember725>& caElemMember725() {
    static std::vector<CaElemMember725> v;
    return v;
}
// § tpValueTsIsDefault725: the definition view's type parameters (scope,
// name, the default's typespec) and every value parameter declared with the
// bare name of a type parameter of its own scope (the parameter, its scope,
// the type parameter's name, whether the view is the definition's).
struct TpDefTs725 {
    UHDM::scope* m = nullptr;
    std::string name;
    UHDM::typespec* ts = nullptr;
};
inline std::vector<TpDefTs725>& tpDefTs725() {
    static std::vector<TpDefTs725> v;
    return v;
}
struct TpValParam725 {
    UHDM::parameter* p = nullptr;
    UHDM::scope* m = nullptr;
    std::string tp;
    bool defView = false;
    // § caWholeLhsNullsDefault725v: the body declares a net typed by the
    // type parameter with a declaration assignment (`wire T w = i;`)
    bool netInit = false;
    // § ovrInstOpKeepsOverride725v: an instance view that overrides T and
    // the value parameter both
    bool tOvr = false;
    // § ovrValueDefaultSpanAbstains725v: an instance view that overrides the
    // value parameter by an assignment pattern
    bool vOvr = false;
};
inline std::vector<TpValParam725>& tpValParam725() {
    static std::vector<TpValParam725> v;
    return v;
}
// § relayOvArrTsOwnCopy725: (the relayed override's own array copy, the
// parent's array it copies); the copy's element follows the parent's element
// after § tpValueTsIsDefault725's drain.
inline std::vector<std::pair<UHDM::array_typespec*, const UHDM::array_typespec*>>&
relayOvArrCopy725() {
    static std::vector<std::pair<UHDM::array_typespec*, const UHDM::array_typespec*>> v;
    return v;
}

// ---- pass 722 ----
// § genProcAssertParamRef722 (StmtEmit.cpp, the immediate assertion arms,
// raise; ExprEmit.cpp, the generate-scope process parameter fold, reads):
// the depth of immediate assert / assume / cover CONDITIONS being emitted.
inline int& immAssertCond722() {
    static int v = 0;
    return v;
}
// § genInitialParamRef722 (ModuleEmit.cpp emitGenScopes, set around each
// process; ExprEmit.cpp reads): the generate-scope process being emitted is
// an `initial` procedure.
inline bool& genInitialProc722() {
    static bool v = false;
    return v;
}
// § genCaUnsizedCloneOwnRefsUnbound722 (ModuleEmit.cpp, emitGenScopes,
// records; unsizedRefUnbind722 drains before the save): the Rhs references
// of an unsized-clone cell and their scope's own variables.
inline std::vector<std::pair<UHDM::ref_obj*, std::set<const UHDM::any*>>>&
unszRefs722() {
    static std::vector<std::pair<UHDM::ref_obj*, std::set<const UHDM::any*>>> v;
    return v;
}

// ---- pass 723 ----
// § enumArrTwinElemCopy723 (ParamEmit.cpp): the enum copy the twin's Elem
// binds, the shared listing it copies and that listing's base reference name
// when the copy was made; ModuleEmit.cpp's import-write pass carries a later
// rename of the listing's base reference over to the copy.
struct EnumArrCopy723 {
    UHDM::enum_typespec* copy = nullptr;
    UHDM::enum_typespec* src = nullptr;
    std::string srcBaseName;
};
inline std::vector<EnumArrCopy723>& enumArrCopy723() {
    static std::vector<EnumArrCopy723> v;
    return v;
}
// § elabStructArrPatKept723 (ParamEmit.cpp): the kept pattern operation of
// an import copy and the instance name its typespec reference takes once
// attached (ModuleEmit.cpp names it after the design is built).
inline std::vector<std::pair<UHDM::operation*, std::string>>& structArrKeptOps723() {
    static std::vector<std::pair<UHDM::operation*, std::string>> v;
    return v;
}

// ---- pass 727 ----
// § genPatCastNoParent727v (ExprEmit.cpp, genPatSizeCastFolds727 records;
// genPatCastUnparent727v drains before the save, uhdm_main.cpp): the folded
// cast constants; compared by address only, during a walk of the design.
inline std::unordered_set<const void*>& genPatCast727v() {
    static std::unordered_set<const void*> s;
    return s;
}

// ---- pass 726 ----
// § relayOpValueCopy726 (ParamEmit.cpp deepCopyConcat726 records; the end of
// drainShareDefParamTs re-binds): (copy, source) typespec references of a
// copied concatenation, the copy taking the source's final target.
inline std::vector<std::pair<UHDM::ref_typespec*, const UHDM::ref_typespec*>>&
relayRt726() {
    static std::vector<std::pair<UHDM::ref_typespec*, const UHDM::ref_typespec*>> v;
    return v;
}
// § relayGenChildKeepsFold726v (v11u726, ParamEmit.cpp): the formals whose
// elaborated value § relayOpValueCopy726 made (a copy of the parent's kept
// concatenation); a further relay of one of them that the law does not take
// keeps the base's fold.
inline std::set<const void*>& relayCopied726v() {
    static std::set<const void*> s;
    return s;
}

// ---- pass 728 ----
// § callArgPatParamClone728 / § pkgPatCopyConcatFold728 (ExprEmit.cpp: the
// module-side inlining arm of a package struct parameter's initializer
// raises it; the call-argument loop and the tagged member emission read
// it): the depth of package-parameter initializers being inlined into a
// module's parameter listing.
inline int& pkgInitInline728() {
    static int v = 0;
    return v;
}
// ... and the package parameter whose initializer is being inlined.
inline const void*& pkgInitInlineSym728() {
    static const void* v = nullptr;
    return v;
}
// § callArgPatParamClone728 (ExprEmit.cpp records, ModuleEmit.cpp binds in
// the write phase next to pendingCallArgTs): a reference of the argument
// clone onto the formal's typespec (member empty) or onto the typespec of
// the formal's struct member `member`.
struct ArgCloneTs728 {
    UHDM::ref_typespec* rt = nullptr;
    UHDM::func_call* fc = nullptr;
    size_t idx = 0;
    std::string member;
};
inline std::vector<ArgCloneTs728>& argCloneTs728() {
    static std::vector<ArgCloneTs728> v;
    return v;
}
// § caMemberMultiSelWholeFold728 (ModuleEmit.cpp records, binds in the write
// phase): the folded constant's reference onto the typespec of the member
// `path` of the parameter `param`'s struct typespec.
struct MemberTs728 {
    UHDM::ref_typespec* rt = nullptr;
    const UHDM::parameter* param = nullptr;
    std::vector<std::string> path;
};
inline std::vector<MemberTs728>& memberTs728() {
    static std::vector<MemberTs728> v;
    return v;
}
// § caMemberMultiSelWholeFold728: the one folded constant per (module
// instance, member path) every later read of the member in that instance
// shares (golden I i01).
inline std::map<std::pair<const void*, std::string>, UHDM::constant*>& multiSelShared728() {
    static std::map<std::pair<const void*, std::string>, UHDM::constant*> v;
    return v;
}

// ---------------------------------------------------------------- pass 730
// § elabEnumArrMemberPatKept730 (r11u730, R11U730_ELABENUMARRPAT_OFF): set
// while the elaborated flat walk of a struct parameter emits the kept pattern
// of a packed-array-of-enum member; the enum names inside it are the enum
// members' literal constants (positional parented at the operation, default
// at the tagged_pattern), in a module's own parameter as in a copy.
inline bool& elabEnumArrPat730() {
    static bool v = false;
    return v;
}
// § pkgElabScopedFoldAbstain730v (v11u730, R11V730_PKGELABSCOPED_OFF): set
// while the package's ELABORATED listing emits a parameter of a non-struct
// type that some scope reads as `pkg::NAME` (golden folds that listing's
// value to one constant; the base keeps an operation there): the enum fold
// of pkgPosPatOperandReduce730 / pkgDefaultEnumReduce730 abstains in it.
inline bool& pkgElabScopedNonStruct730v() {
    static bool v = false;
    return v;
}
// § pkgElabEnumArrPatTagged730v (v11u730, R11V730_PKGELABTAGGED_OFF): the
// canonical struct type of the package parameter whose ELABORATED listing
// keeps the tagged tree by that law (null otherwise): golden's reduce there
// parents each member value constant at the outer operation and sizes the
// member's pattern operation at the member width (v/A2 a13u CFG2).
inline const void*& pkgElabTaggedStruct730v() {
    static const void* v = nullptr;
    return v;
}

// ---- pass 732 ----
// § aliasDimParamTsListing732 (ParamEmit.cpp records at the parameter's
// typespec reference, both views; the end of drainShareDefParamTs binds):
// the parameter's reference, its param_assign (whose kept operation's
// reference binds too, null when none), the element alias (a
// TypeAliasType) whose definition listing is the target.
struct AliasDimTs732 {
    UHDM::ref_typespec* rt = nullptr;
    UHDM::param_assign* pa = nullptr;
    const void* alias = nullptr;
};
inline std::vector<AliasDimTs732>& aliasDimTs732() {
    static std::vector<AliasDimTs732> v;
    return v;
}
// § portParamKeptPatCopy732 (ModuleEmit.cpp keptPatCopy732 records; the end
// of drainShareDefParamTs re-binds, after aliasDimTs732): (copy, source)
// typespec references of a connection's copy of a kept operation, the copy
// taking the source's final target.
inline std::vector<std::pair<UHDM::ref_typespec*, const UHDM::ref_typespec*>>&
portCopyRt732() {
    static std::vector<std::pair<UHDM::ref_typespec*, const UHDM::ref_typespec*>> v;
    return v;
}

// ---------------------------------------------------------------- pass 735
// § uarPatElemPkgRefKept735 (r11u735, R11U735_UARPATREF_OFF): the element
// expression (implicit conversions stripped) an assignment pattern of an
// UNPACKED-ARRAY type is emitting right now (null otherwise); a struct-typed
// package parameter read as exactly that element in a module parameter's
// definition-view default stays a ref_obj.
inline const void*& uarPatElem735() {
    static const void* v = nullptr;
    return v;
}

// ---- pass 729 ----
// § defaultFillNestedIntArray729 (ParamEmit.cpp): per elaborated parameter
// symbol, the one leaf constant of its expanded default and the number of
// unpacked dimensions; § defaultFillLeafReadShares729 (ModuleEmit.cpp) hands
// it to the continuous assignment that reads one element.
struct DefFillLeaf729 {
    UHDM::constant* leaf = nullptr;
    size_t dims = 0;
};
inline std::map<const void*, DefFillLeaf729>& defFillLeaf729() {
    static std::map<const void*, DefFillLeaf729> m;
    return m;
}
// § foldIndexReadTsCopy729 (TaskFuncEmit.cpp): each typedef copy the law
// wrote and the elaborated scope it was written for; uhdm_main.cpp reduces
// its bounds after UhdmAdjuster (--elabuhdm), which its walk does not reach.
inline std::vector<std::pair<UHDM::typespec*, const UHDM::any*>>& foldTsCopy729() {
    static std::vector<std::pair<UHDM::typespec*, const UHDM::any*>> v;
    return v;
}
// § ovPat2DBindsParamTs729 (ParamEmit.cpp): the override tree's reference and
// its param_assign; uhdm_main.cpp binds the first to the actual of the
// assignment's parameter once the exporter's drains have minted it.
inline std::vector<std::pair<UHDM::ref_typespec*, UHDM::param_assign*>>& ovPat2DTs729() {
    static std::vector<std::pair<UHDM::ref_typespec*, UHDM::param_assign*>> v;
    return v;
}
// § widerThanFirstKeepsCall729v (ParamEmit.cpp, v11u729): per function (its
// declaration syntax), the bit width of the parameter of the first
// elaborated instance whose call § namedElemTypedefOneDimFolds729 reached.
inline std::map<const void*, uint64_t>& firstFoldWidth729v() {
    static std::map<const void*, uint64_t> m;
    return m;
}

// § paramFace3StructClone737 (r11u737): set while the elaborated parameter
// typed by a qualified package struct with a FACE 3 member builds its own
// struct clone (TypeEmit's member arm copies the member's tree, names kept).
inline bool& paramFace3Clone737() {
    static bool v = false;
    return v;
}

// ---------------------------------------------------------------- pass 736
// § pkgElabArrMemberParamClone736 (r11u736, R11U736_ARRMEMBERCLONE_OFF): set
// while the package's ELABORATED listing emits the value of a parameter of an
// unpacked-array type (its elements' struct patterns are emitted under it).
inline bool& pkgElabArrValue736() {
    static bool v = false;
    return v;
}
// § impElabArrMemberParamTs740 (r11u740, R11U740_IMPELABTS_OFF): set while
// a module's ELABORATED copy of an imported package unpacked-array
// parameter emits its value: the package (its symbol) the parameter is of.
inline const void*& impElabArrPkg740() {
    static const void* v = nullptr;
    return v;
}
// § genVarBindsListedVecTd740 (r11u740, R11U740_GENVARTD_OFF): the listing
// objects that law bound to a generate-block local (the gen-scope assign's
// left-side strip leaves their parent).
inline std::set<const void*>& genVarListed740() {
    static std::set<const void*> v;
    return v;
}
// § pkgDefPatReadTsCopy736 (r11u736, R11U736_DEFREADTSCOPY_OFF): the typespec
// references of the constants the package's DEFINITION listing writes for a
// parameter read inside an assignment pattern, with the package's name; the
// design-final drain (UhdmExporter.cpp finish241) binds each to a copy of the
// parameter's typespec.  `at` is the object the read was emitted under.
struct PkgDefPatReadTs736 {
    UHDM::ref_typespec* rt;
    std::string pkg;
    const UHDM::any* at;
};
inline std::vector<PkgDefPatReadTs736>& pkgDefPatReadTs736() {
    static std::vector<PkgDefPatReadTs736> v;
    return v;
}

// ---- pass 739 ----
// § lawSCopyPerDecl739 (TypeEmit.cpp bareScalarTypedefVarTs records, in its
// visiting order; the end of exportDesign reads): the declaration
// references LAW S bound to its memoized copy.
inline std::vector<UHDM::ref_typespec*>& lawSDeclRefs739() {
    static std::vector<UHDM::ref_typespec*> v;
    return v;
}
// Spare state of the pass's later laws (same owner rule).
inline std::vector<std::pair<UHDM::any*, const UHDM::any*>>& pass739Pairs() {
    static std::vector<std::pair<UHDM::any*, const UHDM::any*>> v;
    return v;
}

// § defGenHdrBitsTypeFolds742 (r11u742): set while the definition listing
// emits the header of a BARE module-level generate construct (a gen_for's
// init and condition, a gen_if's and a gen_case's condition), where golden
// folds `$bits(<data type>)` (TypeEmit.cpp, emitSyntaxExpr's $bits arm).
inline bool& genHdrBits742() {
    static bool v = false;
    return v;
}

// ---------------------------------------------------------------- pass 743
// § ternaryLeftoverTakenArm743 (r11u743, R11U743_TERNARM_OFF) and
// § localReadLeftoverStamp743 (r11u743, R11U743_LOCALSTAMP_OFF): the
// leftover a member-by-member builder's member takes when its right side
// reaches its value through a conditional operator or a local variable.
// Keyed by the constant the stamp site minted for the member; `leaf` is the
// slang expression whose own object (or form) the leftover is, `root` the
// expression whose emitted object holds that leaf (the body assignment's
// right side or a local's initializer), `stampVar` the innermost local the
// value went through (its declared typespec is stamped on the leftover).
struct MemLeftLeaf743 {
    const void* leaf = nullptr;
    const void* root = nullptr;
    const void* stampVar = nullptr;
    bool lit = false;
    // § leftoverStandsAsideOtherCall743v (v11u743): the member resolves to the caller's element (`pat`); the
    // drain's pre-pass sets `skip` when the record stands aside.
    bool pat = false;
    bool skip = false;
};
// § leftover743SummonsNo174Copy743v (v11u743, R11V743_NO174_OFF): the
// leftovers the 743 drain installed (a body literal, a local-stamped
// constant); elabParamLeftoverRefUnnamed174 does not make its copy for
// them alone.
inline std::set<const UHDM::any*>& left743v() {
    static std::set<const UHDM::any*> s;
    return s;
}
// § castLeftoverRefNameBareArg743v (v11u743, R11V743_BARENAME_OFF): the
// member leftovers (keyed by the minted constant) whose caller pattern
// argument is a bare name of a package parameter read in a module, with the
// name golden gives the reference (`work@<module>`).
inline std::map<const UHDM::any*, std::string>& patArgBare743v() {
    static std::map<const UHDM::any*, std::string> m;
    return m;
}
inline std::map<const UHDM::any*, MemLeftLeaf743>& memLeftLeaf743() {
    static std::map<const UHDM::any*, MemLeftLeaf743> m;
    return m;
}
// The emitted right side of an initialized local of a package subroutine
// body (keyed by the initializer expression) and the emitted local variable
// (keyed by its symbol); the last emission (the elaborated listing) wins, as
// for the body assignments' right sides (bodyAsgRhsObj).
inline std::map<const void*, UHDM::any*>& bodyInitObj743() {
    static std::map<const void*, UHDM::any*> m;
    return m;
}
inline std::map<const void*, UHDM::any*>& bodyLocalVar743() {
    static std::map<const void*, UHDM::any*> m;
    return m;
}
// § castLeftoverRefNameFromTaggedPattern743 (R11U743_CASTREFNAME_OFF): the
// full name of the elaborated caller pattern's tagged_pattern reference,
// keyed by the element object it holds.
// § moduleCopyKeepsArmSpan743 (R11U743_ARMCOPY_OFF): the span a body
// literal had when the drain made it a member leftover.
struct ArmSpan743 {
    int l = 0, c = 0, el = 0, ec = 0;
};
inline std::map<const UHDM::any*, ArmSpan743>& armSpan743() {
    static std::map<const UHDM::any*, ArmSpan743> m;
    return m;
}
// The member leftovers (keyed by the constant the stamp site minted) whose
// caller pattern argument is written as a package-scoped name (`pk::P`).
inline std::set<const UHDM::any*>& patArgScoped743() {
    static std::set<const UHDM::any*> s;
    return s;
}
inline std::map<const UHDM::any*, std::string>& patElemTpRefName743() {
    static std::map<const UHDM::any*, std::string> m;
    return m;
}

// ---- pass 744 ----
// § recvArgBaseOverLoopVar744 (r11u744, R11U744_RECVARGLOOP_OFF): the direct
// arguments of a class-receiver call that hierCallArgTakesBase39 bound to
// the receiver's own actual (UhdmExporter.cpp exportDesign writes, the
// cloneForIncBindsHomeVar238 drain in ParamEmit.cpp reads and skips).
inline std::set<const UHDM::any*>& recvArgTookBase744() {
    static std::set<const UHDM::any*> v;
    return v;
}

// § genIfPoisonBitwise746 (r11u746): while srlgParamCallUnvalued walks a
// called function under the law, the formals whose single-index select is a
// direct operand of a binary `&`, `|`, `^`, `~^` (the call's arguments decide).
inline std::set<const void*>*& bitwiseFormals746() {
    static std::set<const void*>* p = nullptr;
    return p;
}

// ---- pass 747 ----
// § argLedPasteRun747 (r11u747, R11U747_ARGPASTE_OFF / R11U747_ARGPASTETEXT_OFF):
// per macro-argument buffer that holds a token-paste run whose left operand
// is the actual's token, the tokens slang placed in it (offset -> raw text).
// UhdmExporter.cpp buildMacroExpansions writes; macroInvLineCol and rawText
// read.
inline std::map<uint32_t, std::map<uint32_t, std::string_view>>& argPasteRun747() {
    static std::map<uint32_t, std::map<uint32_t, std::string_view>> v;
    return v;
}
// § pkgParamDefaultIsRef747 (R11U747_PKGPARAMDV_OFF): while a pure virtual
// prototype's formal default is emitted, the prototype's parent scope (a
// slang::ast::Scope, held untyped here); null otherwise.  TaskFuncEmit.cpp
// writes, ExprEmit.cpp's package-parameter arm reads.
inline const void*& pureDvScope747() {
    static const void* v = nullptr;
    return v;
}

// ---- pass 749 ----
// § ifaceScopedTdModHome749 (r11u749, R11U749_IFACETDMOD_OFF): a reference
// written `ic::T` (ic an interface class of a module) whose typedef object
// was not yet listed when the reader was emitted, with the typedef (a slang
// TypeAlias, the key of typedefTs); UhdmExporter.cpp final287 binds it.
inline std::vector<std::pair<UHDM::ref_typespec*, const void*>>& ifaceTdDefer749() {
    static std::vector<std::pair<UHDM::ref_typespec*, const void*>> v;
    return v;
}

// ---- pass 745 ----
// § defGenLpBoundRefUnbound745 (ModuleEmit.cpp, the definition view of a
// generate block's localparams; TypeEmit.cpp emitSyntaxExpr reads): the
// slang Scope of the generate-block localparam whose vector typespec is being
// built, null otherwise.
inline const void*& defGenLpScope745() {
    static const void* v = nullptr;
    return v;
}
// § genLpStructPatternKept745 (ModuleEmit.cpp, the elaborated generate-scope
// parameter listing writes; the pendingGenLpTs drain reads): the typespec
// references of the kept pattern operations, each bound to its own copy of
// the localparam's struct.
inline std::set<const UHDM::any*>& genLpStructPatCrt745() {
    static std::set<const UHDM::any*> v;
    return v;
}
// § genCondElemEvaluated745 (ParamEmit.cpp emitParameters writes, the drain
// drainGenCondElem745 reads): each elaborated module_inst with its slang
// instance body.
inline std::vector<std::pair<UHDM::any*, const void*>>& genCondElemInsts745() {
    static std::vector<std::pair<UHDM::any*, const void*>> v;
    return v;
}

// ---- pass 751 ----
// § builtinClassOutsideClassIsUnsup751 (R11U751_BUILTINCLSUNSUP_OFF): the
// Return variables the law made a ref_var over the placeholder.
// TaskFuncEmit.cpp writes, ModuleEmit.cpp's return-name copy reads.
inline std::unordered_set<const UHDM::any*>& builtinRet751() {
    static std::unordered_set<const UHDM::any*> v;
    return v;
}
// § clsTdRefFormalRetNoStamp751 (R11U751_CLSKEYREFSTAMP_OFF): per class
// (the generic class of a specialization), whether a package-level typedef
// names it.  TaskFuncEmit.cpp clsKeyRefNoStamp751 fills and reads it.
inline std::unordered_map<const void*, bool>& pkgTdNamesClass751() {
    static std::unordered_map<const void*, bool> v;
    return v;
}
// § drillDeclTsLate751v (verifier of pass 751, R11V751_DRILLDECLTS_OFF): the
// loop variables § shadowFormalClsElemMemberDrill751 typed by a property, with
// that property's symbol (a slang::ast::Symbol); StmtEmit.cpp fills it,
// UhdmExporter.cpp exportDesign binds each to the property's declaration
// typespec once every class is listed.
inline std::vector<std::pair<UHDM::ref_typespec*, const void*>>& drillDeclTs751v() {
    static std::vector<std::pair<UHDM::ref_typespec*, const void*>> v;
    return v;
}

// § ppNestedArgCallPopWins767 (r11u767, R11U767_PPNESTPOP_OFF): per source
// buffer, the end offset of every top-level macro call that writes a POP
// record, with the lines its nested call's POP takes off the text after it
// (0: a plain POP, which resyncs); UhdmExporter.cpp's pp166 model fills it.
inline std::map<uint32_t, std::vector<std::pair<uint32_t, int32_t>>>& ppNestPop767() {
    static std::map<uint32_t, std::vector<std::pair<uint32_t, int32_t>>> m;
    return m;
}
// § selfRootLoopVarSharesRoot767 (r11u767, R11U767_SELFROOT_OFF): the loop
// variables that share the typespec of the ROOT property of their dotted
// loop list, with that property's symbol; StmtEmit.cpp fills it,
// UhdmExporter.cpp exportDesign binds each once every class is listed.
inline std::vector<std::pair<UHDM::ref_typespec*, const void*>>& selfRootLoopVarTs767() {
    static std::vector<std::pair<UHDM::ref_typespec*, const void*>> v;
    return v;
}
// § oobClsTdArrPropLoopVarShares753 (r11u753, R11U753_FEPROPTD_OFF): the
// loop variables that share their class property's array_typespec, with that
// property's symbol (a slang::ast::Symbol); StmtEmit.cpp fills it,
// UhdmExporter.cpp exportDesign binds each once every class is listed.
inline std::vector<std::pair<UHDM::ref_typespec*, const void*>>& oobPropLoopVarTs753() {
    static std::vector<std::pair<UHDM::ref_typespec*, const void*>> v;
    return v;
}
// ...and, from exportDesign's drain to uhdm_main's last step before the
// save (oobPropLoopVarBind753, UhdmExporter.cpp): the loop variable's name,
// the property's class and name, and the object the loop variable was bound
// to at the drain.
struct OobPropLoopVar753 {
    std::string loopVar;
    std::string cls;
    std::string prop;
    const UHDM::typespec* from;
};
inline std::vector<OobPropLoopVar753>& oobPropLoopVarLate753() {
    static std::vector<OobPropLoopVar753> v;
    return v;
}

// ---- pass 750 ----
// § ancestorLhsRebind750 (r11u750, R11U750_ANCLHSBIND_OFF): the gen-scope
// cont_assign Lhs refs whose name an ancestor module instance declares
// (ModuleEmit.cpp records them, the design-final drain in ParamEmit.cpp
// binds them the way Surelog's bindVariable walks).
inline std::vector<UHDM::ref_obj*>& ancLhsRebind750() {
    static std::vector<UHDM::ref_obj*> v;
    return v;
}
// § phantomSelfReadKeepsImportTs750 (r11u750, R11U750_PHSELFREAD_OFF): the
// leading phantoms' constants that keep the import's typespec, with the
// import copy (ParamEmit.cpp writes and drains them).
inline std::vector<std::pair<UHDM::constant*, const UHDM::parameter*>>& phSelfRead750() {
    static std::vector<std::pair<UHDM::constant*, const UHDM::parameter*>> v;
    return v;
}
// § phantomFoldReadTs750v (v11u750, R11V750_PHFOLDTS_OFF): the self-read
// phantoms whose decision waits until just before the save: the phantom's
// constant, the import copy, the package typespec reference the phantom
// held at emit time, the typespec it held at the design-final drain and that
// typespec's parent before the drain hung it under the reference (null when
// it did not) (ParamEmit.cpp writes them, uhdm_main.cpp drains them).
struct PhFoldTs750v {
    UHDM::constant* pc;
    const UHDM::parameter* up;
    UHDM::ref_typespec* pkgRef;
    UHDM::typespec* pkgTs;
    const UHDM::any* prevPar;
};
inline std::vector<PhFoldTs750v>& phFoldTs750v() {
    static std::vector<PhFoldTs750v> v;
    return v;
}
// § hpSelParamCloneTs756 (r11u756, R11U756_HPSELCLONE_OFF): the constants a
// syntax-emitted hier_path's indexed part select folded from a bare
// identifier bound, with that identifier (ExprEmit.cpp writes them,
// ModuleEmit.cpp's drainHpSelClone756 drains them after the law 530 stamp).
inline std::unordered_map<const UHDM::constant*, std::string>& hpSelParamClone756() {
    static std::unordered_map<const UHDM::constant*, std::string> m;
    return m;
}

// ---- pass 748 ----
// § ovElemPatSubst748: the typespec references of the element patterns an
// override by an array element substitutes; their name and parent are
// cleared at the end of the design write.
inline std::vector<UHDM::ref_typespec*>& ovElemRt748() {
    static std::vector<UHDM::ref_typespec*> v;
    return v;
}
// § pkgCatCastWideKeeps748: the kept operations of module copies no
// continuous assignment reads whole; their reference is dropped at the end
// of the design write.
inline std::vector<UHDM::operation*>& catBareCopy748() {
    static std::vector<UHDM::operation*> v;
    return v;
}
// § memberConstMove748, an unpacked array: the copy of each importer
// constant a member read takes (one per constant, every read binds it).
inline std::map<const UHDM::any*, UHDM::constant*>& memberMoveUnpCopy748() {
    static std::map<const UHDM::any*, UHDM::constant*> m;
    return m;
}
// § memberRangeMove748: the constants a range read re-parented, which a
// later continuous assignment read takes over (§ memberConstMove748); the
// instance whose range took it.
inline std::map<const UHDM::any*, const UHDM::any*>& memberRangeMoved748() {
    static std::map<const UHDM::any*, const UHDM::any*> m;
    return m;
}
// § overrideMemberCopy748: per instantiation (file, line, column of its
// first token), the members of the element-override array read in the
// part select of another parameter override.
// § readerIpsMemberMove748: the importers (definition names) with a child
// overridden by an element of the array (H h09 against B b02).
inline std::set<std::string>& elemOvReaders748() {
    static std::set<std::string> m;
    return m;
}
inline std::map<std::tuple<std::string, int, int>, std::set<std::string>>& ovSliceReads748() {
    static std::map<std::tuple<std::string, int, int>, std::set<std::string>> m;
    return m;
}
// § catParamReadAbstain748v (v11u748, R11V748_CATPARAMREAD_OFF): per package
// parameter, whether a parameter declaration's initializer is its bare or
// qualified name (scanned once per parameter).
inline std::unordered_map<const void*, bool>& catParamReadMemo748v() {
    static std::unordered_map<const void*, bool> m;
    return m;
}

// ---- pass 754 ----
// § evalRunOpArgFormalTs754 (r11u754, R11U754_EVALOPARG_OFF): the calls the
// replay of § evalFuncLocalLitTs497 reached inside a running body, with the
// subroutine whose body holds the call (slang CallExpression and
// SubroutineSymbol; TaskFuncEmit.cpp writes and reads them).
inline std::vector<std::pair<const void*, const void*>>& evalRunCalls754() {
    static std::vector<std::pair<const void*, const void*>> v;
    return v;
}
// § runOpArgBareByStatement754 (r11u754, R11U754_RUNOPARGBARE_OFF): the
// calls of evalRunCalls754 whose run returned a value (TaskFuncEmit.cpp).
inline std::set<const void*>& evalRunValued754() {
    static std::set<const void*> v;
    return v;
}
// § uninstIfaceParamEnumBare754 (r11u754, R11U754_UNINSTPARAMENUM_OFF): set
// while ModuleEmit.cpp emits the parameters of an interface no instance
// elaborates (ExprEmit.cpp's enum-constant bind reads it).
inline bool& uninstIfaceParam754() {
    static bool v = false;
    return v;
}
// § connIfaceSubNoStaleNet754v (v11u754, R11V754_CONNNONET_OFF): the
// interface definitions § uninstIfaceTdPortConnected754 connected
// (UhdmExporter.cpp writes them, ModuleEmit.cpp reads them).
inline std::set<const void*>& connIfaceDefs754v() {
    static std::set<const void*> v;
    return v;
}
// § qualFoldConsumerParent768v (v11u768, R11V768_FOLDPARENT_OFF): the
// constants § qualEnumFoldOutsideModule768 folded outside a module that
// were left without a parent (ExprEmit.cpp writes them; StmtEmit.cpp's if
// sites parent a condition among them at the if statement).
inline std::set<const void*>& qualFoldNoParent768v() {
    static std::set<const void*> v;
    return v;
}
// § impCopyVarSpecShared769v (v11u769, R11V769_VARSHARE_OFF): the class_typespec
// § impCopySpecSpanByView769 built for an importing instance's elaborated
// variable copy, keyed by (the declaration's written type node, the
// importing instance): every other copy of the same written type in the same
// instance (a second declarator, a second import path) shares it
// (src/ParamEmit.cpp emitPackageVar).
inline std::map<std::pair<const void*, const void*>, void*>& impCopyVarSpec769v() {
    static std::map<std::pair<const void*, const void*>, void*> v;
    return v;
}
// § impCopyVarSpecShared769v's chain abstention (R11V769_VARCHAIN_OFF): the
// instance body whose imported-package copies ModuleEmit.cpp is emitting
// (an InstanceBodySymbol, set around its emitPackageVar call; null outside).
inline const void*& impCopyBody769v() {
    static const void* v = nullptr;
    return v;
}
// ... and the shares a chain instance made per key of impCopyVarSpec769v().
inline std::map<std::pair<const void*, const void*>, int>& impCopyVarShareCount769v() {
    static std::map<std::pair<const void*, const void*>, int> v;
    return v;
}
// § cloneRecvArgOverForVar777 (r11u777): the direct arguments of a method
// call in an import clone that took the receiver's actual
// (§ cloneBuiltinMethodArgBindsReceiver184's drain,
// § cloneMethodArgBindsRecvActual777); the cloneForIncBindsHomeVar238
// drain in ParamEmit.cpp reads and skips them.
inline std::set<const UHDM::any*>& cloneArgTookRecv777() {
    static std::set<const UHDM::any*> v;
    return v;
}

// ---------------------------------------------------------------- pass 775
// § pkgEnumCompileTimeline775: the typespecs the timeline placed (an
// importer copy's formal keeps its moment; § cloneAggTsAtHomeListing241,
// which runs later in the same export, does not re-stamp it).  Cleared at
// the start of every design's drain (two designs exported by one process do
// not share it).
inline std::set<const UHDM::typespec*>& timelineDone775() {
    static std::set<const UHDM::typespec*> v;
    return v;
}

// ---------------------------------------------------------------- pass 780
// § tpDimPkdArrDefWrapShared780v: the DEFINITION view's wrapper of
// § tpDimPkdArrWraps780, one per written type (its syntax node) over one
// default object: every declarator and the port of that one written type
// read the same object.
inline std::map<std::pair<const void*, const void*>, UHDM::typespec*>& pkdDefWrap780v() {
    static std::map<std::pair<const void*, const void*>, UHDM::typespec*> v;
    return v;
}

// ---------------------------------------------------------------- pass 782
// § phantomHdrListImportTs782: per "<definition>.<name>", the definition's
// dropped import copy (its Lhs parameter and its Rhs constant) and the
// phantom value references of every instance, bound to that parameter's
// typespec design-final (src/ParamEmit.cpp).
struct PhHdr782 {
    UHDM::parameter* up = nullptr;
    UHDM::constant* oc = nullptr;
    std::vector<UHDM::ref_typespec*> vals;
};
inline std::map<std::string, PhHdr782>& phHdrRec782() {
    static std::map<std::string, PhHdr782> v;
    return v;
}

// ---------------------------------------------------------------- pass 783
// § impCopyArgLateWire783: the interface definitions whose first elaborated
// instance has written its late-binding wires (later instances mint none).
inline std::set<const void*>& impArgWireDefs783() {
    static std::set<const void*> v;
    return v;
}
// § hoistPoolAnyImport783 / § thisHeldByImport783: per module definition
// listing (the def-view module_inst), the packages it holds only through an
// explicit, block-level or subroutine import (the forwarded late-binding
// list without the routines' listing).
inline std::map<const void*, std::set<std::string>>& heldPkgs783() {
    static std::map<const void*, std::set<std::string>> v;
    return v;
}

// ---------------------------------------------------------------- pass 786
// § cloneRetPassArgShare786: the call (a slang CallExpression) of an
// importer's copy whose actual pkgRetCallPassArgShare457 hands back; the
// actual is moved to the call's own parent
inline const void*& clonePassCall786() {
    static const void* v = nullptr;
    return v;
}

// ---------------------------------------------------------------- pass 787
// § explicitImportClassKeyOnly787: per definition name (VpiDefName, shared by
// every view), the packages it reaches only through explicit import items,
// each with the item names it imports.
inline std::map<std::string, std::map<std::string, std::set<std::string>>>& expClsKeyNames787() {
    static std::map<std::string, std::map<std::string, std::set<std::string>>> v;
    return v;
}

// ---------------------------------------------------------------- pass 792
// § blockImportSplicePos792: each forwarded late-binding wire a module's
// definition listing minted (bindHoistedClassPropRefs), with the package
// (a slang PackageSymbol) whose out-of-body body it came from.
inline std::map<const void*, const void*>& hoistNetPkg792() {
    static std::map<const void*, const void*> v;
    return v;
}

// ---------------------------------------------------------------- pass 789
// § genCallFoldUnbound64_789: the generate-scope call folds whose left side
// binds no variable (no adjustSize: the evaluator's 64 bits, and the typing
// of § evalFuncFoldRetTs497 binds the declared typespec without a clone)
inline std::set<const UHDM::constant*>& genUnboundFold789() {
    static std::set<const UHDM::constant*> v;
    return v;
}

// ---------------------------------------------------------------- pass 793
// § caXzParamWidenClone793: the continuous assignments whose right side reads
// a parameter's x/z binary constant into a wider whole-name left side; at the
// design-final drain each gets a widened clone of that constant (the
// UHDM::constant, the UHDM::cont_assign, the left side's width, and the
// constant's value and size when the assignment read it: a later reader may
// truncate the shared constant in place).
struct XzWiden793 {
    void* c;
    void* ca;
    int w;
    std::string v;
    int orig;
};
inline std::vector<XzWiden793>& xzWiden793() {
    static std::vector<XzWiden793> v;
    return v;
}

// ---------------------------------------------------------------- pass 796
// § impTdOfTdChainCopy796: the definition listings' references of an import
// copy typed by a typedef of a typedef, with the instance and separator of
// their chain; the chains are written once the alias targets are bound
// (src/UhdmExporter.cpp, after pendingAliasChainTgt).
struct TdTdRec796 {
    UHDM::ref_typespec* rt = nullptr;
    UHDM::instance* inst = nullptr;
    std::string sep;
    // § tdTdLinkOwnHome796v: the instance of the links after the head
    // (the target typedef's home); null = inst.
    UHDM::instance* inst2 = nullptr;
};
inline std::vector<TdTdRec796>& tdTdRecs796() {
    static std::vector<TdTdRec796> v;
    return v;
}
// The chain heads the law wrote.
inline std::set<const void*>& tdTdCopies796() {
    static std::set<const void*> v;
    return v;
}
// § foldCloneSkipsBitMidAlias796v: the alias references
// § pkgTdOfTdBitMidAlias796 wrote on bare bit middles.
inline std::set<const void*>& bitMidRefs796v() {
    static std::set<const void*> v;
    return v;
}
// The elaborated listings (scope, parameter name) that already hold a chain.
inline std::set<std::pair<const void*, std::string>>& tdTdElabSeen796() {
    static std::set<std::pair<const void*, std::string>> v;
    return v;
}

// ---------------------------------------------------------------- pass 798
// § unitCatGenValued798: the $unit parameters the file pass leaves without a
// value only because of a concatenation the evaluator folds (directly, or
// through reading such parameters only); the module parameters recorded as
// misevaluated only because of them; and the flag that is up while a
// generate condition or loop bound is decided.
inline std::set<const void*>& unitCatValued798() {
    static std::set<const void*> v;
    return v;
}
inline std::set<const void*>& elabMisevalCatOnly798() {
    static std::set<const void*> v;
    return v;
}
inline bool& genCondCtx798() {
    static bool v = false;
    return v;
}

// ---------------------------------------------------------------- pass 799
// § unitParamReadTsClone799: the elaborated value constants of parameters
// whose initializer is the bare name of a compilation-unit parameter (the
// UHDM::constant, the unit parameter's slang symbol, the scope prefix and the
// span of the name), typed at the design-final drain once the unit
// parameter's typespec exists; the typespec clone, once made, is bound again
// after the elaborated value references take their definition typespec.
struct UnitRead799 {
    void* c;
    const void* sym;
    std::string prefix;
    slang::SourceRange range;
    void* cl = nullptr;
};
inline std::vector<UnitRead799>& unitRead799() {
    static std::vector<UnitRead799> v;
    return v;
}

// ---------------------------------------------------------------- pass 803
// § pasteRunRunningLayout803 (r11u803, R11U803_PASTERUN_OFF): the tokens of a
// token paste's blank-free run that slang v12.3 leaves at their written place
// (a paste that joins nothing, and every later token of the run), with the
// running place slang v12.2 gave them.  Keys are (buffer id << 32 | offset).
// UhdmExporter.cpp builds it (pasteRun803Build) and reads it at locLineCol,
// rawText, buildMacroExpansions and the pp166 model's token walk.
struct PasteRun803 {
    struct Tok {
        slang::SourceLocation loc;  // slang v12.3's place
        slang::SourceLocation run;  // the running place
        uint32_t len = 0;
        char c = 0;
        bool moved = false;
    };
    bool built = false;
    int depth = 0;  // locLineCol nesting: only the outermost call reads the map
    // a moved token's start -> its running place
    std::unordered_map<uint64_t, slang::SourceLocation> start;
    // a moved token's end -> its running end
    std::unordered_map<uint64_t, slang::SourceLocation> end;
    // § pasteJoinedWrittenEnd803 (R11U803_JOINEND_OFF): per body buffer, the
    // pastes whose joined token is longer than its written text
    // {offset, written span, joined length}; buildMacroExpansions writes,
    // locLineCol reads.
    std::unordered_map<uint32_t, std::vector<std::array<uint32_t, 3>>> joinEnd;
};
inline PasteRun803& pasteRun803() {
    static PasteRun803 v;
    return v;
}
inline uint64_t pasteRunKey803(slang::SourceLocation l) {
    return ((uint64_t)l.buffer().getId() << 32) | (uint64_t)l.offset();
}
// The running place of a token's START (any other location is returned).
// exportDesign builds the map before anything is emitted.
inline slang::SourceLocation pasteRun803Start(slang::SourceLocation l) {
    auto& P = pasteRun803();
    if (P.start.empty() || l == slang::SourceLocation::NoLocation)
        return l;
    auto it = P.start.find(pasteRunKey803(l));
    return it == P.start.end() ? l : it->second;
}
// The running place of a token's END (any other location is returned).  A
// moved token's written end is no other token's end: a moved token lies at
// written offsets after a `` (body) or in an actual's own buffer, where no
// token that kept its place ends.
inline slang::SourceLocation pasteRun803End(slang::SourceLocation e) {
    auto& P = pasteRun803();
    if (P.end.empty() || e == slang::SourceLocation::NoLocation)
        return e;
    auto it = P.end.find(pasteRunKey803(e));
    return it == P.end.end() ? e : it->second;
}

// ---------------------------------------------------------------- pass 809
// § hcBareBoundPaClone809: the part-select bounds of an elaborated child's
// port actual that are a bare parameter reference (the select, which bound,
// the object standing there when recorded, the parameter's name, the
// instance whose param_assign holds its value); at the design-final drain
// each bound takes a clone of that param_assign's constant.
struct HcBound809 {
    UHDM::part_select* ps = nullptr;
    bool left = true;
    const UHDM::any* slot = nullptr;
    std::string name;
    const UHDM::instance* inst = nullptr;
};
inline std::vector<HcBound809>& hcBound809() {
    static std::vector<HcBound809> v;
    return v;
}

// ---------------------------------------------------------------- pass 811
// § keyedParamReadSubst811 / § readPatParamFlatInPlace811 (r11u811): the
// DEFINITION-view param_assign of every module parameter (key: the
// ParameterSymbol), recorded by ParamEmit when it is built, read by ExprEmit
// when a later parameter's keyed pattern item names the parameter.
inline std::unordered_map<const void*, UHDM::param_assign*>& defParamPa811() {
    static std::unordered_map<const void*, UHDM::param_assign*> v;
    return v;
}
// The def-view Rhs operations § readPatParamFlatInPlace811 already rewrote
// (the rewrite runs once, at the first reader).
inline std::unordered_set<const void*>& flatDone811() {
    static std::unordered_set<const void*> v;
    return v;
}
// The elaborated clones § readPatParamFlatInPlace811 hands a `default:` or
// index key: clone_tree keeps their constant operands at the clone, which
// § tagPatLeafUnparented721v's walk (measured on member keys) skips.
// The parameters whose elaborated `'{default: v}` § unpackedDefaultKeepsPattern811
// keeps as the pattern operation.
inline std::unordered_set<const void*>& elabKeptPat811() {
    static std::unordered_set<const void*> v;
    return v;
}
inline std::unordered_set<const void*>& elabPatClone811() {
    static std::unordered_set<const void*> v;
    return v;
}
// § flatNoInPlaceStamp811v (v11u811): the definition-view Rhs operations
// § readPatParamFlatInPlace811 rewrote to their positional form; the in-place
// member stamp of pass 498 (ModuleEmit) leaves them alone.
inline std::unordered_set<const void*>& flatRewrote811v() {
    static std::unordered_set<const void*> v;
    return v;
}

// ---------------------------------------------------------------- pass 813
// The compile order of the user packages, as Surelog v2.3 compiles them: the
// order of the package list exportDesign emits (§ pkgCompileOrderTopo808,
// § pkgCycleDfsOrder808v; the declaration order with those switches set).
// Name -> position; a name declared twice is left out.  Filled once, before
// any package is emitted (UhdmExporter.cpp, exportDesign).
inline std::map<std::string, int>& pkgCompileRank813() {
    static std::map<std::string, int> v;
    return v;
}
// -1: package `a` is compiled before package `b`; 1: after; 0: the same
// package, or either one not ranked.
inline int pkgCompileCmp813(const std::string& a, const std::string& b) {
    auto& R = pkgCompileRank813();
    auto ia = R.find(a), ib = R.find(b);
    if (a == b || ia == R.end() || ib == R.end())
        return 0;
    return ia->second < ib->second ? -1 : 1;
}

// ---------------------------------------------------------------- pass 817
// § specArgPairsOrderedList817 (r11u817): per class_defn, Surelog's
// m_orderedParameters as § unitExplicitImportOneCopy817's drops leave it
// (the class's own formals at its end), recorded only for a class where a
// drop made it differ from the class's vpiParameter listing.
inline std::unordered_map<const void*, std::vector<UHDM::any*>>& clsOrdered817() {
    static std::unordered_map<const void*, std::vector<UHDM::any*>> v;
    return v;
}

// ---------------------------------------------------------------- pass 818
// § instMemberTsForeachLocal818: the iterated reference (ref_typespec) of a
// foreach over a subroutine local whose name an UNPACKED ARRAY variable of
// the enclosing instance body declares -> that member's symbol; the
// pendingForeachArrayTs drain (UhdmExporter) binds the member's
// array_typespec when the member has one, else the local's as before.
inline std::unordered_map<const void*, const slang::ast::Symbol*>& instMemberArr818() {
    static std::unordered_map<const void*, const slang::ast::Symbol*> v;
    return v;
}

// ---------------------------------------------------------------- pass 822
// § wideNameCastKeepsOp822 (r11u822): a param_assign whose folded constant
// the post-pass (UhdmExporter::wideNameCastKeepsOp822) replaces with the
// operation Surelog keeps.  `init` is the slang initializer (an Expression),
// `keepTs` whether the operation takes the constant's typespec reference (the
// elaborated instance's listing).
struct WideCast822 {
    UHDM::param_assign* pa = nullptr;
    UHDM::constant* c = nullptr;
    const void* init = nullptr;
    bool keepTs = false;
};
inline std::vector<WideCast822>& wideCast822() {
    static std::vector<WideCast822> v;
    return v;
}

// ---------------------------------------------------------------- pass 826
// § impCopyPatSubstOpTs826 (r11u826; ExprEmit.cpp records, UhdmExporter.cpp
// binds design-final): the pattern operation a read of a package struct
// parameter was substituted by in a module's import copy, the read
// parameter, and the importing module's name for the reference.
struct ImpSubstOp826 {
    UHDM::operation* op = nullptr;
    const void* sym = nullptr;
    std::string name;
};
inline std::vector<ImpSubstOp826>& impSubstOp826() {
    static std::vector<ImpSubstOp826> v;
    return v;
}

// ---------------------------------------------------------------- pass 828
// § impCopyUnpStructKeepsTags828 (r11u828): the base names of every member
// select written anywhere in the sources (`N.m`, `p::N.m`, `N[i].m` keys on
// `N`), built once on the first question.
struct MemberSel828 {
    bool built = false;
    std::set<std::string> names;
};
inline MemberSel828& memberSel828() {
    static MemberSel828 v;
    return v;
}
// § pkgPatMemberPatParamClone828 (r11u828): each clone's typespec reference
// (a UHDM::ref_typespec*) with the param_assign it copies (a
// UHDM::param_assign*); bound design-final to the struct typespec that
// parameter's own reference ends on.
inline std::vector<std::pair<void*, const void*>>& patCloneTs828() {
    static std::vector<std::pair<void*, const void*>> v;
    return v;
}

// ---------------------------------------------------------------- pass 838
// § anonEnumPortRefCopy838 (r11u838, R11U838_ANONENUMPORTREF_OFF): the
// references (UHDM::ref_obj*) emitted while a module's DEFINITION view was
// built (moduleDefEmit).  lateBinding mints the copy on the definition's
// reference, so the copy is parented there even when an instance's
// reference was emitted first (golden C c06: parent `work@sub.A`).
inline std::set<const void*>& anonEnumDefRefs838() {
    static std::set<const void*> v;
    return v;
}

// ---------------------------------------------------------------- pass 844
// § keywordNameLookup844 (r11u844, R11U844_KWLOOKUP_OFF): set by uhdm_main
// when a source of the run is read under another keyword version than
// 1800-2017 (§ verilogKeywordSet844, the user's --map-keyword-version, or a
// `begin_keywords directive in a source).
inline bool& kwMapped844() {
    static bool v = false;
    return v;
}
// The name handed to slang's Scope::lookupName, which parses it with the
// DEFAULT keywords (Compilation::parseName: 1800-2017) and throws on a name
// that is a keyword there (`source:1:1: error: expected identifier`, exit 3).
// Under another keyword version an object can be named by a 1800-2017
// keyword (`bit`, `expect`, `do` in a file Surelog lexes as Verilog; `int`,
// `logic`, `instance` in a `begin_keywords "1364-2001" region); each
// identifier segment of the name that is a 1800-2017 keyword is handed over
// escaped (`\bit `), whose value text is the word, so the lookup finds the
// object the source names.  In a dotted or scoped name `this`, `super`,
// `local` and `new` keep their meaning.  Every other name, and every name of a
// run read under 1800-2017 alone, is handed over unchanged.
struct KwName844 {
    std::string_view name;
    std::string escaped;
    operator std::string_view() const {
        return escaped.empty() ? name : std::string_view(escaped);
    }
};
// § escapedKeywordLookup844v (v11u844, R11V844_ESCLOOKUP_OFF): a run read
// under 1800-2017 alone names an object by a keyword through an escaped
// identifier (`wire \type ;`, `\int `: Surelog suite Verilator/t_var_escape.v,
// YosysTests issue_00981); its lookup threw the same `expected identifier`
// and the row was rejected where golden writes the name (`type`).  So the
// lookup escapes a keyword segment in every run; outside a mapped run `this`
// and `new` keep their meaning wherever they stand and `super` and `local`
// inside a dotted or scoped name (the lookups the base made with them stay as
// they were; a lone `super` or `local` is no name slang's parseName reads, the
// base rejected it: `wire \local ;`, tests/probe/v11u844repro/escaped/local).
inline bool escKwLookup844v() {
    static const bool on = fixOn(844, "R11V844_ESCLOOKUP_OFF") && lawOn(844, "R11U844_KWLOOKUP_OFF");
    return on;
}
// ---------------------------------------------------------------- pass 848
// § escapedNameLookup848 (r11u848, R11U848_ESCLOOKUP_OFF): the text of a
// name in source form, as slang's Compilation::parseName reads it: segments
// joined by `.` or `::`, each a simple identifier, an escaped identifier
// (`\` up to white space), `$unit` or `$root`, each with any number of
// bracketed selects and a `#(...)` parameter list, white space between
// tokens.  A text of any other shape is no name parseName reads: it throws
// (`9num`, `$10`, `-clock`, `` `x ``: `source:1:1: error: expected
// identifier`, `expected directive name`) or reads the leading name alone
// and drops the rest (`busa+index` looks up `busa`).
inline bool nameText848(std::string_view n) {
    auto idStart = [](char c) { return std::isalpha((unsigned char)c) || c == '_'; };
    auto idChar = [](char c) { return std::isalnum((unsigned char)c) || c == '_' || c == '$'; };
    auto sp = [](char c) { return std::isspace((unsigned char)c) != 0; };
    size_t i = 0;
    auto skipWs = [&] {  // white space and comments: trivia the lexer skips
        while (i < n.size()) {
            if (sp(n[i]))
                i++;
            else if (n.substr(i, 2) == "//") {
                while (i < n.size() && n[i] != '\n')
                    i++;
            }
            else if (n.substr(i, 2) == "/*") {
                auto e = n.find("*/", i + 2);
                i = e == std::string_view::npos ? n.size() : e + 2;
            }
            else
                break;
        }
    };
    auto skipGroup = [&](char open, char close) {  // a balanced group at n[i]
        int depth = 0;
        for (; i < n.size(); i++) {
            if (n[i] == open)
                depth++;
            else if (n[i] == close && --depth == 0) {
                i++;
                return true;
            }
        }
        return false;
    };
    skipWs();
    if (i == n.size())
        return true;  // the empty text: every caller's own business
    while (true) {
        skipWs();
        if (i == n.size())
            return false;
        if (n[i] == '\\') {
            while (i < n.size() && !sp(n[i]))
                i++;
        }
        else if (n[i] == '$') {
            size_t e = i + 1;
            while (e < n.size() && idChar(n[e]))
                e++;
            auto w = n.substr(i, e - i);
            if (w != "$unit" && w != "$root")
                return false;
            i = e;
        }
        else if (idStart(n[i])) {
            while (i < n.size() && idChar(n[i]))
                i++;
        }
        else
            return false;
        while (true) {
            skipWs();
            if (i < n.size() && n[i] == '[') {
                if (!skipGroup('[', ']'))
                    return false;
                continue;
            }
            if (i < n.size() && n[i] == '#') {
                i++;
                skipWs();
                if (i == n.size() || n[i] != '(' || !skipGroup('(', ')'))
                    return false;
                continue;
            }
            break;
        }
        if (i == n.size())
            return true;
        if (n[i] == '.')
            i++;
        else if (n.substr(i, 2) == "::")
            i += 2;
        else
            return false;
    }
}
// A text that is no name in source form is the value text of ONE identifier
// (a Token's valueText(), a Symbol's name, a VpiName the exporter wrote: an
// escaped identifier's text without its backslash, which IEEE 1800-2017
// 5.6.1 lets hold any printable character but white space); it is handed
// over as that escaped identifier, whose value text is the text, so the
// lookup finds the object the source names and parseName reads it whole
// (grid tools/probe/r11u848repro/cases/A: every kind of object the exporter
// looks up, both views; the rows Icarus escape2a/b/c.v, mangle.v,
// Verilator t_var_escape.v, YosysTests issue_00981 and uhdm2rtlil
// sv_tests/escaped-identifiers).  A text that IS a name in source form (a
// path, a select, `a.b` of `\a.b `, `a[0]` of `\a[0] `, a raw text with its
// escapes and trivia) is handed over as before: the text alone does not say
// whether its dot is a separator.
inline bool escNameLookup848() {
    static const bool on = lawOn(848, "R11U848_ESCLOOKUP_OFF");
    return on;
}
// § toolFailureExit848 (r11u848, R11U848_TOOLFAIL_OFF; uhdm_main.cpp): set
// once slang compiled the design without an error, before the export.
inline bool& cleanCompile848() {
    static bool v = false;
    return v;
}
// § slangExceptionCrash853 (r11u853, R11U853_SLANGEXC_OFF; uhdm_main.cpp):
// set once slang's compilation has finished and its diagnostics are
// reported; an exception before that point was thrown in slang's compilation.
inline bool& slangVerdict853() {
    static bool v = false;
    return v;
}
// § parseNameCheck848v (v11u848, R11V848_PARSECHECK_OFF): the compilation
// whose Compilation::tryParseName kwName844 asks (set by uhdm_main.cpp before
// the export).
inline slang::ast::Compilation*& nameComp848v() {
    static slang::ast::Compilation* c = nullptr;
    return c;
}
inline bool parseNameCheck848v() {
    static const bool on = fixOn(848, "R11V848_PARSECHECK_OFF") && escNameLookup848();
    return on;
}
inline KwName844 kwName844Text848v(std::string_view n) {
    KwName844 r{n, {}};
    if (escNameLookup848() && !n.empty() && !nameText848(n)) {
        r.escaped.reserve(n.size() + 2);
        r.escaped += '\\';
        r.escaped.append(n);
        r.escaped += ' ';
        lawTrace(848, "§ escapedNameLookup848", r.escaped);
        return r;
    }
    const bool mapped844 = kwMapped844();
    if (!mapped844 && !escKwLookup844v())
        return r;
    static const auto* words =
        slang::parsing::LexerFacts::getKeywordTable(slang::parsing::KeywordVersion::v1800_2017);
    const bool single = n.find_first_of(".:") == std::string_view::npos;
    auto idStart = [](char c) { return std::isalpha((unsigned char)c) || c == '_'; };
    auto idChar = [](char c) {
        return std::isalnum((unsigned char)c) || c == '_' || c == '$';
    };
    std::string out;
    bool changed = false;
    size_t i = 0;
    while (i < n.size()) {
        char c = n[i];
        if (c == '\\') {  // an escaped identifier: copied to its whitespace
            size_t e = i;
            while (e < n.size() && !std::isspace((unsigned char)n[e]))
                e++;
            if (e < n.size())
                e++;
            out.append(n.substr(i, e - i));
            i = e;
            continue;
        }
        if (idStart(c) && (i == 0 || (!idChar(n[i - 1]) && n[i - 1] != '$'))) {
            size_t e = i;
            while (e < n.size() && idChar(n[e]))
                e++;
            auto w = n.substr(i, e - i);
            const bool special = w == "this" || w == "super" || w == "local" || w == "new";
            if (words->count(w) &&
                (mapped844 ? (single || !special)
                           : (!special || (single && (w == "super" || w == "local"))))) {
                out += '\\';
                out.append(w);
                out += ' ';
                changed = true;
            }
            else
                out.append(w);
            i = e;
            continue;
        }
        out += c;
        i++;
    }
    if (changed)
        r.escaped = std::move(out);
    return r;
}
// § parseNameCheck848v (v11u848, R11V848_PARSECHECK_OFF): nameText848's
// grammar calls a text a name where Compilation::parseName still throws: the
// value text of an escaped identifier that holds a select or a parameter list
// whose content is no expression (`\a[\b] `, `\a['] `, `\a["] `, `` \a[`x] ``,
// `\a[1:] `, `\a[+] `, `\a[*] `, `\a[[]] `, `\a#(=) `, `\a#(.x) `, `\a#(()) `,
// `\a[//] `) or a lone backslash (`\\ `): the export died in the catch
// (grid tools/probe/v11u848repro/cases/H, 14 texts, both views).  So the text
// kwName844 hands over (after the keyword escapes of pass 844) is read with
// slang's own parser, Compilation::tryParseName (the parse lookupName makes,
// diagnostics collected instead of thrown), when it holds anything but a
// letter, digit or `_`; a text whose parse reports a diagnostic is handed
// over as the one escaped identifier `\` + text + ` `, which parseName reads
// whole (a text without white space; an identifier holds none).  A text the
// parse accepts is handed over as before, so no run the base finished moves.
inline KwName844 kwName844(std::string_view n) {
    KwName844 r = kwName844Text848v(n);
    if (!parseNameCheck848v() || n.empty() || !nameComp848v())
        return r;
    if (!r.escaped.empty() && r.escaped.size() == n.size() + 2 && r.escaped[0] == '\\' &&
        std::string_view(r.escaped).substr(1, n.size()) == n)
        return r;  // escapedNameLookup848 already handed over the one identifier
    std::string_view t = r;
    bool plain = true;
    for (char c : t)
        if (!std::isalnum((unsigned char)c) && c != '_') {
            plain = false;
            break;
        }
    if (plain)
        return r;
    slang::Diagnostics diags;
    nameComp848v()->tryParseName(t, diags);
    if (diags.empty())
        return r;
    KwName844 e{n, {}};
    e.escaped.reserve(n.size() + 2);
    e.escaped += '\\';
    e.escaped.append(n);
    e.escaped += ' ';
    lawTrace(848, "§ parseNameCheck848v", e.escaped);
    return e;
}
// § escapedNameLookup848: the lookups of src/EmitHelpers.h that the base made
// with the bare text (addOvRisk109, memberReadEnc109) go through kwName844
// too; with R11U848_ESCLOOKUP_OFF they take the bare text as before.
inline KwName844 kwName848(std::string_view n) {
    return escNameLookup848() ? kwName844(n) : KwName844{n, {}};
}

// ---------------------------------------------------------------- pass 847
// § ndaLhsListingCopy847v (v11u847, R11V847_NDALHSCOPY_OFF): the body nets
// (slang symbols) whose elaborated net § elabSigUnrangedTdListing847 bound
// to the typedef's listing object, with that object: the left side of the
// net's declaration assignment binds a copy of it (ModuleEmit.cpp).
inline std::unordered_map<const void*, const UHDM::typespec*>& netListing847v() {
    static std::unordered_map<const void*, const UHDM::typespec*> v;
    return v;
}
// The left sides' ref_typespecs (UHDM::ref_typespec*) that bind the copy,
// with whether the copy is parented there (no operation in the initializer).
inline std::unordered_map<const void*, bool>& ndaCopyRts847v() {
    static std::unordered_map<const void*, bool> v;
    return v;
}

// ---------------------------------------------------------------- pass 846
// § elabTaskEveryScope846 (r11u846, R11U846_ELABTASK_OFF): the sys_task_call
// (a UHDM::sys_task_call*) written for each elaboration system task of an
// instance body, keyed by the task's syntax node: every instance of the
// definition lists the same object (golden r11u846repro cases/E e04).
inline std::map<const void*, void*>& elabTaskBySyntax846() {
    static std::map<const void*, void*> v;
    return v;
}
// § letFormalReadByName846 (r11u846, R11U846_LETFORMAL_OFF): the select a
// bad-expression shell is unwrapping (a slang::ast::Expression*) with the
// shell's syntax (the select as written, a slang::syntax::SyntaxNode*): slang
// leaves a select of an unbound let formal without syntax of its own.
// § letCloneCallScope846 (r11u846, R11U846_LETCLONESCOPE_OFF): the full-name
// prefix each let_decl's body was written under (slang::ast::LetDeclSymbol*).
inline std::map<const void*, std::string>& letDeclPrefix846() {
    static std::map<const void*, std::string> v;
    return v;
}
// § letDefaultNoFold846 (r11u846, R11U846_LETDEFAULTNOFOLD_OFF): the let
// expansions (slang::ast::Expression*) whose call left a formal to its
// default (§ letFormalReadByName846 kept the formal in the clone).
inline std::set<const void*>& letDefaultKept846() {
    static std::set<const void*> v;
    return v;
}
inline std::pair<const void*, const void*>& letFormalSel846() {
    static std::pair<const void*, const void*> v{nullptr, nullptr};
    return v;
}
// § letFormalBodyActual846v (v11u846, R11V846_FORMALBODY_OFF): the let
// expansions (slang::ast::Expression*) being emitted as their own formal's
// actual (a let body that is the formal alone, `x` or `(x)`).
inline std::set<const void*>& letSelfActual846v() {
    static std::set<const void*> v;
    return v;
}

// ---------------------------------------------------------------- pass 861
// § unknownSysCallIsSysCall861 (r11u861, R11U861_UNKSYSCALL_OFF): for each
// call of a system name slang does not know (a childless
// slang::ast::InvalidExpression*), the innermost scope it was bound in (a
// slang::ast::Scope*), recorded by a walk of the design; the roots walked
// (slang::ast::Symbol*); and the placeholder system subroutine written for
// each name and kind (a slang::ast::SystemSubroutine*, owned here).
inline std::unordered_map<const void*, const void*>& unkSysScope861() {
    static std::unordered_map<const void*, const void*> v;
    return v;
}
inline std::set<const void*>& unkSysRoots861() {
    static std::set<const void*> v;
    return v;
}
inline std::map<std::pair<std::string, int>, std::shared_ptr<void>>& unkSysSubs861() {
    static std::map<std::pair<std::string, int>, std::shared_ptr<void>> v;
    return v;
}
// § badBlockKeepsItsSymbol861 (r11u861, R11U861_BADBLOCKSYM_OFF): every
// statement block symbol of the design (slang::ast::StatementBlockSymbol*) by
// each written item of its block (a slang::syntax::SyntaxNode*; one entry per
// instance body), and whether the walk ran.
inline std::unordered_multimap<const void*, const void*>& blockBySyntax861() {
    static std::unordered_multimap<const void*, const void*> v;
    return v;
}
inline bool& blockBySyntaxWalked861() {
    static bool v = false;
    return v;
}
// § badBlockInScopeOrBody861v (v11u861, R11V861_BLOCKSCOPE_OFF): the instance
// bodies (slang::ast::Symbol*) the root does not hold whose statement blocks
// were added to blockBySyntax861 by a walk of their own.
inline std::set<const void*>& blockBodiesWalked861v() {
    static std::set<const void*> v;
    return v;
}

// ---------------------------------------------------------------- pass 862
// § mergedAnsiPortOwnNet862 (r11u862, R11U862_ANSIOWN_OFF): the port's OWN
// signal per merged ANSI port (key a slang::ast::PortSymbol*, value the
// slang::ast::ValueSymbol* built from the port's header as slang builds it
// without --allow-merging-ansi-ports, or nullptr when the law does not apply).
inline std::unordered_map<const void*, const void*>& ansiOwnSym862() {
    static std::unordered_map<const void*, const void*> v;
    return v;
}
// The BODY declaration's net or variable (a UHDM::any*) per port's own net
// (the UHDM::any* a net listing wrote for the port's own signal), in either
// view: the merged symbol's map entry is the port's own net, which every
// reference binds; the definition's port low conn and a declaration
// assignment bind the body's.
inline std::unordered_map<const void*, void*>& ansiBodyNet862() {
    static std::unordered_map<const void*, void*> v;
    return v;
}
// The merged symbols (slang::ast::Symbol*) whose declaration assignment bound
// the body's net: the cont_assign Lhs whose typespec loses its parent is
// that net, not the port's own.
inline std::unordered_set<const void*>& ansiNdaLhs862() {
    static std::unordered_set<const void*> v;
    return v;
}

// ---------------------------------------------------------------- pass 863
// § boundReadsParamConst863 (r11u863, R11U863_BOUNDPARAMCONST_OFF): the
// elaborated range bounds (a UHDM::constant*) that read a module parameter,
// each with that parameter's elaborated param_assign (a UHDM::param_assign*),
// in emission order; drained once, design-final (drainPaNameCopySrc38).
inline std::vector<std::pair<void*, const void*>>& boundParamReads863() {
    static std::vector<std::pair<void*, const void*>> v;
    return v;
}
// § rangedStrLitElabWidth879, § readerAdjustSize879 (r11u879): the elaborated
// param_assign constants (a UHDM::constant*) whose size is settled
// design-final (drainPaNameCopySrc38): `want` (the range's width), or with
// `srcPa` (a UHDM::param_assign*) the size the source's constant settled at
// when that is -1; written only where the constant still has the size it
// had when queued (`queued`: an arm that resized it since, a continuous
// assignment sharing it, decides).
struct SettledSize879 {
    void* c;
    const void* srcPa;
    int32_t queued;
    int32_t want;
};
inline std::vector<SettledSize879>& settledSize879() {
    static std::vector<SettledSize879> v;
    return v;
}
// § boundLitSize863v (v11u863, R11V863_LITSIZE_OFF): bound constant
// (UHDM::constant*) -> the width of the sized decimal literal that sets the
// typed parameter it reads, where that width is not the type's.
inline std::map<const void*, int>& boundLitSize863v() {
    static std::map<const void*, int> v;
    return v;
}
// § ternCloneRefUnnamed863v (v11u863, R11V863_CLONEREFNAME_OFF): the clones
// (UHDM::constant*) § ternParamArmClonesPaConst863 installed as a folded
// ternary's Rhs, whose reference paramFoldRetTs515 re-types without a name.
inline std::set<const void*>& ternClone863v() {
    static std::set<const void*> v;
    return v;
}

// ---- pass 864, verifier (tools/probe/v11u864repro) ----
// § primTopNotOperatorTop864v (v11u864, R11V864_PRIMTOPNOTOP_OFF): set by
// § primFormInstNotTop864 (uhdm_main.cpp) when the --top list it hands slang
// is its own, not the operator's: a reader of "was a top given"
// (uninstGrCaExplicitTopOnly428v) still reads "none".
inline bool& primTopSynth864v() {
    static bool v = false;
    return v;
}

// ---------------------------------------------------------------- pass 874
// § externProtoNoBodyListed874 (r11u874, R11U874_NOBODYPROTO_OFF): the stub
// subroutine (a slang::ast::SubroutineSymbol*, slang's createFromPrototype
// with the return variable slang's fromSyntax gives a defined function) per
// `extern` prototype (a slang::ast::MethodPrototypeSymbol*) whose
// getSubroutine() is null; one per prototype, so every listing of the class
// writes from the same symbol.
inline std::unordered_map<const void*, const void*>& protoStub874() {
    static std::unordered_map<const void*, const void*> v;
    return v;
}

// ---------------------------------------------------------------- pass 875
// § portBareNameRead875 (r11u875, R11U875_PORTREAD_OFF): per instance body
// (a slang::ast::Scope*), the names of the body's parameters that an
// instance's port connection reads as its whole actual (a bare name), filled
// by paramCaFoldRead: the readFold arm's named-typedef gate
// (caReadThroughRealLhs) counts such a read as a read.
inline std::map<const void*, std::set<std::string>>& portBareReads875() {
    static std::map<const void*, std::set<std::string>> v;
    return v;
}
// § realParamVarInitConst875 (r11u875, R11U875_REALVARINIT_OFF): the
// initializer constants (a UHDM::constant*) written under an elaborated
// variable (a UHDM::variables*) for a read of a real parameter (a
// slang::ast::ParameterSymbol*), in emission order; their value is copied
// design-final from the parameter's elaborated param_assign
// (drainRealVarInit875).
inline std::vector<std::tuple<void*, void*, const void*>>& realVarInit875() {
    static std::vector<std::tuple<void*, void*, const void*>> v;
    return v;
}

// ---------------------------------------------------------------- pass 876
// § loneCrNotLineEnd876 (r11u876, R11U876_LONECR_OFF): per source buffer id,
// the offsets of its '\n' and of its '\r' characters, filled on the first
// position fileLineCol asks in it; `lone` is false (and both vectors empty)
// when every '\r' of the buffer stands right before a '\n'.
struct LoneCr876 {
    bool lone = false;
    std::vector<uint32_t> nl, cr;
};
inline std::unordered_map<uint32_t, LoneCr876>& loneCr876() {
    static std::unordered_map<uint32_t, LoneCr876> v;
    return v;
}

// ---------------------------------------------------------------- pass 881
// § dupParamValueByName881 (r11u881, R11U881_DUPPARAM_OFF): the second
// declaration of a name declared twice in one elaborated scope: its
// parameter object (a UHDM::parameter*) with its own declaration's value
// line, and the typespec reference (a UHDM::ref_typespec*) of that
// declaration's param_assign constant, which takes the parameter's settled
// typespec; written design-final (drainPaNameCopySrc38), after the listing
// values of § paramValueIsDefRhs124.
struct DupParam881 {
    void* p1;
    std::string val;
    void* rt;
    // § dupOverrideKeepsValue881v (v11u881): an overridden param_assign: the
    // parameter's value line is left as it is
    bool keepVal = false;
};
inline std::vector<DupParam881>& dupParam881() {
    static std::vector<DupParam881> v;
    return v;
}

// ---------------------------------------------------------------- pass 883
// § uarrParamPackedLevelKept883 (r11u883, R11U883_UARRPATLEVEL_OFF): true
// while the operands of a parameter initializer's outermost positional
// pattern whose type is an UNPACKED array are emitted; the guard restores the
// outer value when the pattern's emission ends.
inline bool& uarrParamPat883() {
    static bool v = false;
    return v;
}
struct UarrParamPatGuard883 {
    bool saved;
    explicit UarrParamPatGuard883(bool set) : saved(uarrParamPat883()) {
        if (set)
            uarrParamPat883() = true;
    }
    ~UarrParamPatGuard883() { uarrParamPat883() = saved; }
    UarrParamPatGuard883(const UarrParamPatGuard883&) = delete;
    UarrParamPatGuard883& operator=(const UarrParamPatGuard883&) = delete;
};

// ---------------------------------------------------------------- pass 885
// § caOpCallNotReached885 (r11u885, R11U885_CAOPCALL_OFF): the calls (a
// slang::ast::CallExpression*) of a continuous assignment's or a net
// initializer's right side that stand under an operation with a net or
// variable operand beside them (Surelog's reduceExpr never runs them), and the
// subroutines (a slang::ast::SubroutineSymbol*) some other call of an
// elaboration or continuous expression calls: the roots of
// bareFormalTsReached, filled by ElabCallScan.
inline std::set<const void*>& caOpBlocked885() {
    static std::set<const void*> v;
    return v;
}
inline std::set<const void*>& reachRoots885() {
    static std::set<const void*> v;
    return v;
}

}  // namespace slang_uhdm
